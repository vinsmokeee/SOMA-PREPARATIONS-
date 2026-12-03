-- ME Paper III (Technical, ICT): BCSE 2013, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'ict', 'ICT' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'ict') is null then raise exception 'unknown specialisation ict'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is termed as NAT (network address translation) overload?', null, 'NAT overload is Port Address Translation (PAT): many private addresses share one public address, told apart by port numbers.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, ICT", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Dynamic NAT', false, 1), ('B', 'PAT (port address translation)', true, 2), ('C', 'Static NAT', false, 3), ('D', 'Proxy NAT', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following languages was initially created as Transformation Language for Style Sheets?', null, 'XSLT (XSL Transformations) was first designed as the transformation part of XSL, the Extensible Stylesheet Language.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, ICT", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'XML', false, 1), ('B', 'XSLT', true, 2), ('C', 'XQuery', false, 3), ('D', 'XPath', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The CPU does which of the following when it receives an interrupt from an I/O device?', null, 'The CPU finishes the instruction it is executing, saves its state and then branches to the interrupt service routine.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, ICT", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Branches off to the interrupt service routine immediately', false, 1), ('B', 'Hands over control of address bus and data bus to the interrupting device', false, 2), ('C', 'Halts for a predetermined time', false, 3), ('D', 'Branches off to the interrupt service routine after completion of the current instruction', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is NOT a characteristic of Enterprise Resource Planning (ERP)?', null, 'ERP systems are expensive and time-consuming to implement (licences, customisation, training); the other options are ERP characteristics.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, ICT", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'It shares common data and practices across the enterprise.', false, 1), ('B', 'It is inexpensive to implement.', true, 2), ('C', 'It provides access to information in a real-time environment.', false, 3), ('D', 'It attempts to automate and integrate the majority of the business processes.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is NOT an application area of Web Mining?', null, 'Online transaction processing is routine database work, not web mining; click-stream analysis, information filtering and fighting Internet crime are web mining uses.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, ICT", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Online transaction processing', true, 1), ('B', 'Click stream analysis', false, 2), ('C', 'Crime fighting on the Internet', false, 3), ('D', 'Information filtering', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What can analysts detect by using data flow diagram?', null, 'By following the flows between processes, analysts can find duplicated tasks, overlapping tasks and unnecessary delays (bottlenecks).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, ICT", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Task overlapping', false, 1), ('B', 'Unnecessary delays', false, 2), ('C', 'Task duplication', false, 3), ('D', 'All of the above', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Many causes of software crisis can be traced to mythology based on:', null, 'Pressman traces many causes of the software crisis to management myths, customer myths and practitioner myths.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, ICT", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Practitioner Myths', false, 1), ('B', 'Management Myths', false, 2), ('C', 'Customer Myths', false, 3), ('D', 'All of the above', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is NOT a feature of UML?', null, 'UML is an open standard of the Object Management Group (OMG) and is vendor-neutral, so ''not controlled by standards, allows vendor lock-in'' is false.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, ICT", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'It is not controlled by standards and allows vendor lock-in.', true, 1), ('B', 'The entire language is made up of simple and straightforward notations.', false, 2), ('C', 'It can be used for both large projects and scaled down to small projects.', false, 3), ('D', 'It describes all important aspects of a system.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The following program segment in ''C'' language will result in which output?
sum(n)
{
    if (n < 1) return n;
    else return (n + sum(n - 1));
}
main()
{
    printf("%d", sum(5));
}', null, 'sum(5) = 5 + 4 + 3 + 2 + 1 + sum(0), and sum(0) returns 0, so 15 is printed.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, ICT", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '16', false, 1), ('B', '15', true, 2), ('C', '14', false, 3), ('D', '10', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Working software is not available until late in the process in which of the following?', null, 'In the waterfall model coding comes after all requirements and design work, so working software appears late.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, ICT", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Incremental model', false, 1), ('B', 'Evolutionary Development model', false, 2), ('C', 'Waterfall model', true, 3), ('D', 'Prototyping model', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following ensures that a value that appears in one relation for a given set of attributes also appears for a certain set of attributes in another relation?', null, 'Referential integrity: a foreign-key value in one relation must appear as a key value in the referenced relation.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, ICT", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Domain Integrity', false, 1), ('B', 'Data Integrity', false, 2), ('C', 'Referential Integrity', true, 3), ('D', 'Logical Integrity', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following logic family dissipates the minimum power?', null, 'CMOS draws almost no current except while switching, so its static power dissipation is the lowest of the families listed.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, ICT", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'CMOS', true, 1), ('B', 'ECL', false, 2), ('C', 'TTL', false, 3), ('D', 'DTL', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The time complexity of an efficient algorithm to find the longest monotonically increasing subsequence of n numbers is:', null, 'Using binary search over the smallest tail of each length (patience sorting), the longest increasing subsequence is found in O(n log n).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, ICT", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'O(n^2)', false, 1), ('B', 'O(n)', false, 2), ('C', 'None of the above', false, 3), ('D', 'O(n log n)', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Although the spatial compression in MPEG is similar to JPEG, the temporal compression in MPEG removes which of the following frames?', null, 'MPEG temporal compression removes redundant frames by sending only the changes between successive frames (P- and B-frames).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, ICT", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Voice', false, 1), ('B', 'Spatial', false, 2), ('C', 'Temporal', false, 3), ('D', 'Redundant', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The two colour systems HSV and HLS stand for:', null, 'HSV = Hue, Saturation, Value; HLS = Hue, Lightness, Saturation.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, ICT", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Hue, Saturation, Value and Hue, Lightness, Saturation.', true, 1), ('B', 'Highly, Saturated, Value and Highly, Lightened, Saturation.', false, 2), ('C', 'High, Standard, Value and High, Lightness, Saturation.', false, 3), ('D', 'Highly, Standard, Value and Hue, Lightness, Saturation.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Information related to the number of bytes that may be sent starting at the byte acknowledged is found in which field of the TCP header?', null, 'The window size field gives how many bytes, starting from the acknowledged byte, the receiver is willing to accept.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, ICT", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Urgent pointer', false, 1), ('B', 'Acknowledgement number', false, 2), ('C', 'Window size', true, 3), ('D', 'TCP header length', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Given the IP address 202.144.157.65 and the subnet mask 255.255.255.224, which of the following would be the subnet address?', null, 'Mask .224 = /27, blocks of 32: 0, 32, 64, 96 ... The host .65 lies in 64-95, so the subnet address is 202.144.157.64.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, ICT", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '202.144.157.64', true, 1), ('B', '202.144.157.65', false, 2), ('C', '202.144.157.32', false, 3), ('D', '202.144.157.224', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following set of gates is best suited for ''parity'' checking and generation?', null, 'Parity is the XOR of all bits, so parity generators and checkers are built from EX-OR/ EX-NOR gates.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, ICT", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'None of the above', false, 1), ('B', 'AND, OR, NOT', false, 2), ('C', 'EX-OR, EX-NOR', true, 3), ('D', 'NAND, NOR', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is prevented by using Preemption and Transaction Rollback?', null, 'Pre-empting resources and rolling back a transaction (e.g. wait-die, wound-wait) prevents or breaks deadlocks.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, ICT", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Deadlock situation', true, 1), ('B', 'File preemption', false, 2), ('C', 'Data manipulation', false, 3), ('D', 'Unauthorized usage of data file', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Linked Lists are not suitable for which of the following?', null, 'Binary search needs direct access to the middle element; a linked list allows only sequential access.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, ICT", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Polynomial Manipulation', false, 1), ('B', 'Binary Search', true, 2), ('C', 'Radix Sort', false, 3), ('D', 'Insertion', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The number of states in a minimal deterministic finite automaton corresponding to the language L = { a^n | n >= 4 } over the alphabet {a} is:', null, 'States for 0, 1, 2, 3 and 4-or-more a''s: five states, the last accepting with a loop on a.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, ICT", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '5', true, 1), ('B', '3', false, 2), ('C', '4', false, 3), ('D', '6', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The number of eight-bit strings beginning with either 111 or 101 is:', null, 'The first three bits are fixed (111 or 101: 2 choices) and the other 5 bits are free: 2 x 2^5 = 64.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, ICT", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '64', true, 1), ('B', '128', false, 2), ('C', '265', false, 3), ('D', 'None of the above', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is true for the given productions of a grammar?
S -> aA | aBB
A -> aaA | λ
B -> bB | bbC
C -> B', null, 'B -> bB | bbC and C -> B never end, so S -> aBB yields no string; S -> aA with A -> aaA | λ gives a, aaa, aaaaa ... (odd number of a''s).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, ICT", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The language corresponding to the given grammar is a set of even number of a''s followed by odd number of b''s.', false, 1), ('B', 'The language corresponding to the given grammar is a set of odd number of a''s.', true, 2), ('C', 'The language corresponding to the given grammar is a set of odd number of a''s followed by even number of b''s.', false, 3), ('D', 'The language corresponding to the given grammar is a set of even number of a''s.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Improving processing efficiency or performance, or restructuring software to improve changeability, is known as:', null, 'Perfective maintenance improves performance, efficiency or maintainability without changing what the software does for users.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, ICT", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Corrective maintenance', false, 1), ('B', 'Adaptive maintenance', false, 2), ('C', 'Perfective maintenance', true, 3), ('D', 'Code maintenance', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is true given the two function declarations?
(i) int *f();
(ii) int (*f)();', null, 'int *f() declares a function returning a pointer to int; int (*f)() declares a pointer to a function returning int.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, ICT", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Both are different ways of declaring pointer to a function.', false, 1), ('B', 'The first declaration is a function returning a pointer to an integer and the second is a pointer to a function returning an integer.', true, 2), ('C', 'The first is a correct declaration and the second is wrong.', false, 3), ('D', 'Both are identical.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'User A wants to send an encrypted message to user B. The plain text of A is encrypted with which of the following?', null, 'To send B a secret message, A encrypts with B''s public key; only B''s private key can decrypt it.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, ICT", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Private Key of user A', false, 1), ('B', 'Private Key of user B', false, 2), ('C', 'Public Key of user A', false, 3), ('D', 'Public Key of user B', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 1. Traverse the binary tree shown in the figure and evaluate a postfix expression.
a) Write the preorder traversal of the tree. (1 mark)
b) Write the inorder traversal of the tree. (1 mark)
c) Write the postorder traversal of the tree. (1 mark)
d) Evaluate the following postfix expression using a stack ($ means ''raise to the power''): 6 2 3 + - 3 8 2 / + * 2 $ 3 + (2 marks)', 'The tree: root 1; left child 5 (children 7 and 13); right child 188 (children 25 and 20); 7 has children 11 and 9; 13 has children 15 and 17; 25 has only a right child, 27.
a) Preorder (visit root, then left subtree, then right subtree): 1, 5, 7, 11, 9, 13, 15, 17, 188, 25, 27, 20
b) Inorder (left subtree, root, right subtree): 11, 7, 9, 5, 15, 13, 17, 1, 25, 27, 188, 20
c) Postorder (left subtree, right subtree, root): 11, 9, 7, 15, 17, 13, 5, 27, 25, 20, 188, 1
d) Scan from left to right; push each operand; for an operator pop the top two values (second popped is the left operand), apply the operator and push the result.
6 -> [6]; 2 -> [6, 2]; 3 -> [6, 2, 3]; + -> 2 + 3 = 5 -> [6, 5]; - -> 6 - 5 = 1 -> [1];
3 -> [1, 3]; 8 -> [1, 3, 8]; 2 -> [1, 3, 8, 2]; / -> 8 / 2 = 4 -> [1, 3, 4]; + -> 3 + 4 = 7 -> [1, 7]; * -> 1 * 7 = 7 -> [7];
2 -> [7, 2]; $ -> 7^2 = 49 -> [49]; 3 -> [49, 3]; + -> 49 + 3 = 52 -> [52].
The value of the expression is 52.', null, '[{"point": "a) Preorder (root, left, right): 1, 5, 7, 11, 9, 13, 15, 17, 188, 25, 27, 20 (1)", "marks": 1}, {"point": "b) Inorder (left, root, right): 11, 7, 9, 5, 15, 13, 17, 1, 25, 27, 188, 20 (1)", "marks": 1}, {"point": "c) Postorder (left, right, root): 11, 9, 7, 15, 17, 13, 5, 27, 25, 20, 188, 1 (1)", "marks": 1}, {"point": "d) Stack steps shown (push operands; on an operator pop two, apply, push result): 2 + 3 = 5; 6 - 5 = 1; 8 / 2 = 4; 3 + 4 = 7; 1 * 7 = 7; 7 $ 2 = 49; 49 + 3 = 52; answer 52 (1 for working, 1 for the answer) (2)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, ICT", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2013-part2', 1, null, null, (select id from public.specialisations where code = 'ict'), '/papers/me/tech3-ict-2013-binary-tree.png')
  returning id
)
insert into me_q select 'S1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 2. Answer the following on normalisation. A relation R = (A, B, C, D, E) has the functional dependencies {BC -> ADE, D -> B}.
a) What is normalisation? State one reason why a database must be normalised. (2 marks)
b) Find all candidate keys of R. (1 mark)
c) Identify the highest normal form that R satisfies. (1 mark)
d) If R is not in BCNF, decompose it until it is in BCNF. (1 mark)', 'a) Normalisation is the process of organising the attributes of a database into well-structured relations, using functional dependencies and the normal forms (1NF, 2NF, 3NF, BCNF), so that each fact is stored in one place only. A database should be normalised to remove redundancy and so avoid insertion, update and deletion anomalies; this keeps the data consistent (and saves storage).
b) Attribute closures: C does not appear on the right of any dependency, so every candidate key must contain C. C+ = {C}, so C alone is not a key.
BC+ = {B, C} -> (BC -> ADE) = {A, B, C, D, E}: BC is a key, and B and C alone are not, so BC is a candidate key.
CD+ = {C, D} -> (D -> B) = {B, C, D} -> (BC -> ADE) = {A, B, C, D, E}: CD is a candidate key.
AC+ = {A, C} and CE+ = {C, E} do not grow, so the candidate keys are BC and CD (prime attributes B, C, D).
c) BC -> ADE: the left side is a key - fine for BCNF. D -> B: D is not a superkey, so R is NOT in BCNF; but B is a prime attribute, so this dependency is allowed in 3NF. There are no partial dependencies of non-prime attributes (A, E) on part of a key. R is therefore in 3NF (the highest normal form it satisfies).
d) Decompose on the violating dependency D -> B:
R1(D, B) with key D (D -> B);
R2(A, C, D, E) with key CD (from CD -> B and BC -> ADE we get CD -> AE).
Both relations are in BCNF. The decomposition is lossless, because the common attribute D is the key of R1. (The dependency BC -> ADE is not preserved in a single relation - BCNF cannot always preserve every dependency.)', null, '[{"point": "a) Normalisation: organising relations by splitting them according to functional dependencies (1NF, 2NF, 3NF, BCNF) to reduce redundancy (1); reason: avoids insertion, update and deletion anomalies/ keeps data consistent, saves space (1) (2)", "marks": 2}, {"point": "b) C is never on a right-hand side, so every key contains C. BC+ = ABCDE and CD+ = CDB -> ABCDE; C alone is not a key: candidate keys BC and CD (1)", "marks": 1}, {"point": "c) 3NF: BC -> ADE has a key on the left; D -> B has a non-key left side but B is prime (part of key BC), so 3NF holds and BCNF fails (1)", "marks": 1}, {"point": "d) Split on D -> B: R1(D, B) with key D and R2(A, C, D, E) with key CD (CD -> AE); both in BCNF; lossless (common attribute D is a key of R1); BC -> ADE is not preserved (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, ICT", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2013-part2', 2, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'S2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 3. Answer the following on multiplexers.
a) What is meant by a multiplexer and a demultiplexer? (2 marks)
b) Draw the block diagram, the truth table and the logic diagram of a 4-to-1 line multiplexer. (3 marks)', 'a) A multiplexer (MUX, ''many to one'', data selector) is a combinational circuit with 2^n data inputs, n select lines and one output; the binary value on the select lines chooses which input is connected to the output. It lets many signals share one line.
A demultiplexer (DEMUX, ''one to many'', data distributor) does the reverse: it has one data input, n select lines and 2^n outputs, and the select lines choose which output receives the input.
b) 4-to-1 line multiplexer:
Block diagram: a box with four data inputs I0, I1, I2, I3 on the left, two select inputs S1 and S0 at the bottom, and one output Y on the right (an enable input may be shown).
Truth table:
S1 S0 | Y
0  0  | I0
0  1  | I1
1  0  | I2
1  1  | I3
Boolean expression: Y = S1''S0''I0 + S1''S0 I1 + S1 S0'' I2 + S1 S0 I3.
Logic diagram: two NOT gates give S1'' and S0''; four 3-input AND gates form S1''S0''I0, S1''S0 I1, S1 S0'' I2 and S1 S0 I3; the four AND outputs go into one 4-input OR gate whose output is Y.', null, '[{"point": "a) Multiplexer (MUX, data selector): selects one of 2^n input lines and sends it to a single output, under control of n select lines (1); demultiplexer (DEMUX, data distributor): sends one input to one of 2^n outputs chosen by n select lines (1) (2)", "marks": 2}, {"point": "b) Block diagram: inputs I0-I3, select lines S1 S0, output Y (optional enable) (1); truth table S1 S0 = 00 -> I0, 01 -> I1, 10 -> I2, 11 -> I3 (1); logic diagram: Y = S1''S0''I0 + S1''S0 I1 + S1 S0'' I2 + S1 S0 I3 - two NOT gates, four 3-input AND gates, one 4-input OR gate (1) (3)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, ICT", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2013-part2', 3, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'S3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 4. Answer the following on subnetting.
a) State two benefits of subnetting a network. (2 marks)
b) How many subnets, and how many hosts per subnet, can you get from the network 172.31.0.0/28? (2 marks)
c) What is the last valid host on the subnetwork 172.26.106.0/24? (1 mark)', 'a) Benefits of subnetting (any two):
1. Smaller broadcast domains - broadcasts stay inside each subnet, so there is less traffic and better performance.
2. Better security and control - departments can be separated and traffic between subnets filtered by routers/ firewalls (ACLs).
3. Efficient use of IP addresses - the address block is divided to match the number of hosts needed.
4. Easier management and troubleshooting - problems are isolated to one subnet, and the design follows the organisation''s layout.
b) 172.31.0.0 is a class B address, so its default mask is /16. With /28: subnet bits = 28 - 16 = 12, so 2^12 = 4096 subnets; host bits = 32 - 28 = 4, so 2^4 - 2 = 14 usable hosts per subnet (the all-zeros network address and all-ones broadcast address are excluded). (If 172.31.0.0/28 is read as one subnet only, it has 14 usable hosts, 172.31.0.1 to 172.31.0.14.)
c) 172.26.106.0/24: network address 172.26.106.0, broadcast address 172.26.106.255, valid hosts 172.26.106.1 to 172.26.106.254. The last valid host is 172.26.106.254.', null, '[{"point": "a) Any two (1 each): smaller broadcast domains/ less broadcast traffic and better performance; better security and control (separate departments, ACLs between subnets); efficient use of the address space; easier management and troubleshooting; follows the physical/ organisational layout (2)", "marks": 2}, {"point": "b) 172.31.0.0 is class B (default /16): 28 - 16 = 12 subnet bits -> 2^12 = 4096 subnets (1); 32 - 28 = 4 host bits -> 2^4 - 2 = 14 usable hosts per subnet (1) (2)", "marks": 2}, {"point": "c) /24: network 172.26.106.0, broadcast 172.26.106.255, last valid host 172.26.106.254 (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, ICT", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2013-part2', 4, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'S4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I: Kuenphen Technical Staff Management (KTSM)
Kuenphen Technical Staff Management (KTSM) is a unique type of temporary staffing agency. Many organisations today hire highly skilled technical employees on a short-term, temporary basis to assist with special projects or to provide a needed technical skill. KTSM negotiates contracts with its client companies in which it agrees to provide temporary staff in specific job categories for a specific cost. For example, KTSM has a contract with a mining company, in which it agrees to supply geologists with at least a master''s degree for Nu. 15000 per week. KTSM has contracts with a wide range of companies and can place almost any type of professional or technical staff member, from computer programmers to geologists to architects.
When a KTSM client company determines that it will need a temporary professional or technical employee, it issues a staffing request against the contract it had previously negotiated with KTSM. When a staffing request is received by KTSM''s contract manager, the contract number referenced on the staffing request is entered into the contract database. Using information from the database, the contract manager reviews the terms and conditions of the contract and determines whether the staffing request is valid. The staffing request is valid if the contract has not expired, the type of professional or technical employee requested is listed on the original contract, and the requested fee falls within the negotiated fee range. If the staffing request is not valid, the contract manager sends the staffing request back to the client with a letter stating why the staffing request cannot be filled, and a copy of the letter is filed. If the staffing request is valid, the contract manager enters the staffing request into the staffing request database as an outstanding staffing request. The staffing request is then sent to the KTSM placement department.
In the placement department, the type of staff member, experience and qualifications requested on the staffing request are checked against the database of available professional and technical staff. If a qualified individual is found, he or she is marked "reserved" in the staff database. If a qualified individual cannot be found in the database or is not immediately available, the placement department creates a memo that explains the inability to meet the staffing request and attaches it to the staffing request. All staffing requests are then sent to the arrangements department.
In the arrangements department, the prospective temporary employee is contacted and asked to agree to the placement. After the placement details have been worked out and agreed to, the staff member is marked "placed" in the staff database. A copy of the staffing request and a bill for the placement fee are sent to the client. Finally, the staffing request, the "unable to fill" memo (if any) and a copy of the placement fee bill are sent to the contract manager. If the staffing request was filled, the contract manager closes the open staffing request in the database. If the staffing request could not be filled, the client is notified. The staffing request, placement fee bill and "unable to fill" memo are then filed in the contract office.

1. Develop a use case for each of the major processes in the KTSM scenario. (10 marks)', 'Major processes (use cases): 1. Validate staffing request; 2. Search for and reserve staff; 3. Arrange placement and bill client; 4. Close and file staffing request.
Use case 1: Validate staffing request. Primary actor: client company (staffing request); handled by the contract manager. Trigger: a staffing request arrives. Preconditions: client has a contract with KTSM.
Normal flow: 1. Contract manager receives the staffing request. 2. Enters the contract number into the contract database. 3. Retrieves the contract terms. 4. Checks that the contract has not expired, the staff type requested is on the contract and the requested fee is within the negotiated range. 5. If valid, enters the request into the staffing request database as ''outstanding''. 6. Sends the request to the placement department.
Alternate flow: 4a. Request not valid - writes a rejection letter giving the reason, sends it with the request back to the client and files a copy. Postcondition: valid request recorded as outstanding.
Use case 2: Search for and reserve staff. Actor: placement department. Trigger: valid staffing request received. Normal flow: 1. Read staff type, experience and qualifications requested. 2. Search the staff database for available qualified staff. 3. Mark the chosen person ''reserved''. 4. Send the request to the arrangements department. Alternate flow: 2a. No qualified/ available person - create an ''unable to fill'' memo, attach it to the request and send to arrangements. Postcondition: staff reserved or memo attached.
Use case 3: Arrange placement and bill client. Actor: arrangements department; secondary actors: temporary staff member, client. Trigger: request (with reservation or memo) received. Normal flow: 1. Contact the reserved staff member and ask him or her to agree to the placement. 2. Work out and agree placement details. 3. Mark the staff member ''placed'' in the staff database. 4. Send a copy of the request and the placement fee bill to the client. 5. Send the request, any memo and a copy of the bill to the contract manager. Alternate flow: 1a. Staff member declines or memo attached - no placement; documents forwarded to the contract manager. Postcondition: staff placed and client billed.
Use case 4: Close staffing request. Actor: contract manager. Trigger: documents returned from arrangements. Normal flow: 1. If filled, close the outstanding staffing request in the database. 2. File the request, bill and memo in the contract office. Alternate flow: 1a. Not filled - notify the client, then file. Postcondition: request closed and filed.', null, '[{"point": "Identifies the major processes/ use cases: (1) Process staffing request - validate against contract (contract manager); (2) Find/ reserve staff (placement department); (3) Arrange placement and bill client (arrangements department); (4) Close/ file staffing request and notify client (contract manager) (2)", "marks": 2}, {"point": "Each use case written in standard form: name, ID, primary actor, stakeholders and interests, trigger, preconditions, normal flow of events (numbered steps), alternate/ exceptional flows, postconditions; major inputs and outputs (2 marks per complete use case, any four) (8)", "marks": 8}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, ICT", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2013-case1', 1, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I: Kuenphen Technical Staff Management (KTSM)
Kuenphen Technical Staff Management (KTSM) is a unique type of temporary staffing agency. Many organisations today hire highly skilled technical employees on a short-term, temporary basis to assist with special projects or to provide a needed technical skill. KTSM negotiates contracts with its client companies in which it agrees to provide temporary staff in specific job categories for a specific cost. For example, KTSM has a contract with a mining company, in which it agrees to supply geologists with at least a master''s degree for Nu. 15000 per week. KTSM has contracts with a wide range of companies and can place almost any type of professional or technical staff member, from computer programmers to geologists to architects.
When a KTSM client company determines that it will need a temporary professional or technical employee, it issues a staffing request against the contract it had previously negotiated with KTSM. When a staffing request is received by KTSM''s contract manager, the contract number referenced on the staffing request is entered into the contract database. Using information from the database, the contract manager reviews the terms and conditions of the contract and determines whether the staffing request is valid. The staffing request is valid if the contract has not expired, the type of professional or technical employee requested is listed on the original contract, and the requested fee falls within the negotiated fee range. If the staffing request is not valid, the contract manager sends the staffing request back to the client with a letter stating why the staffing request cannot be filled, and a copy of the letter is filed. If the staffing request is valid, the contract manager enters the staffing request into the staffing request database as an outstanding staffing request. The staffing request is then sent to the KTSM placement department.
In the placement department, the type of staff member, experience and qualifications requested on the staffing request are checked against the database of available professional and technical staff. If a qualified individual is found, he or she is marked "reserved" in the staff database. If a qualified individual cannot be found in the database or is not immediately available, the placement department creates a memo that explains the inability to meet the staffing request and attaches it to the staffing request. All staffing requests are then sent to the arrangements department.
In the arrangements department, the prospective temporary employee is contacted and asked to agree to the placement. After the placement details have been worked out and agreed to, the staff member is marked "placed" in the staff database. A copy of the staffing request and a bill for the placement fee are sent to the client. Finally, the staffing request, the "unable to fill" memo (if any) and a copy of the placement fee bill are sent to the contract manager. If the staffing request was filled, the contract manager closes the open staffing request in the database. If the staffing request could not be filled, the client is notified. The staffing request, placement fee bill and "unable to fill" memo are then filed in the contract office.

2. Create the context diagram for the system described above. (5 marks)', 'Context diagram (Gane and Sarson or DeMarco-Yourdon notation): one process in the middle, ''0 KTSM Staffing System''. No data stores are shown at this level.
External entity CLIENT: flows into the system - staffing request (and negotiated contract details); flows out to the client - rejection letter (invalid request), copy of the filled staffing request/ placement confirmation, placement fee bill, notice that the request could not be filled.
External entity STAFF MEMBER (temporary employee): flows out - placement offer/ request to agree; flows in - agreement to placement (and the staff member''s details and availability when registering).
Assumptions: KTSM departments (contract manager, placement, arrangements) are inside the system; the databases are internal data stores.', null, '[{"point": "Single process ''0 KTSM Staffing System'' in the centre (1)", "marks": 1}, {"point": "External entities: Client (company) and Staff member/ temporary employee (1)", "marks": 1}, {"point": "Flows from client: staffing request (and contract); to client: rejection letter, placement confirmation/ copy of request, placement fee bill, ''unable to fill'' notice (2)", "marks": 2}, {"point": "Flows with staff member: placement offer/ request to agree; agreement/ acceptance (and availability details); no data stores shown at context level; correct DFD notation (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, ICT", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2013-case1', 2, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I: Kuenphen Technical Staff Management (KTSM)
Kuenphen Technical Staff Management (KTSM) is a unique type of temporary staffing agency. Many organisations today hire highly skilled technical employees on a short-term, temporary basis to assist with special projects or to provide a needed technical skill. KTSM negotiates contracts with its client companies in which it agrees to provide temporary staff in specific job categories for a specific cost. For example, KTSM has a contract with a mining company, in which it agrees to supply geologists with at least a master''s degree for Nu. 15000 per week. KTSM has contracts with a wide range of companies and can place almost any type of professional or technical staff member, from computer programmers to geologists to architects.
When a KTSM client company determines that it will need a temporary professional or technical employee, it issues a staffing request against the contract it had previously negotiated with KTSM. When a staffing request is received by KTSM''s contract manager, the contract number referenced on the staffing request is entered into the contract database. Using information from the database, the contract manager reviews the terms and conditions of the contract and determines whether the staffing request is valid. The staffing request is valid if the contract has not expired, the type of professional or technical employee requested is listed on the original contract, and the requested fee falls within the negotiated fee range. If the staffing request is not valid, the contract manager sends the staffing request back to the client with a letter stating why the staffing request cannot be filled, and a copy of the letter is filed. If the staffing request is valid, the contract manager enters the staffing request into the staffing request database as an outstanding staffing request. The staffing request is then sent to the KTSM placement department.
In the placement department, the type of staff member, experience and qualifications requested on the staffing request are checked against the database of available professional and technical staff. If a qualified individual is found, he or she is marked "reserved" in the staff database. If a qualified individual cannot be found in the database or is not immediately available, the placement department creates a memo that explains the inability to meet the staffing request and attaches it to the staffing request. All staffing requests are then sent to the arrangements department.
In the arrangements department, the prospective temporary employee is contacted and asked to agree to the placement. After the placement details have been worked out and agreed to, the staff member is marked "placed" in the staff database. A copy of the staffing request and a bill for the placement fee are sent to the client. Finally, the staffing request, the "unable to fill" memo (if any) and a copy of the placement fee bill are sent to the contract manager. If the staffing request was filled, the contract manager closes the open staffing request in the database. If the staffing request could not be filled, the client is notified. The staffing request, placement fee bill and "unable to fill" memo are then filed in the contract office.

3. Create the DFD fragments for each of the use cases outlined in question 1, and then combine them into the Level-0 DFD. (15 marks)', 'Data stores: D1 Contracts; D2 Staffing Requests; D3 Staff (available professional and technical staff); D4 Contract Office Files.
Fragment 1 - Process 1 ''Validate Staffing Request'': in - staffing request from CLIENT; reads contract terms from D1; out - rejection letter to CLIENT and letter copy to D4 (invalid); outstanding request written to D2 and ''valid staffing request'' passed on (valid).
Fragment 2 - Process 2 ''Find and Reserve Staff'': in - valid staffing request; reads D3 staff details; writes ''reserved'' status to D3; out - ''reserved staffing request'' or ''request with unable-to-fill memo''.
Fragment 3 - Process 3 ''Arrange Placement'': in - reserved request or request with memo; out - placement offer to STAFF MEMBER; in - agreement from STAFF MEMBER; writes ''placed'' status to D3; out - copy of request and placement fee bill to CLIENT; out - placement documents (request, memo, bill copy) to process 4.
Fragment 4 - Process 4 ''Close Staffing Request'': in - placement documents; updates D2 (closes outstanding request); out - ''request not filled'' notice to CLIENT; writes request, bill and memo to D4.
Level-0 DFD: the four processes drawn together, numbered 1-4, with the two external entities (CLIENT, STAFF MEMBER) and stores D1-D4. Internal flows: 1 -> 2 valid staffing request; 2 -> 3 reserved request/ request with memo; 3 -> 4 placement documents. All flows to and from the external entities match the context diagram (balancing).', null, '[{"point": "Four fragments, one per use case, each with its process, the relevant external entity, data stores and labelled flows (2 marks each) (8)", "marks": 8}, {"point": "Data stores identified: D1 Contracts, D2 Staffing requests, D3 Staff, D4 Contract office files (letters, bills, memos) (2)", "marks": 2}, {"point": "Level-0 DFD: processes 1-4 numbered and joined by internal flows (valid request, reserved request/ memo, completed placement documents); flows balanced with the context diagram (3)", "marks": 3}, {"point": "Correct notation and naming: verb-phrase processes, noun flows, no flow between two entities or two stores directly (2)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, ICT", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2013-case1', 3, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I: Kuenphen Technical Staff Management (KTSM)
Kuenphen Technical Staff Management (KTSM) is a unique type of temporary staffing agency. Many organisations today hire highly skilled technical employees on a short-term, temporary basis to assist with special projects or to provide a needed technical skill. KTSM negotiates contracts with its client companies in which it agrees to provide temporary staff in specific job categories for a specific cost. For example, KTSM has a contract with a mining company, in which it agrees to supply geologists with at least a master''s degree for Nu. 15000 per week. KTSM has contracts with a wide range of companies and can place almost any type of professional or technical staff member, from computer programmers to geologists to architects.
When a KTSM client company determines that it will need a temporary professional or technical employee, it issues a staffing request against the contract it had previously negotiated with KTSM. When a staffing request is received by KTSM''s contract manager, the contract number referenced on the staffing request is entered into the contract database. Using information from the database, the contract manager reviews the terms and conditions of the contract and determines whether the staffing request is valid. The staffing request is valid if the contract has not expired, the type of professional or technical employee requested is listed on the original contract, and the requested fee falls within the negotiated fee range. If the staffing request is not valid, the contract manager sends the staffing request back to the client with a letter stating why the staffing request cannot be filled, and a copy of the letter is filed. If the staffing request is valid, the contract manager enters the staffing request into the staffing request database as an outstanding staffing request. The staffing request is then sent to the KTSM placement department.
In the placement department, the type of staff member, experience and qualifications requested on the staffing request are checked against the database of available professional and technical staff. If a qualified individual is found, he or she is marked "reserved" in the staff database. If a qualified individual cannot be found in the database or is not immediately available, the placement department creates a memo that explains the inability to meet the staffing request and attaches it to the staffing request. All staffing requests are then sent to the arrangements department.
In the arrangements department, the prospective temporary employee is contacted and asked to agree to the placement. After the placement details have been worked out and agreed to, the staff member is marked "placed" in the staff database. A copy of the staffing request and a bill for the placement fee are sent to the client. Finally, the staffing request, the "unable to fill" memo (if any) and a copy of the placement fee bill are sent to the contract manager. If the staffing request was filled, the contract manager closes the open staffing request in the database. If the staffing request could not be filled, the client is notified. The staffing request, placement fee bill and "unable to fill" memo are then filed in the contract office.

4. Create a Level-1 DFD for the most complicated use case. (10 marks)', 'Most complicated use case: 1 Validate Staffing Request (it has the most checks and two outcomes). (Process 3 Arrange Placement is also acceptable.)
Level-1 DFD for process 1:
1.1 Receive Staffing Request - in: staffing request from CLIENT; out: contract number and request details.
1.2 Retrieve Contract - reads D1 Contracts using the contract number; out: contract terms.
1.3 Check Validity - compares the request with the contract terms: contract not expired, staff type listed on the contract, fee within the negotiated range; out: ''valid request'' or ''invalid request with reason''.
1.4 Prepare Rejection - in: invalid request with reason; out: rejection letter and the request to CLIENT; letter copy to D4 Contract Office Files.
1.5 Record Outstanding Request - in: valid request; writes the request to D2 Staffing Requests as outstanding; out: valid staffing request to process 2 (placement department).
Balancing: the inputs (staffing request, contract data) and outputs (rejection letter, letter copy, outstanding request, valid staffing request) are the same as those of process 1 in the Level-0 DFD.', null, '[{"point": "Chooses a suitable most complex process (e.g. 1 Validate staffing request or 3 Arrange placement) and justifies the choice (1)", "marks": 1}, {"point": "Decomposes it into 3-6 sub-processes numbered 1.1, 1.2 ... (or 3.1, 3.2 ...) in logical order (4)", "marks": 4}, {"point": "Shows the data stores and flows inside the process, including the decision/ alternate path (e.g. valid vs invalid) (3)", "marks": 3}, {"point": "Balanced with the parent process: same inputs and outputs as in the Level-0 DFD; correct notation (2)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, ICT", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2013-case1', 4, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I: Kuenphen Technical Staff Management (KTSM)
Kuenphen Technical Staff Management (KTSM) is a unique type of temporary staffing agency. Many organisations today hire highly skilled technical employees on a short-term, temporary basis to assist with special projects or to provide a needed technical skill. KTSM negotiates contracts with its client companies in which it agrees to provide temporary staff in specific job categories for a specific cost. For example, KTSM has a contract with a mining company, in which it agrees to supply geologists with at least a master''s degree for Nu. 15000 per week. KTSM has contracts with a wide range of companies and can place almost any type of professional or technical staff member, from computer programmers to geologists to architects.
When a KTSM client company determines that it will need a temporary professional or technical employee, it issues a staffing request against the contract it had previously negotiated with KTSM. When a staffing request is received by KTSM''s contract manager, the contract number referenced on the staffing request is entered into the contract database. Using information from the database, the contract manager reviews the terms and conditions of the contract and determines whether the staffing request is valid. The staffing request is valid if the contract has not expired, the type of professional or technical employee requested is listed on the original contract, and the requested fee falls within the negotiated fee range. If the staffing request is not valid, the contract manager sends the staffing request back to the client with a letter stating why the staffing request cannot be filled, and a copy of the letter is filed. If the staffing request is valid, the contract manager enters the staffing request into the staffing request database as an outstanding staffing request. The staffing request is then sent to the KTSM placement department.
In the placement department, the type of staff member, experience and qualifications requested on the staffing request are checked against the database of available professional and technical staff. If a qualified individual is found, he or she is marked "reserved" in the staff database. If a qualified individual cannot be found in the database or is not immediately available, the placement department creates a memo that explains the inability to meet the staffing request and attaches it to the staffing request. All staffing requests are then sent to the arrangements department.
In the arrangements department, the prospective temporary employee is contacted and asked to agree to the placement. After the placement details have been worked out and agreed to, the staff member is marked "placed" in the staff database. A copy of the staffing request and a bill for the placement fee are sent to the client. Finally, the staffing request, the "unable to fill" memo (if any) and a copy of the placement fee bill are sent to the contract manager. If the staffing request was filled, the contract manager closes the open staffing request in the database. If the staffing request could not be filled, the client is notified. The staffing request, placement fee bill and "unable to fill" memo are then filed in the contract office.

5. Create an Entity Relationship Diagram (ERD) for the KTSM system. Clearly list the entities, their attributes and identifiers, and the relationships. (10 marks)', 'Entities, attributes and identifiers (PK first):
CLIENT (client_id PK, name, address, contact person, phone, e-mail)
CONTRACT (contract_no PK, client_id FK, start_date, expiry_date)
JOB_CATEGORY (category_id PK, title e.g. geologist, programmer, architect, minimum qualification)
CONTRACT_LINE (contract_no FK + category_id FK = PK, minimum fee, maximum fee) - resolves the M:N between CONTRACT and JOB_CATEGORY and holds the negotiated fee range
STAFFING_REQUEST (request_no PK, contract_no FK, category_id FK, request_date, required experience, required qualifications, requested fee, status: outstanding/ filled/ not filled/ rejected)
STAFF_MEMBER (staff_id PK, name, address, phone, category_id FK, qualifications, years of experience, status: available/ reserved/ placed)
PLACEMENT (placement_id PK, request_no FK, staff_id FK, start_date, end_date, agreed fee)
BILL (bill_no PK, placement_id FK, bill_date, amount, paid status)
UNABLE_TO_FILL_MEMO (memo_no PK, request_no FK, date, reason) and REJECTION_LETTER (letter_no PK, request_no FK, date, reason) may be shown as entities or as attributes of the request.
Relationships (crow''s foot):
CLIENT 1 - signs - 0..M CONTRACT.
CONTRACT M - covers - N JOB_CATEGORY, resolved by CONTRACT_LINE (fee range).
CONTRACT 1 - receives - 0..M STAFFING_REQUEST.
STAFFING_REQUEST M - asks for - 1 JOB_CATEGORY.
STAFFING_REQUEST 1 - is filled by - 0..1 PLACEMENT.
STAFF_MEMBER 1 - is placed in - 0..M PLACEMENT (over time).
PLACEMENT 1 - is billed by - 1 BILL.
STAFFING_REQUEST 1 - has - 0..1 UNABLE_TO_FILL_MEMO.
The diagram draws each entity as a box with its attributes, PK underlined, and the relationship lines with the cardinalities above.', null, '[{"point": "Entities (any five): CLIENT, CONTRACT, JOB CATEGORY/ STAFF TYPE, STAFFING REQUEST, STAFF MEMBER, PLACEMENT, BILL (INVOICE), MEMO/ LETTER (3)", "marks": 3}, {"point": "Attributes with identifiers (underlined/ PK): e.g. Client(client_id, name, address, phone), Contract(contract_no, client_id, start/ expiry date), Contract_Line(contract_no, category_id, min/ max fee), Staff(staff_id, name, qualification, experience, status), Staffing_Request(request_no, contract_no, category_id, date, fee, status), Placement(placement_id, request_no, staff_id, start/ end date, agreed fee), Bill(bill_no, placement_id, amount, date) (3)", "marks": 3}, {"point": "Relationships with cardinality: Client signs 1:M Contract; Contract covers M:N Job category (via contract line with fee range); Contract has 1:M Staffing request; Staffing request asks for M:1 Job category; Staffing request is filled by 1:0..1 Placement; Staff member 1:M Placement; Placement 1:1 Bill (3)", "marks": 3}, {"point": "Correct ERD notation (crow''s foot or Chen), optionality shown, M:N resolved (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, ICT", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2013-case1', 5, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C1Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C1Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II: Architecture design for a Bhutanese music online system
A Bhutanese music company is interested in developing a digital music download system and has carried out the requirements analysis. The selected non-functional requirements for the company, based on the analysis undertaken, are given in the table below. Based on these requirements, and making assumptions wherever necessary, complete the following tasks.
Selected non-functional requirements for the online music system:
1. Operational requirements
- Technical environment: 1.1 The system will work over the web environment with a web browser and an audio player. 1.2 Customers will need only a web browser and audio player on their desktops.
- System integration: 1.3 The Internet system will read information from the main music information database, which contains basic information about tracks (e.g. title, artist, ID number, price). The Internet system will not write information to the main music information database. 1.4 The Internet system will read and write to the main customer database.
- Portability: 1.5 The system will need to remain current with evolving Web standards, especially those pertaining to music formats.
- Maintainability: 1.6 No special maintainability requirements are anticipated.
2. Performance requirements
- Speed: 2.1 Response time must be less than 7 seconds. 2.2 Download speeds must be maintained above the industry norm. 2.3 Customers must be able to specify the type of Internet connection used for the download.
- Capacity: 2.4 There will be a maximum of 100 simultaneous users at peak times. 2.5 The system will support streaming audio to up to 50 simultaneous users.
- Availability and reliability: 2.6 The system should be available 24/7. 2.7 The system shall have 99% uptime performance.
3. Security requirements
- System value: 3.1 No special system value requirements are anticipated.
- Access control: 3.2 Customers can access their accounts with a username and password.
- Encryption/ authentication: 3.3 Customer payment information must be transmitted securely.
- Virus control: 3.4 Downloads must be verified as virus free.
4. Cultural and political requirements
- Multilingual: 4.1 A language option for Dzongkha is anticipated.
- Customisation: 4.2 No special customisation requirements anticipated.
- Unstated norms: 4.3 No special unstated norms requirements anticipated.
- Legal: 4.4 No special legal requirements are anticipated.

1. Create an architecture design which is best suited to meet the requirements of the online music system. State your reasons and justify your options. (15 marks)', 'Recommended architecture: a three-tier (n-tier) client-server architecture with thin clients (web browsers).
Tiers:
1. Presentation tier (client): the customer''s web browser and audio player on the desktop - nothing else to install (requirements 1.1, 1.2).
2. Web/ media tier (in a DMZ behind a firewall): two web servers behind a load balancer serve the pages (HTTPS); a separate streaming and download (media) server stores the music files and handles streaming to up to 50 users and downloads.
3. Application tier: an application server runs the business logic - search and browse the catalogue, shopping cart, account management, payment processing through a payment gateway, virus checking of download files, language selection (English/ Dzongkha).
4. Data tier (internal network): the existing main music information database (accessed read-only, 1.3) and the customer database (read/ write, 1.4), with regular backups.
Diagram: Internet -> router -> firewall -> DMZ (load balancer, web servers, media server) -> internal firewall -> application server -> database servers (music DB, customer DB) -> backup storage; payment gateway reached securely from the application server.
Justification: a browser-based thin client is cheap and portable and meets 1.1-1.2; separating tiers isolates the databases from the Internet (security) and makes it easy to enforce read-only access to the music database; tiers can be scaled independently (add web or media servers) for 100 simultaneous users and 50 streams (2.4-2.5); a dedicated media server, enough bandwidth (or a content delivery network) and file formats for different connection types meet the download speed requirements (2.2-2.3); load balancing, redundant servers, RAID and UPS give 24/7 operation and 99% uptime (2.6-2.7); the web tier can be updated for new web and music standards without changing the clients (1.5).
Alternatives rejected: server-based (mainframe/ host) processing is costly and inflexible; client-based (fat client) would need installed software, against 1.2; a two-tier design would put business logic in the database or client, reducing security and scalability.', null, '[{"point": "Chooses a multi-tier (three/ n-tier) client-server, thin-client (web browser) architecture: presentation (browser + audio player), web server, application server, database tier (main music database read-only, customer database read/ write) (4)", "marks": 4}, {"point": "Architecture diagram: Internet -> firewall/ DMZ with load-balanced web servers and streaming/ download (media) server -> application server -> internal database servers; payment gateway link; backup (4)", "marks": 4}, {"point": "Justification linked to requirements: thin client meets 1.1-1.2; tiers allow read-only access to music DB (1.3) and read/ write to customer DB (1.4); scalability for 100 users/ 50 streams (2.4-2.5); separate media server and bandwidth/ CDN for download speed (2.2); redundancy for 24/7 and 99% uptime (2.6-2.7) (5)", "marks": 5}, {"point": "Compares/ rejects alternatives (server-based mainframe, client-based fat client, two-tier) with reasons such as cost, maintainability, portability to new web standards (1.5) (2)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, ICT", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2013-case2', 1, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II: Architecture design for a Bhutanese music online system
A Bhutanese music company is interested in developing a digital music download system and has carried out the requirements analysis. The selected non-functional requirements for the company, based on the analysis undertaken, are given in the table below. Based on these requirements, and making assumptions wherever necessary, complete the following tasks.
Selected non-functional requirements for the online music system:
1. Operational requirements
- Technical environment: 1.1 The system will work over the web environment with a web browser and an audio player. 1.2 Customers will need only a web browser and audio player on their desktops.
- System integration: 1.3 The Internet system will read information from the main music information database, which contains basic information about tracks (e.g. title, artist, ID number, price). The Internet system will not write information to the main music information database. 1.4 The Internet system will read and write to the main customer database.
- Portability: 1.5 The system will need to remain current with evolving Web standards, especially those pertaining to music formats.
- Maintainability: 1.6 No special maintainability requirements are anticipated.
2. Performance requirements
- Speed: 2.1 Response time must be less than 7 seconds. 2.2 Download speeds must be maintained above the industry norm. 2.3 Customers must be able to specify the type of Internet connection used for the download.
- Capacity: 2.4 There will be a maximum of 100 simultaneous users at peak times. 2.5 The system will support streaming audio to up to 50 simultaneous users.
- Availability and reliability: 2.6 The system should be available 24/7. 2.7 The system shall have 99% uptime performance.
3. Security requirements
- System value: 3.1 No special system value requirements are anticipated.
- Access control: 3.2 Customers can access their accounts with a username and password.
- Encryption/ authentication: 3.3 Customer payment information must be transmitted securely.
- Virus control: 3.4 Downloads must be verified as virus free.
4. Cultural and political requirements
- Multilingual: 4.1 A language option for Dzongkha is anticipated.
- Customisation: 4.2 No special customisation requirements anticipated.
- Unstated norms: 4.3 No special unstated norms requirements anticipated.
- Legal: 4.4 No special legal requirements are anticipated.

2. Specify the different software (operating system and special software) that would be required for the various components of the architecture, such as the client, web server, application server and database server. (15 marks)', 'Client: any desktop or laptop operating system (Windows, macOS, Linux) and, if wanted, mobile OS; a modern HTML5 web browser (Chrome, Firefox, Edge, Safari) and an audio player or browser audio support with codecs for the chosen formats (MP3, AAC, OGG); antivirus software is recommended. Nothing else needs installing (requirement 1.2).
Web servers and media server: a server operating system - Linux (Ubuntu Server, Red Hat/ Rocky Linux) for low cost and stability, or Windows Server; web server software Apache HTTP Server, Nginx or IIS, with an SSL/ TLS certificate for HTTPS; streaming software such as Icecast/ SHOUTcast, Wowza or Nginx with HLS for streaming audio and fast downloads; load-balancing software (HAProxy/ Nginx) if a hardware load balancer is not used.
Application server: server OS as above; an application platform - Java EE (Apache Tomcat, WildFly/ JBoss), PHP, ASP.NET or Node.js - running the catalogue, cart, accounts and checkout; payment gateway integration (secure API); an antivirus engine (e.g. ClamAV or a commercial scanner) to check every file before download (3.4); optional DRM/ licensing software; Unicode and localisation libraries so the interface can be offered in Dzongkha (4.1).
Database servers: server OS; a relational DBMS - MySQL, PostgreSQL, Oracle or Microsoft SQL Server - configured with Unicode (UTF-8) so Dzongkha text can be stored; database user accounts giving the web system read-only rights on the music database and read/ write on the customer database; backup and replication software.
All servers: host firewall, intrusion detection/ prevention, patch management, monitoring tools (e.g. Nagios/ Zabbix) to support 99% uptime, and log management.', null, '[{"point": "Client: any OS (Windows, macOS, Linux, mobile), modern web browser (HTML5) and audio player/ codecs (MP3, AAC); antivirus recommended (3)", "marks": 3}, {"point": "Web/ media server: server OS (Linux e.g. Ubuntu/ RHEL, or Windows Server); web server software (Apache/ Nginx/ IIS) with TLS certificate; streaming/ media server software (e.g. Icecast, Wowza, Nginx-RTMP/ HLS), load balancer software (4)", "marks": 4}, {"point": "Application server: server OS; application platform (Java EE - Tomcat/ JBoss, PHP, .NET, Node.js); e-commerce/ shopping cart, payment gateway API, DRM if needed, antivirus scanning engine for downloads (e.g. ClamAV), Unicode/ Dzongkha localisation support (4)", "marks": 4}, {"point": "Database server: server OS; RDBMS (MySQL/ PostgreSQL/ Oracle/ SQL Server) with Unicode; backup and replication software; monitoring and security software on all servers - firewall, IDS/ IPS, patch management (4)", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, ICT", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2013-case2', 2, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II: Architecture design for a Bhutanese music online system
A Bhutanese music company is interested in developing a digital music download system and has carried out the requirements analysis. The selected non-functional requirements for the company, based on the analysis undertaken, are given in the table below. Based on these requirements, and making assumptions wherever necessary, complete the following tasks.
Selected non-functional requirements for the online music system:
1. Operational requirements
- Technical environment: 1.1 The system will work over the web environment with a web browser and an audio player. 1.2 Customers will need only a web browser and audio player on their desktops.
- System integration: 1.3 The Internet system will read information from the main music information database, which contains basic information about tracks (e.g. title, artist, ID number, price). The Internet system will not write information to the main music information database. 1.4 The Internet system will read and write to the main customer database.
- Portability: 1.5 The system will need to remain current with evolving Web standards, especially those pertaining to music formats.
- Maintainability: 1.6 No special maintainability requirements are anticipated.
2. Performance requirements
- Speed: 2.1 Response time must be less than 7 seconds. 2.2 Download speeds must be maintained above the industry norm. 2.3 Customers must be able to specify the type of Internet connection used for the download.
- Capacity: 2.4 There will be a maximum of 100 simultaneous users at peak times. 2.5 The system will support streaming audio to up to 50 simultaneous users.
- Availability and reliability: 2.6 The system should be available 24/7. 2.7 The system shall have 99% uptime performance.
3. Security requirements
- System value: 3.1 No special system value requirements are anticipated.
- Access control: 3.2 Customers can access their accounts with a username and password.
- Encryption/ authentication: 3.3 Customer payment information must be transmitted securely.
- Virus control: 3.4 Downloads must be verified as virus free.
4. Cultural and political requirements
- Multilingual: 4.1 A language option for Dzongkha is anticipated.
- Customisation: 4.2 No special customisation requirements anticipated.
- Unstated norms: 4.3 No special unstated norms requirements anticipated.
- Legal: 4.4 No special legal requirements are anticipated.

3. Specify the different hardware that you would deploy for the various components of the architecture that you have discussed above. Justify each of your hardware specifications. (10 marks)', '(Indicative specifications - the answer should justify each against the requirements; exact figures change with technology.)
Client: the customer''s own PC, laptop or smartphone with an Internet connection and speakers/ headphones - no special hardware (1.2).
Web servers (two, behind a load balancer): rack servers with multi-core CPUs (e.g. 8+ cores), 16 GB RAM or more, two disks in RAID 1, dual network cards and dual power supplies. Justification: 100 simultaneous users with responses under 7 seconds; two servers so one can fail without stopping the service (24/7, 99% uptime).
Media (streaming/ download) server: multi-core CPU, 32 GB RAM for caching popular tracks, large fast storage in RAID 5/ 6 or 10 (or a SAN/ NAS) with SSD cache, 1-10 Gbps network interface. Justification: storing the music catalogue and serving 50 simultaneous streams plus downloads at above-norm speeds; RAID protects against disk failure.
Application server: multi-core CPU, 16-32 GB RAM, RAID 1 disks, redundant power. Justification: runs the business logic, virus scanning of downloads and payment processing for all users.
Database servers: multi-core CPU, 32 GB RAM or more (caching queries), RAID 10 storage for speed and protection, plus a standby/ replica server and a backup device (tape library, NAS or off-site/ cloud backup). Justification: data integrity of customer accounts and payments, fast queries, recovery after failure.
Supporting hardware: border router with sufficient Internet bandwidth, hardware firewall/ UTM, load balancer, managed Gigabit switches, UPS with generator back-up, server rack with cooling. Justification: security of the payment and customer data and continuous power and connectivity for 24/7 operation.', null, '[{"point": "Client: ordinary PC/ laptop (or smartphone) with Internet connection, speakers/ headphones - customers supply their own (1)", "marks": 1}, {"point": "Web servers (2, load balanced): multi-core CPU, adequate RAM (e.g. 8-16 GB or more), RAID disks, dual NICs and power supplies - justified by 100 simultaneous users, < 7 s response and redundancy (3)", "marks": 3}, {"point": "Media/ download server: large fast storage (RAID/ SAN, SSD cache) for music files, high network throughput (1-10 Gbps), more RAM - justified by 50 streams and fast downloads (2)", "marks": 2}, {"point": "Application and database servers: multi-core CPU, more RAM for caching queries, RAID 1/ 10 storage, backup device (tape/ NAS/ cloud) - justified by data integrity and 24/7 availability (2)", "marks": 2}, {"point": "Supporting hardware: hardware firewall, router, switches, load balancer, UPS and generator, rack and cooling; reasons tied to security and 99% uptime (2)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, ICT", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2013-case2', 3, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II: Architecture design for a Bhutanese music online system
A Bhutanese music company is interested in developing a digital music download system and has carried out the requirements analysis. The selected non-functional requirements for the company, based on the analysis undertaken, are given in the table below. Based on these requirements, and making assumptions wherever necessary, complete the following tasks.
Selected non-functional requirements for the online music system:
1. Operational requirements
- Technical environment: 1.1 The system will work over the web environment with a web browser and an audio player. 1.2 Customers will need only a web browser and audio player on their desktops.
- System integration: 1.3 The Internet system will read information from the main music information database, which contains basic information about tracks (e.g. title, artist, ID number, price). The Internet system will not write information to the main music information database. 1.4 The Internet system will read and write to the main customer database.
- Portability: 1.5 The system will need to remain current with evolving Web standards, especially those pertaining to music formats.
- Maintainability: 1.6 No special maintainability requirements are anticipated.
2. Performance requirements
- Speed: 2.1 Response time must be less than 7 seconds. 2.2 Download speeds must be maintained above the industry norm. 2.3 Customers must be able to specify the type of Internet connection used for the download.
- Capacity: 2.4 There will be a maximum of 100 simultaneous users at peak times. 2.5 The system will support streaming audio to up to 50 simultaneous users.
- Availability and reliability: 2.6 The system should be available 24/7. 2.7 The system shall have 99% uptime performance.
3. Security requirements
- System value: 3.1 No special system value requirements are anticipated.
- Access control: 3.2 Customers can access their accounts with a username and password.
- Encryption/ authentication: 3.3 Customer payment information must be transmitted securely.
- Virus control: 3.4 Downloads must be verified as virus free.
4. Cultural and political requirements
- Multilingual: 4.1 A language option for Dzongkha is anticipated.
- Customisation: 4.2 No special customisation requirements anticipated.
- Unstated norms: 4.3 No special unstated norms requirements anticipated.
- Legal: 4.4 No special legal requirements are anticipated.

4. Specify the network technologies and security features (hardware and software) that you recommend for the above architecture, and how to meet the cultural and political requirements (if any) of the proposed system. (10 marks)', 'Network technologies: a reliable high-bandwidth (fibre) Internet connection, preferably from two ISPs for redundancy; Gigabit (or 10 Gb) switched Ethernet inside the data centre; VLANs separating the DMZ (web and media servers) from the internal application and database network; a load balancer spreading users over the web servers; caching or a content delivery network so downloads stay fast; streaming over HTTP (e.g. HLS) with several bit rates, so customers can choose a file quality suited to the connection they specify (2.3); quality-of-service settings for streaming traffic.
Security features - hardware: a perimeter firewall/ UTM and an internal firewall creating a DMZ; IDS/ IPS appliance; redundant routers/ power for availability.
Security features - software: HTTPS (TLS) for all pages, and especially for logins and payment data (3.3); a PCI DSS-compliant payment gateway so card details are not stored locally; usernames with strong, salted and hashed passwords, account lockout and optional two-factor authentication (3.2); antivirus scanning of every music file when it is added and before it is offered for download (3.4); regular patching, least-privilege database accounts (read-only on the music database), web application firewall against SQL injection and XSS, logging and monitoring, and regular off-site backups.
Cultural and political requirements: the only one stated is a Dzongkha language option (4.1). Meet it by building the site with Unicode (UTF-8) throughout, Dzongkha fonts (e.g. Jomolhari/ DDC Uchen web fonts), a language switch on every page, translated menus and messages, and Dzongkha fields for track and artist names in the database. Customisation, unstated norms and legal requirements are ''none anticipated'', but the company should still respect copyright of Bhutanese artists and national ICT and payment rules.', null, '[{"point": "Network technologies: high-bandwidth (fibre) Internet links from two ISPs if possible, Gigabit/ 10 Gb Ethernet LAN, switches/ VLANs separating DMZ and internal network, load balancing, CDN/ caching, streaming protocols (HTTP/ HLS) with bit rates chosen by connection type (2.3) (3)", "marks": 3}, {"point": "Security hardware: perimeter and internal firewalls, DMZ, IDS/ IPS, UTM; security software: HTTPS/ TLS for logins and payment (3.3), PCI DSS-compliant payment gateway, hashed passwords and account lockout (3.2), antivirus scanning of uploaded/ downloaded files (3.4), patching, backups, logging/ monitoring (4)", "marks": 4}, {"point": "Cultural and political: Dzongkha language option (4.1) - Unicode (UTF-8) Dzongkha fonts, translated interface, Dzongkha track names in the database, language switch; respect copyright of Bhutanese artists; other items ''none anticipated'' (3)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, ICT", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2013-case2', 4, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A thin client in a client-server system is a computer that:', null, 'A thin client has little local processing or storage; applications run on the server (desktop virtualisation, terminal services) and the client mainly handles display and input.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Has the largest hard disk on the network', false, 1), ('B', 'Acts as the database server for other computers', false, 2), ('C', 'Relies on a server for most of its processing and storage', true, 3), ('D', 'Does all processing locally and never uses a network', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following provides end-to-end encryption and digital signing of the e-mail message itself, so that it stays protected even while stored on mail servers?', null, 'PGP (and S/MIME) encrypt and sign the message body itself; TLS protects only each connection between servers, and plain HTTP, SMTP and FTP give no encryption.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'FTP', false, 1), ('B', 'HTTP', false, 2), ('C', 'PGP (Pretty Good Privacy)', true, 3), ('D', 'SMTP without extensions', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The in-order traversal of a binary tree is D B E A C and its post-order traversal is D E B C A. What is its pre-order traversal?', null, 'The last post-order node, A, is the root; in-order puts D B E on the left (root B, children D and E) and C on the right. Pre-order (root, left, right) is A B D E C.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A D B E C', false, 1), ('B', 'A B D E C', true, 2), ('C', 'D B E A C', false, 3), ('D', 'A B C D E', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a Unix shell, the commands title=BHUTAN; export title; sh -c ''echo $title'' print BHUTAN. Why is ''export'' needed?', null, 'A shell variable is local to the current shell; export copies it into the environment passed to child processes. With single quotes, $title is expanded by the child shell, which sees it only if it was exported.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'It converts the variable into a command', false, 1), ('B', 'It makes the variable read-only', false, 2), ('C', 'It saves the variable permanently to the hard disk', false, 3), ('D', 'It places the variable in the environment, so the child shell started by sh can see it', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
commit;

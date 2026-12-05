-- ME Paper III (Technical, ICT): BCSE 2010, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'ict', 'ICT' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'ict') is null then raise exception 'unknown specialisation ict'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'How many broadcast domains are created when you segment a network with a 12-port switch?', null, 'A switch splits a network into separate collision domains (one per port, so 12) but all ports stay in ONE broadcast domain; only routers (or VLANs) split broadcast domains.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, ICT", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '5', false, 1), ('B', '1', true, 2), ('C', '12', false, 3), ('D', '2', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What type of Network Address Translation can be used to have one IP address allow many users to connect to the global Internet?', null, 'Port Address Translation (NAT overload) maps many private addresses to one public IP address, using different source port numbers to tell the sessions apart.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, ICT", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'PAT', true, 1), ('B', 'Static', false, 2), ('C', 'NAT', false, 3), ('D', 'Dynamic', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which protocol does DHCP use at the transport layer?', null, 'DHCP runs over UDP (server port 67, client port 68), since the client has no IP address yet and uses broadcasts.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, ICT", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'UDP', true, 1), ('B', 'IP', false, 2), ('C', 'TCP', false, 3), ('D', 'ARP', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'When data is encapsulated, which is the correct order?', null, 'Encapsulation down the layers: data (application) -> segment (transport) -> packet (network) -> frame (data link) -> bits (physical).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, ICT", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'segment, data, packet, frame, bit', false, 1), ('B', 'data, segment, frame, packet, bit', false, 2), ('C', 'data, segment, packet, frame, bit', true, 3), ('D', 'data, frame, packet, segment, bit', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Subnetting: what is the maximum number of IP addresses that can be assigned to hosts on a local subnet that uses the 255.255.255.224 subnet mask?', null, '255.255.255.224 = /27 leaves 5 host bits: 2^5 = 32 addresses, minus network and broadcast = 30 hosts.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, ICT", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '16', false, 1), ('B', '62', false, 2), ('C', '14', false, 3), ('D', '30', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'If you need to use a cable that is not affected by EMI, then your choice should be:', null, 'Fibre optic cable carries light, not electrical signals, so it is immune to electromagnetic interference; UTP and coaxial carry electrical signals.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, ICT", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'UTP', false, 1), ('B', 'Cat 5 UTP', false, 2), ('C', 'Fibre optic', true, 3), ('D', 'Coaxial cable', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the maximum data rate for the 802.11g wireless standard?', null, 'IEEE 802.11g works at 2.4 GHz with OFDM and a maximum data rate of 54 Mbps (802.11b: 11 Mbps).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, ICT", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '54 Mbps', true, 1), ('B', '6 Mbps', false, 2), ('C', '22 Mbps', false, 3), ('D', '11 Mbps', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Simple Object Access Protocol is a specification for exchanging structured information in', null, 'SOAP is an XML-based messaging protocol for exchanging structured information in the implementation of web services.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, ICT", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Web services', true, 1), ('B', 'Unix', false, 2), ('C', 'C++', false, 3), ('D', 'None of the above', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'When none of the attributes in a database relation have partial dependence on its concatenated key, the relation is said to be in ______.', null, 'A relation in 1NF with no partial dependency of a non-key attribute on part of a composite (concatenated) key is in second normal form.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, ICT", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'BCNF', false, 1), ('B', 'Platform independent', false, 2), ('C', '1NF', false, 3), ('D', '2NF', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Selection sort and quick sort both fall into the same category of sorting algorithms. What is this category?', null, 'Both work by swapping (interchanging) elements: selection sort swaps the smallest into place, quicksort swaps around a pivot. Only quicksort is divide-and-conquer or O(n log n) on average.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, ICT", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'O(n log n) sorts', false, 1), ('B', 'Interchange sorts', true, 2), ('C', 'Divide-and-conquer sorts', false, 3), ('D', 'Average time is quadratic', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the primary purpose of template functions?', null, 'A function template defines a function once with a type parameter, so the same function works with arguments of different types (e.g. max<int>, max<double>).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, ICT", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'To implement container classes', false, 1), ('B', 'To permit the use of the debugger without the -gstabs flag', false, 2), ('C', 'To allow a single function to be used with varying types of arguments', true, 3), ('D', 'To hide the name of the function from the linker (preventing duplicate symbols)', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following statements about coding standards is NOT true?', null, 'Coding standards cover naming, layout, comments and similar rules; the number of errors per 1000 lines (defect density) is a quality metric, not a coding standard.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, ICT", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Coding standards address the number of errors encountered per 1000 lines of code.', true, 1), ('B', 'Coding standards address naming of constants.', false, 2), ('C', 'Coding standards address layout of code text.', false, 3), ('D', 'Coding standards address the use of program comments.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which form of software development model is most suited to a system where all the requirements are known at the start of a project and remain stable throughout the project?', null, 'The waterfall model suits projects with well-understood, stable requirements fixed at the start; incremental, evolutionary and spiral models suit changing or unclear requirements.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, ICT", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Spiral model', false, 1), ('B', 'Waterfall model', true, 2), ('C', 'Evolutionary model', false, 3), ('D', 'Incremental model', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The feature in a programming language to reclaim unreachable memory after it had been dynamically allocated is called', null, 'Garbage collection automatically finds memory that is no longer reachable by the program and frees it (e.g. Java, C#); a memory leak is the problem it prevents.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, ICT", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Dynamic memory allocation', false, 1), ('B', 'Garbage collection', true, 2), ('C', 'Machine independence', false, 3), ('D', 'Memory leak', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 1. Write a C function that implements a queue as a linked list. (10 marks)', '#include <stdio.h>
#include <stdlib.h>

struct node {               /* one element of the queue */
    int data;
    struct node *next;
};
struct queue {              /* front = first to leave, rear = last added */
    struct node *front, *rear;
};

void init(struct queue *q) { q->front = q->rear = NULL; }

int isEmpty(struct queue *q) { return q->front == NULL; }

void enqueue(struct queue *q, int value) {      /* add at the rear */
    struct node *n = malloc(sizeof(struct node));
    if (n == NULL) { printf("Memory full\n"); return; }
    n->data = value;
    n->next = NULL;
    if (q->rear == NULL)          /* queue was empty */
        q->front = q->rear = n;
    else {
        q->rear->next = n;
        q->rear = n;
    }
}

int dequeue(struct queue *q, int *value) {       /* remove from the front */
    struct node *t;
    if (isEmpty(q)) { printf("Queue underflow\n"); return 0; }
    t = q->front;
    *value = t->data;
    q->front = t->next;
    if (q->front == NULL) q->rear = NULL;          /* queue is now empty */
    free(t);
    return 1;
}

void display(struct queue *q) {
    struct node *p;
    for (p = q->front; p != NULL; p = p->next) printf("%d ", p->data);
    printf("\n");
}

Explanation: the queue is first-in, first-out. New nodes are linked after the rear node and removed from the front, so both enqueue and dequeue take O(1) time, and the queue grows and shrinks dynamically with no fixed size (no overflow except when memory runs out). Dequeue checks for an empty queue, and the freed node''s memory is returned with free().', null, '[{"point": "Node structure with data and next pointer; queue structure with front and rear pointers, initialised to NULL (2)", "marks": 2}, {"point": "Enqueue: allocate node with malloc, check for allocation failure, link at rear, update rear (and front when empty) (3)", "marks": 3}, {"point": "Dequeue: check for empty queue (underflow), take value at front, move front, free the node, set rear to NULL when the queue becomes empty (3)", "marks": 3}, {"point": "Other operations/ correctness: isEmpty/ peek/ display, FIFO order, O(1) operations, correct C syntax (2)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, ICT", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2010-part2', 1, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'S1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'S1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 2. Name any 4 UML diagrams and explain their use. (10 marks)', 'UML diagrams are either structural (static) or behavioural (dynamic). Any four, for example:
1. Use case diagram (behavioural): shows the actors (users and external systems) and the use cases (functions) the system offers them, with include/ extend relationships. Used in requirements analysis to agree the scope of the system with users, e.g. Customer - Place order, Track order.
2. Class diagram (structural): shows the classes with their attributes and operations, and the relationships between them (association with multiplicity, aggregation/ composition, generalisation/ inheritance). Used in object-oriented design and as the basis for code and database design.
3. Sequence diagram (interaction): shows objects as lifelines and the messages they exchange in time order for one scenario (e.g. the steps of a login or a payment). Used to design and check how objects collaborate to carry out a use case.
4. Activity diagram (behavioural): a flowchart-like diagram of actions, decisions, forks/ joins (parallel work) and swimlanes. Used to model business processes and workflows and the logic of complex operations.
Others: state machine diagram (states of one object and the events that change them, e.g. an order: placed -> paid -> shipped), component diagram (software components and interfaces), deployment diagram (hardware nodes and the software deployed on them), object diagram (a snapshot of instances), communication diagram (messages between linked objects).', null, '[{"point": "Four correct UML diagrams named (e.g. use case, class, sequence, activity, state machine, component, deployment, object, communication) (2)", "marks": 2}, {"point": "Use of each explained: what it shows and when it is used in analysis/ design - 2 marks each (8)", "marks": 8}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, ICT", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2010-part2', 2, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'S2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'S2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I: Tiger Bank
Tiger Bank is a private bank that has just been licensed to start operations in a country called Tigerville. It plans to provide all kinds of banking and financial services such as deposits, loans, project-based financing, credit card facilities etc. It will be headquartered in the capital city in a big building. The headquarters will have five departments: finance, operations, human resources, policy and planning, and administration, all housed in the same building. The bank has identified branches throughout the big country, one in each of the 50 districts and each with about 100 people. The head office has about 2000 people.
When in operation it would have an enterprise banking software, a corporate website and other operations-related systems. All these systems will be housed with the head office.
You have been called in as an ICT expert to get their network infrastructure and other ICT aspects in place, both in individual offices and for the entire bank.

1. Provide network design solutions for each individual office, i.e. one for the headquarters and a generic one for the branches, since all branches are similar in nature. (10 marks)', 'Headquarters (about 2000 users, data centre): a three-tier hierarchical LAN. Core: two Layer 3 core switches connected redundantly (fibre), doing inter-VLAN routing. Distribution: a pair of switches per building block/ floor group. Access: stackable PoE access switches on each floor for the departments'' PCs, IP phones, printers and wireless access points (managed by a WLAN controller). Structured cabling: fibre backbone between floors, Cat 6 UTP to the desks. Data centre: servers for the core banking software, database, e-mail, directory (AD/ DNS/ DHCP) and backups in a separate server VLAN; the corporate website in a DMZ. Perimeter: two edge routers to two ISPs, next-generation firewalls (in a high-availability pair) with IPS and VPN, plus WAN routers that terminate the links to the 50 branches. UPS and generator power, network monitoring.
Generic branch (about 100 users): a branch router connecting to the WAN/ head office (with a backup link, e.g. 3G/ broadband VPN), a firewall/ UTM (often in the router), one or two 48-port managed PoE access switches, VLANs for staff PCs, tellers, ATM, CCTV and guest Wi-Fi, one or two access points, network printers and a UPS. Branches hold no main servers: they use the banking system at the head office over the WAN (perhaps a local caching/ authentication server).
Addressing: private ranges, e.g. 10.0.0.0/16 for HQ and 10.(100 + branch).0.0/24 per branch, with DHCP from HQ servers. The answer should include two labelled diagrams (HQ and branch).', null, '[{"point": "Headquarters design: hierarchical core/ distribution/ access with redundant core (L3) switches, access switches per floor/ department, structured cabling (fibre backbone, Cat 6 to desks), Wi-Fi (3)", "marks": 3}, {"point": "Data centre/ server farm at HQ (banking software, website in DMZ, mail, AD/ DNS/ DHCP), firewalls, edge routers to ISP and WAN, UPS/ redundancy (3)", "marks": 3}, {"point": "Generic branch design: branch router to WAN/ HQ, firewall/ UTM, one or two access switches (~100 users), VLANs for staff/ ATM/ CCTV, Wi-Fi, local print, UPS; no servers - systems accessed centrally (3)", "marks": 3}, {"point": "Diagrams labelled; IP addressing plan/ private ranges (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, ICT", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2010-case1', 1, null, null, (select id from public.specialisations where code = 'ict'), null)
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
  values ('ME', 'passage', 'Case I: Tiger Bank
Tiger Bank is a private bank that has just been licensed to start operations in a country called Tigerville. It plans to provide all kinds of banking and financial services such as deposits, loans, project-based financing, credit card facilities etc. It will be headquartered in the capital city in a big building. The headquarters will have five departments: finance, operations, human resources, policy and planning, and administration, all housed in the same building. The bank has identified branches throughout the big country, one in each of the 50 districts and each with about 100 people. The head office has about 2000 people.
When in operation it would have an enterprise banking software, a corporate website and other operations-related systems. All these systems will be housed with the head office.
You have been called in as an ICT expert to get their network infrastructure and other ICT aspects in place, both in individual offices and for the entire bank.

2. At the headquarters, since the different departments would handle different aspects of the business with different levels of confidentiality in the information, the management (which has already been constituted) has decided that it might not be a good idea to keep them all on a single network. What nifty solution would you recommend? Explain some additional benefits that your solution provides other than handling sensitive data. (10 marks)', 'Recommend Virtual LANs (VLANs, IEEE 802.1Q). Each department - finance, operations, human resources, policy and planning, administration - gets its own VLAN (and IP subnet) on the same physical switches; servers and management get their own VLANs too. Traffic between VLANs must pass through a Layer 3 switch or the firewall, where access control lists allow only the traffic each department needs (e.g. HR data reachable only by HR). This separates confidential traffic without building five separate physical networks.
Other benefits: 1. Performance - each VLAN is a smaller broadcast domain, so less broadcast traffic. 2. Flexibility - staff are grouped by function, not by location; a person who moves floors keeps the same VLAN by a configuration change, with no re-cabling. 3. Easier management and troubleshooting - problems are confined to one VLAN, and policies can be applied per department. 4. Lower cost - one set of switches and cabling serves all departments. 5. Quality of service - voice or critical banking traffic can be prioritised per VLAN. 6. Security in general - an infected PC or broadcast storm is contained in its VLAN.', null, '[{"point": "Solution: VLANs (virtual LANs) per department on the same switches, with inter-VLAN routing through a Layer 3 switch/ firewall and access control lists (4)", "marks": 4}, {"point": "Additional benefits (any three, 2 each): smaller broadcast domains/ better performance; flexibility - users grouped by function regardless of location, moves and changes by configuration; easier management and troubleshooting; cost saving (no separate physical networks); QoS per VLAN; containment of faults/ attacks (6)", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, ICT", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2010-case1', 2, null, null, (select id from public.specialisations where code = 'ict'), null)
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
  values ('ME', 'passage', 'Case I: Tiger Bank
Tiger Bank is a private bank that has just been licensed to start operations in a country called Tigerville. It plans to provide all kinds of banking and financial services such as deposits, loans, project-based financing, credit card facilities etc. It will be headquartered in the capital city in a big building. The headquarters will have five departments: finance, operations, human resources, policy and planning, and administration, all housed in the same building. The bank has identified branches throughout the big country, one in each of the 50 districts and each with about 100 people. The head office has about 2000 people.
When in operation it would have an enterprise banking software, a corporate website and other operations-related systems. All these systems will be housed with the head office.
You have been called in as an ICT expert to get their network infrastructure and other ICT aspects in place, both in individual offices and for the entire bank.

3. Explain to the management the different options that are available for them to connect the headquarters to the branch offices. Recommend one of them with good reasons. (10 marks)', 'Options: 1. Leased lines (point-to-point dedicated circuits, e.g. E1/ fibre) from each branch to HQ: private, guaranteed bandwidth and reliable, but expensive over long distances and for 50 sites (a hub-and-spoke of 50 circuits). 2. MPLS IP-VPN from a telecom provider: each site gets one connection to the provider''s MPLS network, which keeps the bank''s traffic separate; supports QoS and any-to-any connectivity and comes with a service-level agreement; cost is moderate. 3. Site-to-site IPsec VPN over the Internet (broadband/ DSL/ fibre): cheapest and quick to deploy, encrypted, but performance depends on the Internet and has no guarantee. 4. Wireless links: point-to-point microwave or VSAT satellite for remote districts with no terrestrial lines; satellite has high latency and cost per Mbps. 5. Older packet-switched services (Frame Relay, ATM, ISDN) - now being phased out. 6. Cellular (3G/ 4G) - mainly as a backup link.
Recommendation: an MPLS VPN (or leased lines where MPLS is not offered) as the primary WAN, with an encrypted IPsec VPN over broadband/ cellular (or VSAT for the most remote branches) as automatic backup. Reasons: a bank needs high availability for real-time core banking and ATMs, guaranteed bandwidth and QoS for transactions and voice, security (traffic kept private and also encrypted), central management, an SLA from the provider, and easy scaling when new branches open.', null, '[{"point": "Options described (any four): leased lines (point-to-point), MPLS VPN from a service provider, Frame Relay/ ATM (older), site-to-site IPsec VPN over the Internet/ broadband, metro Ethernet/ fibre, wireless (microwave, VSAT/ satellite), 3G/ 4G as backup (6)", "marks": 6}, {"point": "Recommendation with reasons: e.g. MPLS VPN (or leased lines) for 50 branches - secure, reliable, guaranteed bandwidth and QoS, SLA, any-to-any hub-and-spoke, scalable; with Internet IPsec VPN or VSAT/ cellular backup for remote districts (4)", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, ICT", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2010-case1', 3, null, null, (select id from public.specialisations where code = 'ict'), null)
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
  values ('ME', 'passage', 'Case I: Tiger Bank
Tiger Bank is a private bank that has just been licensed to start operations in a country called Tigerville. It plans to provide all kinds of banking and financial services such as deposits, loans, project-based financing, credit card facilities etc. It will be headquartered in the capital city in a big building. The headquarters will have five departments: finance, operations, human resources, policy and planning, and administration, all housed in the same building. The bank has identified branches throughout the big country, one in each of the 50 districts and each with about 100 people. The head office has about 2000 people.
When in operation it would have an enterprise banking software, a corporate website and other operations-related systems. All these systems will be housed with the head office.
You have been called in as an ICT expert to get their network infrastructure and other ICT aspects in place, both in individual offices and for the entire bank.

4. Based on your recommendations, the management has decided to establish the network and place the software systems. Recommend:
(i) an appropriate organisational set-up to manage the ICT systems in the bank at all levels (5 marks)
(ii) the different kinds of people required to manage the ICT systems, and their responsibilities (5 marks) (10 marks)', '(i) Organisational set-up: an ICT Department at the head office headed by a Chief Information Officer (or Head of ICT) who reports to the CEO and sits on an IT steering committee with the heads of the business departments (to set ICT strategy, approve projects and budgets). The ICT Department has units for: infrastructure and networks (WAN/ LAN, data centre), systems and applications (core banking, website, other systems), database administration, information security (separate from operations, reporting to management/ risk), and a service desk/ user support. Each of the 50 branches has an ICT officer or focal person who handles first-line support and reports to the ICT Department; a few regional support hubs may cover groups of districts. The set-up works under written ICT policies (security, backup, disaster recovery, acceptable use) and service levels.
(ii) People and responsibilities: Chief Information Officer/ IT manager - ICT strategy, budget, policies, vendors, reporting to management. Network administrators/ engineers - design, configure and monitor the LAN/ WAN, routers, switches, firewalls and links. System (server) administrators - servers, operating systems, directory, e-mail, backups and the data centre. Database administrators - the core banking database: performance, security, backup and recovery. Information security officer - security policy, access control, monitoring, audits, incident response. Application support/ developers and business analysts - support and customise the banking software and website, handle changes and reports. Web administrator - the corporate website. Help desk and branch IT support technicians - user support, PCs, printers, troubleshooting at the branches.', null, '[{"point": "(i) ICT division/ department at HQ headed by a Chief Information Officer/ head of ICT reporting to top management; units for infrastructure/ network, systems and applications, database, security, service desk; IT steering committee; ICT focal person/ officer at each branch reporting to HQ; policies, SLAs (5)", "marks": 5}, {"point": "(ii) Roles with responsibilities (any five, 1 each): CIO/ IT manager, network administrator/ engineer, system/ server administrator, database administrator, information security officer, application/ software support (developers, business analysts), web administrator, help desk/ IT support technicians, branch IT officer (5)", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, ICT", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2010-case1', 4, null, null, (select id from public.specialisations where code = 'ict'), null)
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
  values ('ME', 'passage', 'Case I: Tiger Bank
Tiger Bank is a private bank that has just been licensed to start operations in a country called Tigerville. It plans to provide all kinds of banking and financial services such as deposits, loans, project-based financing, credit card facilities etc. It will be headquartered in the capital city in a big building. The headquarters will have five departments: finance, operations, human resources, policy and planning, and administration, all housed in the same building. The bank has identified branches throughout the big country, one in each of the 50 districts and each with about 100 people. The head office has about 2000 people.
When in operation it would have an enterprise banking software, a corporate website and other operations-related systems. All these systems will be housed with the head office.
You have been called in as an ICT expert to get their network infrastructure and other ICT aspects in place, both in individual offices and for the entire bank.

5. During your involvement with the bank, a fresh IT graduate has been recruited as a trainee with the potential to be recruited if she is found good. Explain to her what these terms mean in networking (2 marks each):
(i) The command nslookup
(ii) Spanning tree protocol
(iii) Private IP addresses
(iv) Checksum
(v) Classless routing (10 marks)', '(i) nslookup (''name server lookup'') is a command-line tool (Windows, Linux) that sends queries to a DNS server: it finds the IP address of a host name (e.g. nslookup www.example.com), the name for an IP address (reverse lookup), and other records such as MX (mail) or NS. It is used to check and troubleshoot DNS.
(ii) Spanning Tree Protocol (STP, IEEE 802.1D) is a Layer 2 protocol for switched networks with redundant links. Switches exchange BPDUs, elect a root bridge and put redundant ports in a blocking state, so there is only one active path between any two points and no switching loops or broadcast storms; if an active link fails, a blocked port is opened (RSTP, 802.1w, converges faster).
(iii) Private IP addresses are address ranges reserved (RFC 1918) for use inside organisations and not routed on the public Internet: 10.0.0.0 - 10.255.255.255 (10.0.0.0/8), 172.16.0.0 - 172.31.255.255 (172.16.0.0/12) and 192.168.0.0 - 192.168.255.255 (192.168.0.0/16). They can be reused by any organisation; hosts reach the Internet through NAT/ PAT, which saves public IPv4 addresses and hides the internal network.
(iv) A checksum is a small value calculated from a block of data (e.g. by adding its words) and sent with it; the receiver recalculates it and, if it does not match, knows the data were corrupted in transit and discards or requests them again. Examples: the IPv4 header checksum, TCP and UDP checksums; Ethernet uses a stronger CRC (frame check sequence).
(v) Classless routing means routes are advertised and looked up with their subnet mask/ prefix length (e.g. 10.1.4.0/22), not assumed from the address class (A, B, C). It supports CIDR and VLSM, so address space is used efficiently and routes can be summarised (supernetting). Classless routing protocols include RIPv2, OSPF, EIGRP, IS-IS and BGP; classful ones (RIPv1, IGRP) do not send masks.', null, '[{"point": "(i) nslookup: command-line tool that queries DNS servers to find the IP address of a host name (or the reverse) and other records; used to troubleshoot DNS (2)", "marks": 2}, {"point": "(ii) STP (IEEE 802.1D): Layer 2 protocol that prevents switching loops in networks with redundant links by electing a root bridge and blocking redundant ports, re-opening them if a link fails (2)", "marks": 2}, {"point": "(iii) Private IP addresses: ranges reserved by RFC 1918 for internal networks, not routed on the Internet - 10.0.0.0/8, 172.16.0.0/12, 192.168.0.0/16; reach the Internet through NAT (2)", "marks": 2}, {"point": "(iv) Checksum: value computed from the data by the sender and recomputed by the receiver to detect errors in transmission (e.g. IP header, TCP/ UDP checksums; CRC in frames) (2)", "marks": 2}, {"point": "(v) Classless routing: routing that carries the subnet mask/ prefix length with each route (CIDR, VLSM), ignoring the old class A/B/C boundaries; protocols RIPv2, OSPF, EIGRP, BGP; allows route summarisation (2)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, ICT", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2010-case1', 5, null, null, (select id from public.specialisations where code = 'ict'), null)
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
  values ('ME', 'passage', 'Case II: Khephen Company orders and invoices
Khephen Company deals in hardware trading. The company supplies different hardware items depending on orders received from customers.
Invoices are sent to customers for clearing payment after supplying the items in the order to the customers.
The company currently manages the information in a spreadsheet. A sample of the spreadsheet is shown below.
Invoice no | Date | Customer name | Customer address | Item ID | Item description | Item quantity | Item price | Total item price | Total order price
125 | 2/3/2010 | Tashi | Changangkha | T400 | Laptop | 1 | Nu. 40,000 | Nu. 40,000 | Nu. 44,100
 | | | | A89 | Adaptor | 4 | Nu. 400 | Nu. 1,600 | Nu. 44,100
 | | | | U21 | USB Drive | 5 | Nu. 500 | Nu. 2,500 | Nu. 44,100
126 | 5/4/2010 | Pema | Motithang | PC755 | Dell Desktop | 1 | Nu. 25,000 | Nu. 25,000 | Nu. 75,000
 | | | | M25 | Mobile Phone | 5 | Nu. 10,000 | Nu. 50,000 | Nu. 75,000
The company has realised that the current approach of information management will not be sustainable and efficient as the spreadsheet becomes larger. The company has decided to use a software solution that supports Relational Database Management capability.
The company also felt the need to provide an online order collection site which would be accessible to any customer who has an Internet connection. The feature would directly interact with the company''s newly planned relational database and update related database tables for further processing of the order.
Based on the case given above, provide clear and concise solutions to the following questions.

1. As far as possible, you are required to limit accessing the database tables directly, especially while generating reports. One of the reports generated is a list of customers, with customer details, who made orders between 01/01/2009 and 01/03/2009. How would you generate this report while limiting access to the base tables? Write down SQL statements for generating this report. (15 marks)', 'Approach: build the report on a view. A view is a stored query (a virtual table): the report users or the report program are given permission to read the view only, and no rights on the base tables, so they see only the columns and rows the view exposes and cannot change the base data. (A stored procedure could also return the report.)
Assumed tables (from the 3NF design): Customer(CustomerID, Name, Address, Phone), Orders(OrderNo, OrderDate, CustomerID), OrderLine(OrderNo, ItemID, Quantity, UnitPrice), Item(ItemID, Description, Price).
CREATE VIEW CustomerOrders_JanMar2009 AS
SELECT DISTINCT c.CustomerID, c.Name, c.Address, c.Phone
FROM Customer c
JOIN Orders o ON o.CustomerID = c.CustomerID
WHERE o.OrderDate BETWEEN ''2009-01-01'' AND ''2009-03-01'';

GRANT SELECT ON CustomerOrders_JanMar2009 TO report_role;
REVOKE ALL ON Customer, Orders FROM report_role;

Report: SELECT * FROM CustomerOrders_JanMar2009 ORDER BY Name;
(If the dates are read as dd/mm/yyyy the range is 1 January to 1 March 2009, as above; if mm/dd, 1 January to 3 January - state the assumption. A general view without the date filter that includes OrderDate, queried with WHERE OrderDate BETWEEN ..., is equally acceptable.)', null, '[{"point": "Approach: create a VIEW (and grant users SELECT on the view only, not on the base tables); report users/ applications query the view; optionally a stored procedure (4)", "marks": 4}, {"point": "Correct CREATE VIEW joining Customer and Order (Invoice) with the date condition BETWEEN ''2009-01-01'' AND ''2009-03-01'' (or the dates as dd/mm), DISTINCT customers (6)", "marks": 6}, {"point": "GRANT SELECT ON view TO report user/ role; REVOKE on base tables; SELECT * FROM view for the report (3)", "marks": 3}, {"point": "Assumed table/ column names stated; correct SQL syntax (2)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, ICT", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2010-case2', 1, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II: Khephen Company orders and invoices
Khephen Company deals in hardware trading. The company supplies different hardware items depending on orders received from customers.
Invoices are sent to customers for clearing payment after supplying the items in the order to the customers.
The company currently manages the information in a spreadsheet. A sample of the spreadsheet is shown below.
Invoice no | Date | Customer name | Customer address | Item ID | Item description | Item quantity | Item price | Total item price | Total order price
125 | 2/3/2010 | Tashi | Changangkha | T400 | Laptop | 1 | Nu. 40,000 | Nu. 40,000 | Nu. 44,100
 | | | | A89 | Adaptor | 4 | Nu. 400 | Nu. 1,600 | Nu. 44,100
 | | | | U21 | USB Drive | 5 | Nu. 500 | Nu. 2,500 | Nu. 44,100
126 | 5/4/2010 | Pema | Motithang | PC755 | Dell Desktop | 1 | Nu. 25,000 | Nu. 25,000 | Nu. 75,000
 | | | | M25 | Mobile Phone | 5 | Nu. 10,000 | Nu. 50,000 | Nu. 75,000
The company has realised that the current approach of information management will not be sustainable and efficient as the spreadsheet becomes larger. The company has decided to use a software solution that supports Relational Database Management capability.
The company also felt the need to provide an online order collection site which would be accessible to any customer who has an Internet connection. The feature would directly interact with the company''s newly planned relational database and update related database tables for further processing of the order.
Based on the case given above, provide clear and concise solutions to the following questions.

2. Upon receiving the orders online, the feature should generate a customer order report. The report shows date of order, customer name, customer address and item codes ordered. Explain how this online order collection feature can be developed. List down the software tools/ packages you would use in developing the feature. Draw a flow chart for generating an instance of the customer order report. Write an SQL statement that will generate the customer order report. (20 marks)', 'Development: build a three-tier web application. 1. Presentation tier - web pages for customers: item catalogue, shopping cart/ order form (customer details, items, quantities), confirmation page; client-side checks in JavaScript. 2. Application tier - server-side code that validates the input, checks stock and prices, and inside one transaction inserts the customer (if new), the order header and its order lines into the RDBMS, then produces the customer order report (on screen and by e-mail) and notifies staff. 3. Data tier - the relational database (Customer, Orders, OrderLine, Item). Also: user registration/ login, HTTPS (SSL certificate) for security, protection against SQL injection (prepared statements), testing, and hosting on a web server connected to the database.
Tools/ packages: HTML5, CSS and JavaScript (e.g. jQuery); a server-side language/ framework such as PHP, Java (JSP/ servlets), ASP.NET or Python (Django); a web server (Apache, IIS or Tomcat); an RDBMS (MySQL, PostgreSQL, Oracle or SQL Server); an IDE (Eclipse, Visual Studio, NetBeans); a reporting tool if needed (e.g. JasperReports, Crystal Reports); version control (Git).
Flow chart (drawn): Start -> customer fills in and submits the order form -> input valid? (No -> show error and return to form) -> Yes -> customer exists? (No -> insert customer) -> insert order header (date, customer) -> insert each order line (item code, quantity) -> commit -> run the report query for this order number -> format report (date, name, address, item codes) -> display to customer/ e-mail -> End.
SQL for the report (for order number :ord):
SELECT o.OrderDate, c.Name AS CustomerName, c.Address AS CustomerAddress, ol.ItemID AS ItemCode
FROM Orders o
JOIN Customer c ON c.CustomerID = o.CustomerID
JOIN OrderLine ol ON ol.OrderNo = o.OrderNo
WHERE o.OrderNo = :ord
ORDER BY ol.ItemID;', null, '[{"point": "Development explained: web application (three-tier: browser front end, server-side application, RDBMS); requirements, design of pages (catalogue, cart, order form, confirmation), validation, insert order and order lines in a transaction, login/ security (HTTPS), testing and hosting (6)", "marks": 6}, {"point": "Tools/ packages listed: e.g. HTML/ CSS/ JavaScript, PHP/ Java (JSP/ servlets)/ ASP.NET/ Python framework, web server (Apache/ IIS/ Tomcat), RDBMS (MySQL/ PostgreSQL/ Oracle/ SQL Server), IDE, version control (4)", "marks": 4}, {"point": "Flow chart: start -> customer submits order -> validate data -> save customer (if new), order and order lines -> retrieve order with join -> format report -> display/ e-mail -> end, with decision for invalid input (5)", "marks": 5}, {"point": "SQL: SELECT o.OrderDate, c.Name, c.Address, ol.ItemID FROM Orders o JOIN Customer c ... JOIN OrderLine ol ... WHERE o.OrderNo = given order (5)", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, ICT", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2010-case2', 2, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II: Khephen Company orders and invoices
Khephen Company deals in hardware trading. The company supplies different hardware items depending on orders received from customers.
Invoices are sent to customers for clearing payment after supplying the items in the order to the customers.
The company currently manages the information in a spreadsheet. A sample of the spreadsheet is shown below.
Invoice no | Date | Customer name | Customer address | Item ID | Item description | Item quantity | Item price | Total item price | Total order price
125 | 2/3/2010 | Tashi | Changangkha | T400 | Laptop | 1 | Nu. 40,000 | Nu. 40,000 | Nu. 44,100
 | | | | A89 | Adaptor | 4 | Nu. 400 | Nu. 1,600 | Nu. 44,100
 | | | | U21 | USB Drive | 5 | Nu. 500 | Nu. 2,500 | Nu. 44,100
126 | 5/4/2010 | Pema | Motithang | PC755 | Dell Desktop | 1 | Nu. 25,000 | Nu. 25,000 | Nu. 75,000
 | | | | M25 | Mobile Phone | 5 | Nu. 10,000 | Nu. 50,000 | Nu. 75,000
The company has realised that the current approach of information management will not be sustainable and efficient as the spreadsheet becomes larger. The company has decided to use a software solution that supports Relational Database Management capability.
The company also felt the need to provide an online order collection site which would be accessible to any customer who has an Internet connection. The feature would directly interact with the company''s newly planned relational database and update related database tables for further processing of the order.
Based on the case given above, provide clear and concise solutions to the following questions.

3. What is the difference between a distributed database system and a centralised client-server database system? Explain situations where each would be applicable. Name one company/ organisation in Bhutan which should adopt a distributed database approach, stating clear reasons. (15 marks)', 'Centralised client-server database: all the data are held in one database on one server (one site). Clients (PCs, applications, web servers) send queries over the network and the server processes them and returns results. It is simple to design, administer, back up and secure, and data are always consistent; but the server is a single point of failure and a bottleneck, and remote users depend completely on the network link.
Distributed database: the data are spread across several databases at different sites connected by a network, managed by a distributed DBMS so that users see one logical database (location and fragmentation transparency). Tables can be fragmented (e.g. each region''s customers kept at that region) and/ or replicated at several sites. Each site can work on its local data even if the links are down (local autonomy), and the load is shared; but it is more complex (distributed queries, two-phase commit, keeping replicas consistent, security at many sites) and costs more.
When to use: centralised - a single office or campus, small to medium data volumes, reliable network, need for simple management and strict consistency (e.g. a company like Khephen with one shop). Distributed - an organisation with many geographically spread offices that mostly use their own local data, needs high availability even when WAN links fail, faster local response and growth by adding sites (e.g. banks, airlines, utilities, retail chains).
Example in Bhutan: a bank with branches in all dzongkhags (e.g. Bank of Bhutan or Bhutan National Bank) - each branch serves mostly its local customers, so keeping branch data locally gives fast service and lets the branch keep working when the link to Thimphu is slow or down in remote areas; replication to head office gives consolidated reporting and backup. (Other acceptable examples with reasons: Bhutan Power Corporation billing by dzongkhag, Bhutan Telecom, the health information system across hospitals and BHUs.)', null, '[{"point": "Difference: centralised - one database on one server/ site, clients connect over the network; distributed - data stored (fragmented/ replicated) across several sites linked by a network, appearing as one database to users (transparency), with local autonomy (5)", "marks": 5}, {"point": "Situations: centralised for a single site or small/ medium organisation, strong consistency, simpler administration, lower cost; distributed for organisations spread over many locations needing local access, availability if links fail, performance, scalability (5)", "marks": 5}, {"point": "Bhutanese organisation named with clear reasons, e.g. a bank with branches in all dzongkhags, Bhutan Power Corporation, Bhutan Telecom, Druk Air, health ministry/ hospitals - local data and operations, poor/ costly links, availability, local autonomy (5)", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, ICT", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2010-case2', 3, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'According to IANA, the well-known (system) port numbers range from', null, 'IANA divides port numbers into well-known/ system ports 0-1023 (e.g. HTTP 80, DNS 53), registered ports 1024-49151 and dynamic/ private ports 49152-65535.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '0 to 65535', false, 1), ('B', '49152 to 65535', false, 2), ('C', '1024 to 49151', false, 3), ('D', '0 to 1023', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In the .NET framework, which component manages the execution of programs, compiling the Common Intermediate Language (CIL) code to native code at run time and providing garbage collection?', null, 'The CLR is the .NET execution engine: its just-in-time compiler turns CIL into native code, and it provides memory management (garbage collection), type safety and exception handling. The GAC only stores shared assemblies.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The Global Assembly Cache (GAC)', false, 1), ('B', 'The Java Virtual Machine (JVM)', false, 2), ('C', 'The Common Language Runtime (CLR)', true, 3), ('D', 'The Windows Registry', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a binary search tree, a node with two children is deleted and replaced by a node from its LEFT subtree so that the tree remains a binary search tree. Which node is used?', null, 'Only the largest key in the left subtree is greater than every other key on the left and smaller than every key on the right, so it keeps the BST order (the alternative is the smallest key of the right subtree, the in-order successor).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Any leaf of the left subtree', false, 1), ('B', 'The left child of the deleted node, always', false, 2), ('C', 'The smallest key in the left subtree', false, 3), ('D', 'The largest key in the left subtree (the in-order predecessor)', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
commit;

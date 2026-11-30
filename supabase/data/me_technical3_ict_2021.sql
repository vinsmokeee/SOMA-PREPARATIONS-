-- ME Paper III (Technical, ICT): BCSE 2021, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'ict', 'ICT' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'ict') is null then raise exception 'unknown specialisation ict'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which testing is concerned with behaviour of whole product as per specified requirements?', null, 'System testing tests the complete, integrated product against its specified requirements.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, ICT", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Acceptance testing', false, 1), ('B', 'System testing', true, 2), ('C', 'Integration testing', false, 3), ('D', 'Component testing', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the size of MSS if the MTU is 1500 bytes, and the IP and TCP headers are 20 bytes each?', null, 'MSS = MTU - IP header - TCP header = 1500 - 20 - 20 = 1460 bytes.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, ICT", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1480 bytes', false, 1), ('B', '1540 bytes', false, 2), ('C', '1460 bytes', true, 3), ('D', '1520 bytes', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which one of the following is the most important language for Data Science?', null, 'R and Python are the main languages of data science (libraries for statistics, data handling and machine learning).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, ICT", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Java', false, 1), ('B', 'Ruby', false, 2), ('C', 'None of the above', false, 3), ('D', 'R or Python', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'How many /48 networks can you build from a /32 IPv6 allocation?', null, '48 - 32 = 16 extra prefix bits, so 2¹⁶ = 65,536 /48 networks.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, ICT", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2¹⁶', true, 1), ('B', '2⁸', false, 2), ('C', '2⁴⁸', false, 3), ('D', '2³²', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The huge numbers of devices connected to the IoT has to communicate automatically, not via humans is called as', null, 'Automatic device-to-device communication without humans is Machine to Machine (M2M).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, ICT", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'InterCloud', false, 1), ('B', 'Skynet', false, 2), ('C', 'Machine to Machine (M2M)', true, 3), ('D', 'Bot to Bot (B2B)', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Assume that the source “S” and the destination “D” are connected through four intermediate routers labeled R as shown in the diagram. Determine how many times each packet must visit the network layer and the data link layer during a transmission from S to D.
S — R — R — R — R — D', null, 'Network layer: S, 4 routers, D = 6. Data link layer: S once, each router twice (in and out), D once = 1 + 8 + 1 = 10.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, ICT", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Network layer – 4 times and Data link layer – 4 times', false, 1), ('B', 'Network layer – 6 times and Data link layer – 6 times', false, 2), ('C', 'Network layer – 6 times and Data link layer – 10 times', true, 3), ('D', 'Network layer – 4 times and Data link layer – 6 times', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the MAC address used to send Layer 2 broadcast traffic in the IPv4 broadcast domain?', null, 'The Ethernet broadcast MAC address is FF:FF:FF:FF:FF:FF.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, ICT", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '11:FF:FF:FF:FF:11', false, 1), ('B', 'FF:FF:FF:FF:FF:11', false, 2), ('C', 'AA:AA:AA:AA:AA', false, 3), ('D', 'FF:FF:FF:FF:FF:FF', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Each block of a Blockchain consist of __________________.', null, 'Each block holds a hash of the previous block, a timestamp and transaction data.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, ICT", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'list of transactions', false, 1), ('B', 'All of the above', true, 2), ('C', 'a hash pointer to the previous block', false, 3), ('D', 'timestamp', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '___________________ is an “umbrella” activity that is applied throughout the software engineering process.', null, 'Software quality assurance is an umbrella activity applied throughout the software process (Pressman).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, ICT", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Debugging', false, 1), ('B', 'Software quality assurance', true, 2), ('C', 'Designing', false, 3), ('D', 'Testing', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is IPv6 loopback address?', null, 'The IPv6 loopback address is ::1/128 (:: /128 is the unspecified address).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, ICT", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '::1/128', true, 1), ('B', '::/128', false, 2), ('C', 'FE80::/48', false, 3), ('D', 'FF00::/64', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which one of the following is Database Language?', null, 'Query language, DDL and DML are all database languages.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, ICT", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'All of the above', true, 1), ('B', 'Query Language', false, 2), ('C', 'Data Manipulation Language', false, 3), ('D', 'Data Definition Language', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following keys are known only to the owner in the Public-key Infrastructure?', null, 'In PKI the private key is kept secret by its owner; the public key is shared.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, ICT", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Unique key', false, 1), ('B', 'Public key', false, 2), ('C', 'Protected key', false, 3), ('D', 'Private key', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is the broadcast address of 10.1.1.0/26?', null, '/26 = blocks of 64: 10.1.1.0-10.1.1.63, so the broadcast address is 10.1.1.63.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, ICT", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '10.1.1.255', false, 1), ('B', '255.255.255.255', false, 2), ('C', '10.1.1.63', true, 3), ('D', '10.1.1.64', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Conversion method in which users being used to an old system continue to use the old system along with the new system is', null, 'Parallel run: old and new systems run together until the new one is trusted.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, ICT", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Parallel run', true, 1), ('B', 'Multi processing', false, 2), ('C', 'Multitasking', false, 3), ('D', 'None of the above', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which one of the following is NOT one of the Data Link layer features?', null, 'OSPF is a Layer 3 routing protocol; VLAN, STP and LACP are Layer 2 features.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, ICT", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'STP', false, 1), ('B', 'LACP', false, 2), ('C', 'OSPF', true, 3), ('D', 'VLAN', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'FF02::1 is __________________.', null, 'FF02::1 is the link-local scope all-nodes multicast address (FF00::/8 = multicast).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, ICT", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Multicast IPv6 Address', true, 1), ('B', 'Loopback IPv6 Address', false, 2), ('C', 'Global IPv6 Address', false, 3), ('D', 'Link-local IPv6 Address', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following statements is TRUE about blockchain?', null, 'All three are standard descriptions of a blockchain.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, ICT", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A blockchain database is managed autonomously using a peer-to-peer network and a distributed timestamping server.', false, 1), ('B', 'A blockchain has been described as a value-exchange protocol.', false, 2), ('C', 'A blockchain is a decentralized, distributed, and oftentimes public, digital ledger consisting of records called blocks.', false, 3), ('D', 'All of the above.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What types of errors are not done by Black-Box Testing and can be uncovered by White-Box testing?', null, 'Logic errors in the internal code paths are found by white-box testing; black-box testing sees only behaviour.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, ICT", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Behavioral errors', false, 1), ('B', 'Logic errors', true, 2), ('C', 'Performance errors', false, 3), ('D', 'None of the above.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'After obtaining the IPv4 address from the DHCP server, which protocol is used by the DHCP client to prevent the IP conflict?', null, 'The DHCP client uses ARP (ARP probe/ gratuitous ARP) to check that the offered address is not already in use.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, ICT", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Address resolution protocol', true, 1), ('B', 'Neighbor discovery protocol', false, 2), ('C', 'Border gateway protocol', false, 3), ('D', 'Internet relay chat', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following byte is the start frame delimiter (SFD) in the ethernet frame?', null, 'The SFD byte is 10101011 (after seven preamble bytes of 10101010).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, ICT", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '11111111', false, 1), ('B', '10101010', false, 2), ('C', '10101011', true, 3), ('D', '00000000', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which multiple access technique is used by IEEE 802.11 standard for wireless LAN?', null, 'IEEE 802.11 Wi-Fi uses CSMA/CA (collision avoidance).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, ICT", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'CSMA/CD', false, 1), ('B', 'TDMA', false, 2), ('C', 'CDMA', false, 3), ('D', 'CSMA/CA', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Bluetooth transceiver devices operate in _______________ band.', null, 'Bluetooth works in the 2.4 GHz ISM band.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, ICT", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2.4 GHz ISM', true, 1), ('B', '2.7 GHz ISM', false, 2), ('C', '2.6 GHz ISM', false, 3), ('D', '2.5 GHz ISM', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The TTL field has value 10. How many routers (maximum) can process this datagram?', null, 'Each router decrements TTL by 1, so a datagram with TTL 10 can be processed by at most 10 routers.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, ICT", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '10', true, 1), ('B', '11', false, 2), ('C', '5', false, 3), ('D', '210', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A websites URL contains index.php?page=home.php. The page=parameter allows remote URLs to be passed and it loads them. What is this an example of?', null, 'Loading a remote URL passed in a parameter is Remote File Inclusion (RFI).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, ICT", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Remote File Injection', false, 1), ('B', 'Remote File Inclusion', true, 2), ('C', 'Remote File Impersonation', false, 3), ('D', 'Remote File Implementation', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What makes cryptocurrency secure?', null, 'Cryptocurrency security rests on cryptography (hashing, digital signatures) and consensus.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, ICT", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Government Banks', false, 1), ('B', 'Cryptographic Math', true, 2), ('C', 'Insurance Companies', false, 3), ('D', 'Servers', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is a node in Cryptocurrency?', null, 'A node is a computer connected to the blockchain network that keeps a copy of the ledger and relays/ validates transactions.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, ICT", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'An exchange', false, 1), ('B', 'A type of cryptocurrency', false, 2), ('C', 'A computer connected to a blockchain network', true, 3), ('D', 'A blockchain server', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The keys used in cryptography is/are', null, 'Secret (symmetric), private and public (asymmetric) keys are all cryptographic keys.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, ICT", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Private key', false, 1), ('B', 'All of the above', true, 2), ('C', 'Public key', false, 3), ('D', 'Secret key', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 1. Recently, RMA had partnered with Ripple Tech to pilot digital currency. What do you understand by Private blockchain/ledger and Public ledger/blockchain? What type of ledger/blockchain technology will be used for this collaboration with Ripple by RMA? Why? (2 + 1 + 2 = 5 marks)', 'A public blockchain (public ledger) is open and permissionless: anyone can join the network, read the ledger, send transactions and take part in validation (consensus); it is fully decentralised and transparent, e.g. Bitcoin and Ethereum, but is usually slower and needs costly consensus. A private blockchain (private or permissioned ledger) is controlled by one organisation or a consortium: only authorised participants can join, read or validate, so it is faster, more scalable and keeps data private, but is more centralised. For the digital ngultrum (CBDC) pilot announced in 2021, the RMA uses Ripple''s CBDC solution, a private ledger built on XRP Ledger technology. Reason: a central bank''s currency must be issued and controlled by the central bank alone; it needs to choose and control the validating nodes, keep citizens'' transaction data private, meet regulations such as anti-money-laundering and know-your-customer rules, process many transactions quickly at low cost and energy, and protect monetary sovereignty - none of which an open public blockchain guarantees.', null, '[{"point": "Public blockchain: open, permissionless - anyone can join, read, transact and validate (e.g. Bitcoin, Ethereum); decentralised, transparent, slower. Private blockchain: permissioned - controlled by one organisation/ consortium, only authorised nodes read/ validate; faster, private (2)", "marks": 2}, {"point": "RMA-Ripple pilot: a private (permissioned) ledger - Ripple''s CBDC solution based on XRP Ledger technology (1)", "marks": 1}, {"point": "Why: a central bank must control issuance and the validators, protect privacy of transactions, meet regulation/ AML-KYC, need high speed/ scalability and low energy, and keep monetary sovereignty (2)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, ICT", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2021-part2', 1, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'S1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'S1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 2. What do you mean by DHCP? Explain how DHCP works by describing/illustrating the DHCP operation. (5 marks)', 'DHCP (Dynamic Host Configuration Protocol) is a client-server protocol (UDP ports 67 server and 68 client) that automatically gives a host its IP configuration - IP address, subnet mask, default gateway, DNS servers and lease time - from a pool (scope), so addresses need not be set by hand and are not duplicated. Operation (DORA): 1. Discover - the client, which has no address yet, broadcasts a DHCPDISCOVER message (source 0.0.0.0, destination 255.255.255.255) to find a server. 2. Offer - a DHCP server replies with DHCPOFFER containing an available IP address and options. 3. Request - the client broadcasts DHCPREQUEST asking for the offered address (telling other servers their offers were declined). 4. Acknowledge - the server sends DHCPACK confirming the address and lease; the client checks the address with ARP and starts using it. The client renews the lease at 50% of the lease time (T1) with the same server and at 87.5% (T2) with any server; it can release the address with DHCPRELEASE. When the server is on another subnet, a DHCP relay agent (ip helper-address on the router) forwards the broadcasts.', null, '[{"point": "DHCP: Dynamic Host Configuration Protocol - automatically assigns IP address, subnet mask, default gateway, DNS server and lease time to hosts (UDP 67/68), client-server (1)", "marks": 1}, {"point": "DORA, with direction and broadcast/ unicast: Discover (client broadcast), Offer (server offers address), Request (client requests the offered address), Acknowledge (server confirms, lease starts) (3)", "marks": 3}, {"point": "Lease renewal (T1 50%, T2 87.5%), release; DHCP relay agent for other subnets; client checks the address with ARP (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, ICT", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2021-part2', 2, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'S2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'S2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 3. Write a simple program to find LCM (Lowest Common Multiple) for the two numbers.
Hint: LCM flowchart given for reference. (5 marks)', 'Following the flowchart (C):
#include <stdio.h>
int main(void)
{
    int num1, num2, max;
    printf("Enter two positive integers: ");
    scanf("%d %d", &num1, &num2);
    max = (num1 > num2) ? num1 : num2;       /* start from the larger number */
    while (1)
    {
        if (max % num1 == 0 && max % num2 == 0)
        {
            printf("LCM of %d and %d is %d\n", num1, num2, max);   /* LCM = max */
            break;
        }
        max++;                                 /* try the next number */
    }
    return 0;
}
Example: 4 and 6 -> max starts at 6; 6 % 4 != 0, 7, 8 (8 % 6 != 0), ... 12 % 4 == 0 and 12 % 6 == 0, so LCM = 12.
(Python: a, b = int(input()), int(input()); m = max(a, b)
while m % a or m % b: m += 1
print(m). A faster method is LCM = a * b / GCD(a, b).)', null, '[{"point": "Read the two numbers (input) (1)", "marks": 1}, {"point": "Set max to the larger number (if/ conditional) (1)", "marks": 1}, {"point": "Loop: test max % num1 == 0 && max % num2 == 0 (1.5)", "marks": 1.5}, {"point": "Increment max when not divisible; on success LCM = max, print it and stop (1); correct syntax, any language (0.5)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, ICT", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2021-part2', 3, null, null, (select id from public.specialisations where code = 'ict'), '/papers/me/tech3-ict-2021-lcm-flowchart.png')
  returning id
)
insert into me_q select 'S3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'S3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 4. A central office is maintaining the record of their employees as follows:
Table: Employee
ID | FirstName | MiddleName | LastName | DeptID | Position | Salary
1 | Sonam | | Dorji | 1 | Chief | 30000
2 | Pema | Dorji | Tshering | 2 | DCFO | 25000
3 | Sangay | Lhamo | Dorji | 3 | Adm | 20000
4 | Tshering | | Dema | 1 | ITO | 20000

Table: Department
ID | DeptName
1 | IT
2 | Accounts
3 | ADM

Based on the above record, answer the following questions:
a) Write SQL query to fetch employees who belongs to IT department as below. (2 marks)
FirstName | LastName | Depratment | Position | Salary
Sonam | Dorji | IT | Chief | 30000
Tshering | Dema | IT | ITO | 20000
b) Write SQL query to insert all the records from the above two tables into table TempEmployee where the last name starts with ''d'' as in the following table. (3 marks)
Table: TempEmployee
ID | FirstName | MiddleName | LastName | Depratment | Position | Salary
1 | Sonam | | Dorji | IT | Chief | 30000
3 | Sangay | Lhamo | Dorji | ADM | Adm | 20000
4 | Tshering | | Dema | IT | ITO | 20000
(5 marks)', 'a) SELECT e.FirstName, e.LastName, d.DeptName AS Department, e.Position, e.Salary
FROM Employee e
JOIN Department d ON e.DeptID = d.ID
WHERE d.DeptName = ''IT'';
b) INSERT INTO TempEmployee (ID, FirstName, MiddleName, LastName, Department, Position, Salary)
SELECT e.ID, e.FirstName, e.MiddleName, e.LastName, d.DeptName, e.Position, e.Salary
FROM Employee e
JOIN Department d ON e.DeptID = d.ID
WHERE LOWER(e.LastName) LIKE ''d%'';
(LOWER makes the test case-insensitive; in MySQL LIKE ''d%'' is already case-insensitive. If TempEmployee does not exist yet: CREATE TABLE TempEmployee AS SELECT ... with the same SELECT, or SELECT ... INTO TempEmployee in SQL Server.) Rows inserted: 1 Sonam Dorji IT, 3 Sangay Lhamo Dorji ADM, 4 Tshering Dema IT.', null, '[{"point": "a) SELECT FirstName, LastName, DeptName AS Department, Position, Salary with a JOIN of Employee and Department on DeptID = Department.ID, WHERE DeptName = ''IT'' (2)", "marks": 2}, {"point": "b) INSERT INTO TempEmployee (columns) SELECT ... FROM Employee JOIN Department ... WHERE LastName LIKE ''D%'' (or LOWER(LastName) LIKE ''d%''); column list matches; CREATE TABLE ... AS SELECT/ SELECT ... INTO also accepted (3)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, ICT", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2021-part2', 4, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'S4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'S4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
The Royal Government of Bhutan provides free health services to the people in the country. However, it has been challenging to keep track of the patient history and their treatments. With the objective to enhance health services, the government hired you to develop e-PIS (electronic Patient Information System).
e-PIS is to manage the patient information, their medical and treatment histories. With this system, doctors from different hospitals should be able to access the details of the patients, their treatments, and the diagnostic results. The doctor shall update their findings and new advice/treatments into the e-PIS for record keeping and for further necessary actions that may require. Diagnostic Department will carry out the test/investigation based on Doctor''s advice and accordingly update the findings. Pharmacy Department will have access to the information to prepare for the medication and dispatch medicines accordingly.
Based on the above scenario, answer the following questions:

1. Identify the 4 key actors and their roles. (4 marks)', '1. Patient: the person receiving care; registers (identified by CID), visits hospitals and receives tests and medicines; the e-PIS holds his or her record. 2. Doctor: views the patient''s details, history, treatments and diagnostic results from any hospital; records findings, diagnosis and advice; orders tests and prescribes medicines. 3. Diagnostic department (laboratory/ radiology technician): receives the doctor''s test orders, carries out the tests and investigations and updates the results in e-PIS. 4. Pharmacy department (pharmacist): views the prescriptions, prepares and dispatches the medicines and records dispensing. (A registration clerk or system administrator who registers patients and manages user accounts may also be named.)', null, '[{"point": "Patient - registers/ visits, receives treatment; record keyed by CID (1)", "marks": 1}, {"point": "Doctor - views history and results, records findings, advice, orders tests and prescriptions (1)", "marks": 1}, {"point": "Diagnostic department (laboratory/ radiology technician) - carries out tests as advised and updates results (1)", "marks": 1}, {"point": "Pharmacy (pharmacist) - views prescriptions, prepares and dispenses medicines, updates dispensing (1); registration clerk/ system administrator accepted as an actor", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, ICT", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2021-case1', 1, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
The Royal Government of Bhutan provides free health services to the people in the country. However, it has been challenging to keep track of the patient history and their treatments. With the objective to enhance health services, the government hired you to develop e-PIS (electronic Patient Information System).
e-PIS is to manage the patient information, their medical and treatment histories. With this system, doctors from different hospitals should be able to access the details of the patients, their treatments, and the diagnostic results. The doctor shall update their findings and new advice/treatments into the e-PIS for record keeping and for further necessary actions that may require. Diagnostic Department will carry out the test/investigation based on Doctor''s advice and accordingly update the findings. Pharmacy Department will have access to the information to prepare for the medication and dispatch medicines accordingly.
Based on the above scenario, answer the following questions:

2. Based on the actors identified, draw a process flow diagram to capture the entire processes. Use the sample process flow diagram provided below. (10 marks)', 'Swim-lane diagram (drawn, following the sample): lanes Patient/ Registration, Doctor, Diagnostic Department and Pharmacy. Patient lane: Start -> patient arrives and is registered or the record is retrieved by CID. Doctor lane: doctor views history in e-PIS -> examines the patient and records findings -> decision ''Investigation needed?'' Yes -> test order goes to the Diagnostic lane: carry out test -> update results in e-PIS -> back to the Doctor lane: doctor reviews results and updates diagnosis and advice. No (or after review) -> decision ''Medication needed?'' Yes -> prescription goes to the Pharmacy lane: view prescription -> prepare and dispense medicine -> update dispensing record; No -> advice/ follow-up given. All updates are saved in the e-PIS record -> End. Decisions are drawn as diamonds with Yes/No arrows, actions as rounded boxes, start and end as circles.', null, '[{"point": "Swim lanes for each actor (Patient/ registration, Doctor, Diagnostic, Pharmacy) as in the sample", "marks": 2}, {"point": "Correct sequence: start - registration/ record retrieval - consultation - decision ''test needed?'' - diagnostic test and result update - doctor reviews results - decision ''medication needed?'' - prescription - pharmacy dispenses - record updated - end", "marks": 5}, {"point": "Decision symbols with Yes/ No branches, arrows and labels; start and end symbols", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, ICT", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2021-case1', 2, null, null, (select id from public.specialisations where code = 'ict'), '/papers/me/tech3-ict-2021-process-flow.png')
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
  values ('ME', 'passage', 'CASE I
The Royal Government of Bhutan provides free health services to the people in the country. However, it has been challenging to keep track of the patient history and their treatments. With the objective to enhance health services, the government hired you to develop e-PIS (electronic Patient Information System).
e-PIS is to manage the patient information, their medical and treatment histories. With this system, doctors from different hospitals should be able to access the details of the patients, their treatments, and the diagnostic results. The doctor shall update their findings and new advice/treatments into the e-PIS for record keeping and for further necessary actions that may require. Diagnostic Department will carry out the test/investigation based on Doctor''s advice and accordingly update the findings. Pharmacy Department will have access to the information to prepare for the medication and dispatch medicines accordingly.
Based on the above scenario, answer the following questions:

3. From many Software Development Life Cycle (SDLC) models, write 4 important SDLC models and explain briefly and provide one use case each for the models. Which one do you prefer and why? (12 + 3 marks) (15 marks)', 'Waterfall: phases (requirements, design, implementation, testing, deployment, maintenance) done one after another, each finished before the next; simple and well documented but inflexible. Use: a small system with fixed, well-understood requirements, e.g. a payroll or leave system. V-model: an extension of waterfall in which each development phase has a matching test phase (requirements - acceptance test, design - system/ integration test, coding - unit test). Use: safety-critical software such as medical device or banking core software. Iterative/ Incremental model: the system is built and delivered in increments, each adding functions. Use: a large e-government portal delivered module by module. Spiral model: repeated cycles of planning, risk analysis, engineering and evaluation. Use: large, complex, high-risk projects such as national ID or defence systems. Agile (Scrum): work in short sprints (2-4 weeks), each delivering working software; close user involvement and welcomes changing requirements. Use: mobile apps and web systems such as an online booking app. (Prototype and RAD models also accepted.) Preference for e-PIS: Agile (or iterative/ incremental), because the requirements of doctors, diagnostic staff and pharmacists are many and will change; working modules (patient registration, consultation records, test results, pharmacy) can be delivered and used early, users test each sprint and give feedback, and risks are found early.', null, '[{"point": "Any four models, each explained with one suitable use case (3 marks each): Waterfall - sequential phases, fixed clear requirements (e.g. payroll, small fixed-scope system); V-model - testing planned for each phase (e.g. medical/ safety-critical software); Iterative/ Incremental - built in increments (e.g. large e-government portal in modules); Spiral - risk-driven iterations (e.g. large high-risk systems); Agile/ Scrum - short sprints, changing requirements, user feedback (e.g. mobile apps, e-PIS); Prototype - model built to clarify requirements (e.g. new user interfaces); RAD", "marks": 12}, {"point": "Preferred model for e-PIS with a reason, e.g. Agile/ incremental - requirements from doctors, labs and pharmacies change, early working modules, user involvement (3)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, ICT", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2021-case1', 3, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
The Royal Government of Bhutan provides free health services to the people in the country. However, it has been challenging to keep track of the patient history and their treatments. With the objective to enhance health services, the government hired you to develop e-PIS (electronic Patient Information System).
e-PIS is to manage the patient information, their medical and treatment histories. With this system, doctors from different hospitals should be able to access the details of the patients, their treatments, and the diagnostic results. The doctor shall update their findings and new advice/treatments into the e-PIS for record keeping and for further necessary actions that may require. Diagnostic Department will carry out the test/investigation based on Doctor''s advice and accordingly update the findings. Pharmacy Department will have access to the information to prepare for the medication and dispatch medicines accordingly.
Based on the above scenario, answer the following questions:

4. Write two differences between UML and ER-Diagram. (2 marks)', '1. Scope: UML (Unified Modeling Language) models the whole software system - its structure and behaviour - with many diagram types (class, use case, sequence, activity, state), whereas an ER diagram models only the data: entities, attributes and relationships for designing a database. 2. Behaviour: UML is object-oriented - a class has attributes and methods (operations) and UML shows interactions over time - whereas an ERD shows no operations or behaviour, only data structure, keys and cardinality. (Also: UML is an OMG standard used by software designers and programmers; ERDs, in Chen or crow''s-foot notation, are used mainly by database designers.)', null, '[{"point": "Any two: UML models the whole software system (structure and behaviour - class, use case, sequence, activity diagrams) vs ERD models only the data/ database structure (entities, attributes, relationships); UML is object-oriented with classes having methods vs ERD has no operations/ behaviour; UML is used across design/ programming vs ERD for database design; UML is a standard (OMG) family of 14 diagram types vs ERD one diagram type (Chen/ crow''s foot notation)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, ICT", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2021-case1', 4, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
The Royal Government of Bhutan provides free health services to the people in the country. However, it has been challenging to keep track of the patient history and their treatments. With the objective to enhance health services, the government hired you to develop e-PIS (electronic Patient Information System).
e-PIS is to manage the patient information, their medical and treatment histories. With this system, doctors from different hospitals should be able to access the details of the patients, their treatments, and the diagnostic results. The doctor shall update their findings and new advice/treatments into the e-PIS for record keeping and for further necessary actions that may require. Diagnostic Department will carry out the test/investigation based on Doctor''s advice and accordingly update the findings. Pharmacy Department will have access to the information to prepare for the medication and dispatch medicines accordingly.
Based on the above scenario, answer the following questions:

5. Using the actors identified, draw ER-Diagram and their relationship. (10 marks)', 'Entities (PK, FK): Patient (PatientID PK, CID, Name, DateOfBirth, Gender, Phone, Address); Hospital (HospitalID PK, Name, Dzongkhag); Doctor (DoctorID PK, Name, Specialisation, HospitalID FK); Visit/ Consultation (VisitID PK, PatientID FK, DoctorID FK, VisitDate, Findings, Diagnosis, Advice); Technician (TechnicianID PK, Name, Department); DiagnosticTest (TestID PK, VisitID FK, TechnicianID FK, TestType, Result, TestDate, Status); Pharmacist (PharmacistID PK, Name, HospitalID FK); Prescription (PrescriptionID PK, VisitID FK, PharmacistID FK, Medicine, Dosage, Duration, DispensedOn, Status). Relationships (drawn with crow''s-foot or Chen notation): Patient 1 - M Visit; Doctor 1 - M Visit (so Patient and Doctor are M:N through Visit); Hospital 1 - M Doctor; Visit 1 - M DiagnosticTest; Technician 1 - M DiagnosticTest; Visit 1 - M Prescription; Pharmacist 1 - M Prescription.', null, '[{"point": "Entities with attributes and keys, e.g. Patient (PatientID PK, CID, Name, DOB, Gender, Contact), Doctor (DoctorID, Name, Specialisation, HospitalID FK), Hospital, Visit/ Consultation (VisitID, PatientID FK, DoctorID FK, Date, Findings, Advice), DiagnosticTest (TestID, VisitID FK, TechnicianID FK, TestType, Result, Date), Prescription (PrescriptionID, VisitID FK, Medicine, Dose, Duration, PharmacistID FK, Status), Technician, Pharmacist", "marks": 5}, {"point": "Relationships with cardinality drawn correctly: Patient 1:M Visit, Doctor 1:M Visit, Hospital 1:M Doctor, Visit 1:M DiagnosticTest, Visit 1:M Prescription, Technician 1:M DiagnosticTest, Pharmacist 1:M Prescription", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, ICT", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2021-case1', 5, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C1Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C1Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
The Royal Government of Bhutan provides free health services to the people in the country. However, it has been challenging to keep track of the patient history and their treatments. With the objective to enhance health services, the government hired you to develop e-PIS (electronic Patient Information System).
e-PIS is to manage the patient information, their medical and treatment histories. With this system, doctors from different hospitals should be able to access the details of the patients, their treatments, and the diagnostic results. The doctor shall update their findings and new advice/treatments into the e-PIS for record keeping and for further necessary actions that may require. Diagnostic Department will carry out the test/investigation based on Doctor''s advice and accordingly update the findings. Pharmacy Department will have access to the information to prepare for the medication and dispatch medicines accordingly.
Based on the above scenario, answer the following questions:

6. In DBMS, what does DDL and DML stands for? Briefly explain. (4 marks)', 'DDL - Data Definition Language: the SQL commands that define and change the structure (schema) of the database - tables, columns, keys, indexes, views - e.g. CREATE TABLE, ALTER TABLE, DROP TABLE, TRUNCATE, RENAME; changes are usually auto-committed. DML - Data Manipulation Language: the commands that work with the data stored in the tables - INSERT (add rows), UPDATE (change rows), DELETE (remove rows) and SELECT (retrieve rows, sometimes classed as DQL); DML changes can be committed or rolled back as transactions.', null, '[{"point": "DDL = Data Definition Language: defines/ changes the database structure - CREATE, ALTER, DROP, TRUNCATE, RENAME (2)", "marks": 2}, {"point": "DML = Data Manipulation Language: works with the data in tables - SELECT, INSERT, UPDATE, DELETE (2)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, ICT", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2021-case1', 6, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C1Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C1Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
The Royal Government of Bhutan provides free health services to the people in the country. However, it has been challenging to keep track of the patient history and their treatments. With the objective to enhance health services, the government hired you to develop e-PIS (electronic Patient Information System).
e-PIS is to manage the patient information, their medical and treatment histories. With this system, doctors from different hospitals should be able to access the details of the patients, their treatments, and the diagnostic results. The doctor shall update their findings and new advice/treatments into the e-PIS for record keeping and for further necessary actions that may require. Diagnostic Department will carry out the test/investigation based on Doctor''s advice and accordingly update the findings. Pharmacy Department will have access to the information to prepare for the medication and dispatch medicines accordingly.
Based on the above scenario, answer the following questions:

7. Based on above ER-Diagram you have created, answer the following:
(i) Create one of the tables identified in your ER-Diagram. (2 marks)
(ii) Insert one record into your newly created table. (1 mark)
(iii) Now you realised that you have missed one field. Alter table to include the missing field. (1 mark)
(iv) Write SQL statement to update the record with Primary Key = 1. (1 mark) (5 marks)', '(i) CREATE TABLE Patient (
    PatientID   INT PRIMARY KEY,
    CID         CHAR(11) UNIQUE NOT NULL,
    Name        VARCHAR(100) NOT NULL,
    DateOfBirth DATE,
    Gender      CHAR(1)
);
(ii) INSERT INTO Patient (PatientID, CID, Name, DateOfBirth, Gender)
VALUES (1, ''10000000001'', ''Pema Wangmo'', ''1990-05-12'', ''F'');
(iii) ALTER TABLE Patient ADD Phone VARCHAR(15);
(iv) UPDATE Patient SET Phone = ''17000000'' WHERE PatientID = 1;', null, '[{"point": "(i) CREATE TABLE with suitable columns, data types and a PRIMARY KEY (2)", "marks": 2}, {"point": "(ii) INSERT INTO ... VALUES (...) matching the columns (1)", "marks": 1}, {"point": "(iii) ALTER TABLE ... ADD column datatype (1)", "marks": 1}, {"point": "(iv) UPDATE ... SET ... WHERE PatientID = 1 (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, ICT", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2021-case1', 7, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C1Q7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C1Q7' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
The Ministry of Agriculture and Forests (MoAF) is revamping their Local Area Network (LAN) to improve their network performance. You have been hired as a consultant to design their LAN.
The MoAF has five departments located in four buildings with following details:
Building No. | Department Name | Divisions | No. of Users
1 | Department of Agriculture | Agriculture Research and Extension | 32
1 | Department of Agriculture | Agriculture Production | 50
1 | Department of Agriculture | Agriculture Engineering | 55
1 | Department of Agriculture | Research and Development Centre | 75
2 | Department of Livestock | Livestock Research and Extension | 20
2 | Department of Livestock | Livestock Production | 62
2 | Department of Livestock | Animal Health | 200
2 | Department of Livestock | Animal Nutrition | 40
2 | Department of Livestock | Livestock Development Centre | 100
3 | Department of Forests and Park Services | Nature Conservation | 20
3 | Department of Forests and Park Services | Forest Protection and Enforcement | 25
3 | Department of Forests and Park Services | Forest Resource Management | 64
3 | Department of Forests and Park Services | Social Forestry and Extension | 90
3 | Department of Forests and Park Services | National Park | 100
4 | Department of Agricultural Marketing and Cooperatives | Marketing Development | 90
4 | Department of Agricultural Marketing and Cooperatives | Cooperatives Development | 62
4 | Department of Agricultural Marketing and Cooperatives | Market Information and Research | 45
1 | Directorate | Human Resource (HR) | 10
1 | Directorate | Finance Division | 16
1 | Directorate | ICT Division | 20
All the divisions of the respective buildings are in separate floors.
Data center is in Building number 1 - it houses 12 critical G2C and 12 G2G services. G2C services are made available to public where as G2G services are made available only to government agencies. MoAF ICT Division has developed 16 different systems for Human Resource (HR) and Financial management including Network Monitoring and Management systems. MoAF ICT team wants to restrict the access to the HR and Financial management systems to the employees in the MoAF campus.
Border router is installed in the data center and is connected to Government Network (GovNET). GovNET interconnects all other government agencies and is further connected to the Internet Service Provider. GovNET team has assigned MoAF with 220.148.214.32/27 IPv4 and 2400:1440:1::/48 IPv6 addresses from its 220.148.212.0/22 and 2400:1440::/32 pool of addresses.
MoAF wants all their employees in the campus to access the Internet including their HR/Finance systems hosted in their data center using both Wired and Wireless LAN.

1. Prepare a logical network diagram of MoAF based on the information given in the case study. (5 marks)', 'Diagram (drawn): GovNET (connected to other government agencies and the ISP/ Internet) - Border router (Building 1 data centre) - Firewall with three zones: outside (GovNET), DMZ (12 G2C servers on public addresses, 12 G2G servers reachable only from GovNET) and inside. Inside: core multilayer switch(es) in the data centre, connected to the internal server farm (16 HR/ Finance and Network Monitoring and Management systems, reachable only from campus VLANs) and by fibre to a distribution switch in each of Buildings 1, 2, 3 and 4. In each building an access switch on every floor serves one division (one VLAN per division, e.g. VLAN 10 Animal Health), with Wi-Fi access points on every floor managed by a wireless LAN controller, mapping the staff SSID to the division VLAN. Labels show VLAN IDs, IPv4/ IPv6 subnets and link types.', null, '[{"point": "Border router in the data centre linked to GovNET (to other agencies and ISP/ Internet); firewall; DMZ for G2C and G2G servers; internal server farm (HR/ Finance, NMS)", "marks": 2}, {"point": "Core (multilayer) switch in Building 1 with fibre links to distribution/ building switches in Buildings 1-4; access switch per floor/ division (VLAN per division) and wireless access points/ controller", "marks": 2}, {"point": "Labels: VLANs/ subnets, links, Wi-Fi, IP blocks", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, ICT", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2021-case2', 1, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
The Ministry of Agriculture and Forests (MoAF) is revamping their Local Area Network (LAN) to improve their network performance. You have been hired as a consultant to design their LAN.
The MoAF has five departments located in four buildings with following details:
Building No. | Department Name | Divisions | No. of Users
1 | Department of Agriculture | Agriculture Research and Extension | 32
1 | Department of Agriculture | Agriculture Production | 50
1 | Department of Agriculture | Agriculture Engineering | 55
1 | Department of Agriculture | Research and Development Centre | 75
2 | Department of Livestock | Livestock Research and Extension | 20
2 | Department of Livestock | Livestock Production | 62
2 | Department of Livestock | Animal Health | 200
2 | Department of Livestock | Animal Nutrition | 40
2 | Department of Livestock | Livestock Development Centre | 100
3 | Department of Forests and Park Services | Nature Conservation | 20
3 | Department of Forests and Park Services | Forest Protection and Enforcement | 25
3 | Department of Forests and Park Services | Forest Resource Management | 64
3 | Department of Forests and Park Services | Social Forestry and Extension | 90
3 | Department of Forests and Park Services | National Park | 100
4 | Department of Agricultural Marketing and Cooperatives | Marketing Development | 90
4 | Department of Agricultural Marketing and Cooperatives | Cooperatives Development | 62
4 | Department of Agricultural Marketing and Cooperatives | Market Information and Research | 45
1 | Directorate | Human Resource (HR) | 10
1 | Directorate | Finance Division | 16
1 | Directorate | ICT Division | 20
All the divisions of the respective buildings are in separate floors.
Data center is in Building number 1 - it houses 12 critical G2C and 12 G2G services. G2C services are made available to public where as G2G services are made available only to government agencies. MoAF ICT Division has developed 16 different systems for Human Resource (HR) and Financial management including Network Monitoring and Management systems. MoAF ICT team wants to restrict the access to the HR and Financial management systems to the employees in the MoAF campus.
Border router is installed in the data center and is connected to Government Network (GovNET). GovNET interconnects all other government agencies and is further connected to the Internet Service Provider. GovNET team has assigned MoAF with 220.148.214.32/27 IPv4 and 2400:1440:1::/48 IPv6 addresses from its 220.148.212.0/22 and 2400:1440::/32 pool of addresses.
MoAF wants all their employees in the campus to access the Internet including their HR/Finance systems hosted in their data center using both Wired and Wireless LAN.

2. Shorten IPv6 address - 2400:1400:0001:0000:0000:0000:875B:031B. (3 marks)', 'Step 1 - remove leading zeros in each group: 2400:1400:1:0:0:0:875B:31B. Step 2 - replace the longest run of all-zero groups (three groups) with ''::'' (allowed once): 2400:1400:1::875B:31B (lower case 2400:1400:1::875b:31b is the recommended form).', null, '[{"point": "Drop leading zeros: 2400:1400:1:0:0:0:875B:31B (1.5)", "marks": 1.5}, {"point": "Replace the run of zero groups with :: once: 2400:1400:1::875B:31B (1.5)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, ICT", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2021-case2', 2, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
The Ministry of Agriculture and Forests (MoAF) is revamping their Local Area Network (LAN) to improve their network performance. You have been hired as a consultant to design their LAN.
The MoAF has five departments located in four buildings with following details:
Building No. | Department Name | Divisions | No. of Users
1 | Department of Agriculture | Agriculture Research and Extension | 32
1 | Department of Agriculture | Agriculture Production | 50
1 | Department of Agriculture | Agriculture Engineering | 55
1 | Department of Agriculture | Research and Development Centre | 75
2 | Department of Livestock | Livestock Research and Extension | 20
2 | Department of Livestock | Livestock Production | 62
2 | Department of Livestock | Animal Health | 200
2 | Department of Livestock | Animal Nutrition | 40
2 | Department of Livestock | Livestock Development Centre | 100
3 | Department of Forests and Park Services | Nature Conservation | 20
3 | Department of Forests and Park Services | Forest Protection and Enforcement | 25
3 | Department of Forests and Park Services | Forest Resource Management | 64
3 | Department of Forests and Park Services | Social Forestry and Extension | 90
3 | Department of Forests and Park Services | National Park | 100
4 | Department of Agricultural Marketing and Cooperatives | Marketing Development | 90
4 | Department of Agricultural Marketing and Cooperatives | Cooperatives Development | 62
4 | Department of Agricultural Marketing and Cooperatives | Market Information and Research | 45
1 | Directorate | Human Resource (HR) | 10
1 | Directorate | Finance Division | 16
1 | Directorate | ICT Division | 20
All the divisions of the respective buildings are in separate floors.
Data center is in Building number 1 - it houses 12 critical G2C and 12 G2G services. G2C services are made available to public where as G2G services are made available only to government agencies. MoAF ICT Division has developed 16 different systems for Human Resource (HR) and Financial management including Network Monitoring and Management systems. MoAF ICT team wants to restrict the access to the HR and Financial management systems to the employees in the MoAF campus.
Border router is installed in the data center and is connected to Government Network (GovNET). GovNET interconnects all other government agencies and is further connected to the Internet Service Provider. GovNET team has assigned MoAF with 220.148.214.32/27 IPv4 and 2400:1440:1::/48 IPv6 addresses from its 220.148.212.0/22 and 2400:1440::/32 pool of addresses.
MoAF wants all their employees in the campus to access the Internet including their HR/Finance systems hosted in their data center using both Wired and Wireless LAN.

3. A computer in the ICT division, MoAF has “06:f5:2a:e4:fe:d2” as its MAC Address. Calculate Link Local IPv6 Address using EUI-64 method. (7 marks)', 'MAC address 06:f5:2a:e4:fe:d2. 1. Split into two 24-bit halves: 06f5:2a and e4fed2. 2. Insert FFFE between them: 06f5:2aff:fee4:fed2 (64 bits). 3. Invert the 7th bit (universal/ local bit) of the first byte: 06 hex = 0000 0110; flipping the bit with value 2 gives 0000 0100 = 04 hex. Interface ID = 04f5:2aff:fee4:fed2. 4. Add the link-local prefix FE80::/64: link-local address = FE80:0000:0000:0000:04F5:2AFF:FEE4:FED2, shortened FE80::4F5:2AFF:FEE4:FED2 (fe80::4f5:2aff:fee4:fed2).', null, '[{"point": "Split the MAC into two halves 06f5:2a | e4:fed2 and insert FFFE in the middle: 06f5:2aff:fee4:fed2 (2)", "marks": 2}, {"point": "Flip the 7th bit (U/L bit) of the first byte: 06 = 0000 0110 -> 0000 0100 = 04 (3)", "marks": 3}, {"point": "Interface ID 04f5:2aff:fee4:fed2; add the link-local prefix FE80::/64: FE80::4F5:2AFF:FEE4:FED2 (2)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 7,
    756, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, ICT", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2021-case2', 3, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 4.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
The Ministry of Agriculture and Forests (MoAF) is revamping their Local Area Network (LAN) to improve their network performance. You have been hired as a consultant to design their LAN.
The MoAF has five departments located in four buildings with following details:
Building No. | Department Name | Divisions | No. of Users
1 | Department of Agriculture | Agriculture Research and Extension | 32
1 | Department of Agriculture | Agriculture Production | 50
1 | Department of Agriculture | Agriculture Engineering | 55
1 | Department of Agriculture | Research and Development Centre | 75
2 | Department of Livestock | Livestock Research and Extension | 20
2 | Department of Livestock | Livestock Production | 62
2 | Department of Livestock | Animal Health | 200
2 | Department of Livestock | Animal Nutrition | 40
2 | Department of Livestock | Livestock Development Centre | 100
3 | Department of Forests and Park Services | Nature Conservation | 20
3 | Department of Forests and Park Services | Forest Protection and Enforcement | 25
3 | Department of Forests and Park Services | Forest Resource Management | 64
3 | Department of Forests and Park Services | Social Forestry and Extension | 90
3 | Department of Forests and Park Services | National Park | 100
4 | Department of Agricultural Marketing and Cooperatives | Marketing Development | 90
4 | Department of Agricultural Marketing and Cooperatives | Cooperatives Development | 62
4 | Department of Agricultural Marketing and Cooperatives | Market Information and Research | 45
1 | Directorate | Human Resource (HR) | 10
1 | Directorate | Finance Division | 16
1 | Directorate | ICT Division | 20
All the divisions of the respective buildings are in separate floors.
Data center is in Building number 1 - it houses 12 critical G2C and 12 G2G services. G2C services are made available to public where as G2G services are made available only to government agencies. MoAF ICT Division has developed 16 different systems for Human Resource (HR) and Financial management including Network Monitoring and Management systems. MoAF ICT team wants to restrict the access to the HR and Financial management systems to the employees in the MoAF campus.
Border router is installed in the data center and is connected to Government Network (GovNET). GovNET interconnects all other government agencies and is further connected to the Internet Service Provider. GovNET team has assigned MoAF with 220.148.214.32/27 IPv4 and 2400:1440:1::/48 IPv6 addresses from its 220.148.212.0/22 and 2400:1440::/32 pool of addresses.
MoAF wants all their employees in the campus to access the Internet including their HR/Finance systems hosted in their data center using both Wired and Wireless LAN.

4. Prepare IPv4 Address Plan for MoAF. ICT Division has asked you to design the LAN with IPv4 address 10.10.0.0/21. GovNET team at Ministry of Information and Communications has assigned MoAF 220.148.214.32/27. (10 marks)', 'Private LAN block 10.10.0.0/21 = 10.10.0.0-10.10.7.255 (2,048 addresses); total users 1,176. VLSM, largest first (one VLAN per division/ floor; first usable address = gateway):
10.10.0.0/24 (255.255.255.0) - Animal Health, 200 users (254 hosts)
10.10.1.0/25 (255.255.255.128) - Livestock Development Centre, 100
10.10.1.128/25 - National Park, 100
10.10.2.0/25 - Social Forestry and Extension, 90
10.10.2.128/25 - Marketing Development, 90
10.10.3.0/25 - Research and Development Centre, 75
10.10.3.128/25 - Forest Resource Management, 64
10.10.4.0/25 - Livestock Production, 62 (a /26 has only 62 hosts including the gateway)
10.10.4.128/25 - Cooperatives Development, 62
10.10.5.0/26 (255.255.255.192) - Agriculture Engineering, 55
10.10.5.64/26 - Agriculture Production, 50
10.10.5.128/26 - Market Information and Research, 45
10.10.5.192/26 - Animal Nutrition, 40
10.10.6.0/26 - Agriculture Research and Extension, 32
10.10.6.64/27 (255.255.255.224) - Forest Protection and Enforcement, 25
10.10.6.96/27 - Livestock Research and Extension, 20
10.10.6.128/27 - Nature Conservation, 20
10.10.6.160/27 - ICT Division, 20
10.10.6.192/27 - Finance Division, 16
10.10.6.224/27 - Human Resource, 10
10.10.7.0/26 - data-centre internal servers (16 HR/ Finance and NMS systems)
10.10.7.64/27 - network device management; 10.10.7.96/27 - point-to-point links (/30s); 10.10.7.128/25 - spare/ growth.
Wireless: the staff SSID on each floor is mapped to that division''s VLAN (or separate wireless VLANs from the spare space).
Public block 220.148.214.32/27 (mask 255.255.255.224; usable 220.148.214.33-.62, broadcast .63): .33 firewall/ DMZ gateway; .34-.45 the 12 G2C servers; .46-.57 the 12 G2G servers (static NAT or direct addressing in the DMZ); .58-.61 NAT/ PAT pool so campus users reach the Internet; .62 spare.', null, '[{"point": "Private 10.10.0.0/21 (10.10.0.0-10.10.7.255, 2,048 addresses) for the LAN, one subnet/ VLAN per division (floor), sized by VLSM from the largest: 200 users /24; 62-100 users /25; 32-55 users /26; 10-25 users /27 (users + gateway fit; 62 users need a /25)", "marks": 4}, {"point": "Table with network address, prefix/ mask, usable range/ gateway for all 20 divisions, without overlaps, within 10.10.0.0/21; remaining space for data-centre servers, management, point-to-point links/ Wi-Fi", "marks": 4}, {"point": "Public 220.148.214.32/27 (usable .33-.62): DMZ for the G2C/ G2G servers (static NAT or direct) and NAT/ PAT for staff Internet access on the border router/ firewall", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, ICT", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2021-case2', 4, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
The Ministry of Agriculture and Forests (MoAF) is revamping their Local Area Network (LAN) to improve their network performance. You have been hired as a consultant to design their LAN.
The MoAF has five departments located in four buildings with following details:
Building No. | Department Name | Divisions | No. of Users
1 | Department of Agriculture | Agriculture Research and Extension | 32
1 | Department of Agriculture | Agriculture Production | 50
1 | Department of Agriculture | Agriculture Engineering | 55
1 | Department of Agriculture | Research and Development Centre | 75
2 | Department of Livestock | Livestock Research and Extension | 20
2 | Department of Livestock | Livestock Production | 62
2 | Department of Livestock | Animal Health | 200
2 | Department of Livestock | Animal Nutrition | 40
2 | Department of Livestock | Livestock Development Centre | 100
3 | Department of Forests and Park Services | Nature Conservation | 20
3 | Department of Forests and Park Services | Forest Protection and Enforcement | 25
3 | Department of Forests and Park Services | Forest Resource Management | 64
3 | Department of Forests and Park Services | Social Forestry and Extension | 90
3 | Department of Forests and Park Services | National Park | 100
4 | Department of Agricultural Marketing and Cooperatives | Marketing Development | 90
4 | Department of Agricultural Marketing and Cooperatives | Cooperatives Development | 62
4 | Department of Agricultural Marketing and Cooperatives | Market Information and Research | 45
1 | Directorate | Human Resource (HR) | 10
1 | Directorate | Finance Division | 16
1 | Directorate | ICT Division | 20
All the divisions of the respective buildings are in separate floors.
Data center is in Building number 1 - it houses 12 critical G2C and 12 G2G services. G2C services are made available to public where as G2G services are made available only to government agencies. MoAF ICT Division has developed 16 different systems for Human Resource (HR) and Financial management including Network Monitoring and Management systems. MoAF ICT team wants to restrict the access to the HR and Financial management systems to the employees in the MoAF campus.
Border router is installed in the data center and is connected to Government Network (GovNET). GovNET interconnects all other government agencies and is further connected to the Internet Service Provider. GovNET team has assigned MoAF with 220.148.214.32/27 IPv4 and 2400:1440:1::/48 IPv6 addresses from its 220.148.212.0/22 and 2400:1440::/32 pool of addresses.
MoAF wants all their employees in the campus to access the Internet including their HR/Finance systems hosted in their data center using both Wired and Wireless LAN.

5. Prepare IPv6 Address Plan for MoAF. (15 marks)', 'Block 2400:1440:1::/48: the 4th group (16 bits) numbers the subnets, each a /64. Scheme 2400:1440:1:BDWN::/64 - B = building (1-4, 0 = data centre/ infrastructure), D = department in that building, W = 0 wired / 8 wireless, N = division. Each building is a /52 (2400:1440:1:B000::/52) and each department a /56, so routes summarise cleanly.
Data centre/ infrastructure 2400:1440:1:0000::/52: G2C DMZ 2400:1440:1:10::/64; G2G DMZ 2400:1440:1:20::/64; internal HR/ Finance and NMS servers 2400:1440:1:30::/64; network management 2400:1440:1:40::/64; point-to-point links 2400:1440:1:ff00::/56 (a /64 or /127 per link).
Building 1, Department of Agriculture (2400:1440:1:1100::/56): Agriculture Research and Extension 2400:1440:1:1101::/64; Agriculture Production 2400:1440:1:1102::/64; Agriculture Engineering 2400:1440:1:1103::/64; Research and Development Centre 2400:1440:1:1104::/64; wireless 2400:1440:1:1181::/64 to 2400:1440:1:1184::/64.
Building 1, Directorate (2400:1440:1:1200::/56): HR 2400:1440:1:1201::/64; Finance 2400:1440:1:1202::/64; ICT 2400:1440:1:1203::/64; wireless 2400:1440:1:1281-1283::/64.
Building 2, Department of Livestock (2400:1440:1:2100::/56): Livestock Research and Extension :2101::/64; Livestock Production :2102::/64; Animal Health :2103::/64; Animal Nutrition :2104::/64; Livestock Development Centre :2105::/64 (all with prefix 2400:1440:1); wireless :2181-:2185.
Building 3, Department of Forests and Park Services (2400:1440:1:3100::/56): Nature Conservation :3101::/64; Forest Protection and Enforcement :3102::/64; Forest Resource Management :3103::/64; Social Forestry and Extension :3104::/64; National Park :3105::/64; wireless :3181-:3185.
Building 4, Department of Agricultural Marketing and Cooperatives (2400:1440:1:4100::/56): Marketing Development :4101::/64; Cooperatives Development :4102::/64; Market Information and Research :4103::/64; wireless :4181-:4183.
Hosts get addresses by SLAAC or DHCPv6; gateways use ::1 of each /64; the rest of the /48 is kept for growth.', null, '[{"point": "Uses 2400:1440:1::/48 - 16 subnet bits = 65,536 /64 subnets; every LAN/ VLAN gets a /64 (SLAAC needs /64)", "marks": 3}, {"point": "Structured, readable scheme, e.g. one nibble for building, one for department, one/ two for division, wired vs wireless; a /52 or /56 per building/ department for summarisation", "marks": 4}, {"point": "Table: a /64 for each of the 20 divisions (wired, and wireless if separate) in Buildings 1-4 without overlaps", "marks": 5}, {"point": "Data centre: G2C DMZ, G2G DMZ, internal HR/ Finance servers, management, point-to-point links (/64 or /127)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, ICT", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2021-case2', 5, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C2Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C2Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
The Ministry of Agriculture and Forests (MoAF) is revamping their Local Area Network (LAN) to improve their network performance. You have been hired as a consultant to design their LAN.
The MoAF has five departments located in four buildings with following details:
Building No. | Department Name | Divisions | No. of Users
1 | Department of Agriculture | Agriculture Research and Extension | 32
1 | Department of Agriculture | Agriculture Production | 50
1 | Department of Agriculture | Agriculture Engineering | 55
1 | Department of Agriculture | Research and Development Centre | 75
2 | Department of Livestock | Livestock Research and Extension | 20
2 | Department of Livestock | Livestock Production | 62
2 | Department of Livestock | Animal Health | 200
2 | Department of Livestock | Animal Nutrition | 40
2 | Department of Livestock | Livestock Development Centre | 100
3 | Department of Forests and Park Services | Nature Conservation | 20
3 | Department of Forests and Park Services | Forest Protection and Enforcement | 25
3 | Department of Forests and Park Services | Forest Resource Management | 64
3 | Department of Forests and Park Services | Social Forestry and Extension | 90
3 | Department of Forests and Park Services | National Park | 100
4 | Department of Agricultural Marketing and Cooperatives | Marketing Development | 90
4 | Department of Agricultural Marketing and Cooperatives | Cooperatives Development | 62
4 | Department of Agricultural Marketing and Cooperatives | Market Information and Research | 45
1 | Directorate | Human Resource (HR) | 10
1 | Directorate | Finance Division | 16
1 | Directorate | ICT Division | 20
All the divisions of the respective buildings are in separate floors.
Data center is in Building number 1 - it houses 12 critical G2C and 12 G2G services. G2C services are made available to public where as G2G services are made available only to government agencies. MoAF ICT Division has developed 16 different systems for Human Resource (HR) and Financial management including Network Monitoring and Management systems. MoAF ICT team wants to restrict the access to the HR and Financial management systems to the employees in the MoAF campus.
Border router is installed in the data center and is connected to Government Network (GovNET). GovNET interconnects all other government agencies and is further connected to the Internet Service Provider. GovNET team has assigned MoAF with 220.148.214.32/27 IPv4 and 2400:1440:1::/48 IPv6 addresses from its 220.148.212.0/22 and 2400:1440::/32 pool of addresses.
MoAF wants all their employees in the campus to access the Internet including their HR/Finance systems hosted in their data center using both Wired and Wireless LAN.

6. Explain how you would enable access to G2G services hosted in the MoAF data center to only government agencies. (1 marks)', 'Put the G2G servers in their own DMZ segment and apply firewall rules/ access control lists on the border router or firewall that permit traffic to them only from GovNET (government agencies'' address ranges) and deny all other (Internet) sources; their addresses/ DNS names are published only within GovNET.', null, '[{"point": "Firewall/ ACL on the border router allowing the G2G servers only from GovNET/ government address ranges (e.g. 220.148.212.0/22 pool and other agencies'' blocks) and denying Internet sources; or publish them only on GovNET (not advertised to the ISP)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, ICT", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2021-case2', 6, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C2Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C2Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C2Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
The Ministry of Agriculture and Forests (MoAF) is revamping their Local Area Network (LAN) to improve their network performance. You have been hired as a consultant to design their LAN.
The MoAF has five departments located in four buildings with following details:
Building No. | Department Name | Divisions | No. of Users
1 | Department of Agriculture | Agriculture Research and Extension | 32
1 | Department of Agriculture | Agriculture Production | 50
1 | Department of Agriculture | Agriculture Engineering | 55
1 | Department of Agriculture | Research and Development Centre | 75
2 | Department of Livestock | Livestock Research and Extension | 20
2 | Department of Livestock | Livestock Production | 62
2 | Department of Livestock | Animal Health | 200
2 | Department of Livestock | Animal Nutrition | 40
2 | Department of Livestock | Livestock Development Centre | 100
3 | Department of Forests and Park Services | Nature Conservation | 20
3 | Department of Forests and Park Services | Forest Protection and Enforcement | 25
3 | Department of Forests and Park Services | Forest Resource Management | 64
3 | Department of Forests and Park Services | Social Forestry and Extension | 90
3 | Department of Forests and Park Services | National Park | 100
4 | Department of Agricultural Marketing and Cooperatives | Marketing Development | 90
4 | Department of Agricultural Marketing and Cooperatives | Cooperatives Development | 62
4 | Department of Agricultural Marketing and Cooperatives | Market Information and Research | 45
1 | Directorate | Human Resource (HR) | 10
1 | Directorate | Finance Division | 16
1 | Directorate | ICT Division | 20
All the divisions of the respective buildings are in separate floors.
Data center is in Building number 1 - it houses 12 critical G2C and 12 G2G services. G2C services are made available to public where as G2G services are made available only to government agencies. MoAF ICT Division has developed 16 different systems for Human Resource (HR) and Financial management including Network Monitoring and Management systems. MoAF ICT team wants to restrict the access to the HR and Financial management systems to the employees in the MoAF campus.
Border router is installed in the data center and is connected to Government Network (GovNET). GovNET interconnects all other government agencies and is further connected to the Internet Service Provider. GovNET team has assigned MoAF with 220.148.214.32/27 IPv4 and 2400:1440:1::/48 IPv6 addresses from its 220.148.212.0/22 and 2400:1440::/32 pool of addresses.
MoAF wants all their employees in the campus to access the Internet including their HR/Finance systems hosted in their data center using both Wired and Wireless LAN.

7. MoAF ICT division would like to extend G2G systems access to its employees over public Internet. Explain how you would ensure secure connection over Internet. (2 marks)', 'Set up a remote-access VPN (SSL/TLS VPN or IPsec) on the MoAF firewall: employees connect with a VPN client, all traffic is encrypted through the tunnel, and once inside they reach the G2G systems as if on the campus. Protect it with strong authentication (multi-factor authentication or certificates), allow VPN users only the G2G systems they need, keep the applications on HTTPS/ TLS, and log and monitor VPN sessions.', null, '[{"point": "Remote-access VPN (SSL/TLS or IPsec) to the MoAF firewall - encrypted tunnel, staff get an internal address (1)", "marks": 1}, {"point": "Strong authentication (MFA, certificates), access only to the G2G systems (least privilege), HTTPS/ TLS, logging (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, ICT", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2021-case2', 7, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C2Q7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C2Q7' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C2Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C2Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
The Ministry of Agriculture and Forests (MoAF) is revamping their Local Area Network (LAN) to improve their network performance. You have been hired as a consultant to design their LAN.
The MoAF has five departments located in four buildings with following details:
Building No. | Department Name | Divisions | No. of Users
1 | Department of Agriculture | Agriculture Research and Extension | 32
1 | Department of Agriculture | Agriculture Production | 50
1 | Department of Agriculture | Agriculture Engineering | 55
1 | Department of Agriculture | Research and Development Centre | 75
2 | Department of Livestock | Livestock Research and Extension | 20
2 | Department of Livestock | Livestock Production | 62
2 | Department of Livestock | Animal Health | 200
2 | Department of Livestock | Animal Nutrition | 40
2 | Department of Livestock | Livestock Development Centre | 100
3 | Department of Forests and Park Services | Nature Conservation | 20
3 | Department of Forests and Park Services | Forest Protection and Enforcement | 25
3 | Department of Forests and Park Services | Forest Resource Management | 64
3 | Department of Forests and Park Services | Social Forestry and Extension | 90
3 | Department of Forests and Park Services | National Park | 100
4 | Department of Agricultural Marketing and Cooperatives | Marketing Development | 90
4 | Department of Agricultural Marketing and Cooperatives | Cooperatives Development | 62
4 | Department of Agricultural Marketing and Cooperatives | Market Information and Research | 45
1 | Directorate | Human Resource (HR) | 10
1 | Directorate | Finance Division | 16
1 | Directorate | ICT Division | 20
All the divisions of the respective buildings are in separate floors.
Data center is in Building number 1 - it houses 12 critical G2C and 12 G2G services. G2C services are made available to public where as G2G services are made available only to government agencies. MoAF ICT Division has developed 16 different systems for Human Resource (HR) and Financial management including Network Monitoring and Management systems. MoAF ICT team wants to restrict the access to the HR and Financial management systems to the employees in the MoAF campus.
Border router is installed in the data center and is connected to Government Network (GovNET). GovNET interconnects all other government agencies and is further connected to the Internet Service Provider. GovNET team has assigned MoAF with 220.148.214.32/27 IPv4 and 2400:1440:1::/48 IPv6 addresses from its 220.148.212.0/22 and 2400:1440::/32 pool of addresses.
MoAF wants all their employees in the campus to access the Internet including their HR/Finance systems hosted in their data center using both Wired and Wireless LAN.

8. State and explain three types of IPv4 address. (3 marks)', 'Unicast: identifies one interface - one-to-one communication, e.g. 10.10.0.5. Broadcast: delivered to all hosts in a network or subnet - one-to-all, e.g. the directed broadcast 10.10.0.255 of 10.10.0.0/24 or the limited broadcast 255.255.255.255. Multicast: delivered to a group of interested hosts - one-to-many, class D addresses 224.0.0.0 to 239.255.255.255, e.g. 224.0.0.5 for OSPF routers. (Classified by use, IPv4 addresses are also public, private (10/8, 172.16/12, 192.168/16) and special such as loopback 127.0.0.1.)', null, '[{"point": "Unicast - one-to-one, a single interface (e.g. 10.10.0.5) (1)", "marks": 1}, {"point": "Broadcast - one-to-all in a network/ subnet (e.g. 10.10.0.255, 255.255.255.255) (1)", "marks": 1}, {"point": "Multicast - one-to-group, class D 224.0.0.0-239.255.255.255 (1). (Public/ private/ special such as loopback also accepted when explained)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, ICT", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2021-case2', 8, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C2Q8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C2Q8' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C2Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
The Ministry of Agriculture and Forests (MoAF) is revamping their Local Area Network (LAN) to improve their network performance. You have been hired as a consultant to design their LAN.
The MoAF has five departments located in four buildings with following details:
Building No. | Department Name | Divisions | No. of Users
1 | Department of Agriculture | Agriculture Research and Extension | 32
1 | Department of Agriculture | Agriculture Production | 50
1 | Department of Agriculture | Agriculture Engineering | 55
1 | Department of Agriculture | Research and Development Centre | 75
2 | Department of Livestock | Livestock Research and Extension | 20
2 | Department of Livestock | Livestock Production | 62
2 | Department of Livestock | Animal Health | 200
2 | Department of Livestock | Animal Nutrition | 40
2 | Department of Livestock | Livestock Development Centre | 100
3 | Department of Forests and Park Services | Nature Conservation | 20
3 | Department of Forests and Park Services | Forest Protection and Enforcement | 25
3 | Department of Forests and Park Services | Forest Resource Management | 64
3 | Department of Forests and Park Services | Social Forestry and Extension | 90
3 | Department of Forests and Park Services | National Park | 100
4 | Department of Agricultural Marketing and Cooperatives | Marketing Development | 90
4 | Department of Agricultural Marketing and Cooperatives | Cooperatives Development | 62
4 | Department of Agricultural Marketing and Cooperatives | Market Information and Research | 45
1 | Directorate | Human Resource (HR) | 10
1 | Directorate | Finance Division | 16
1 | Directorate | ICT Division | 20
All the divisions of the respective buildings are in separate floors.
Data center is in Building number 1 - it houses 12 critical G2C and 12 G2G services. G2C services are made available to public where as G2G services are made available only to government agencies. MoAF ICT Division has developed 16 different systems for Human Resource (HR) and Financial management including Network Monitoring and Management systems. MoAF ICT team wants to restrict the access to the HR and Financial management systems to the employees in the MoAF campus.
Border router is installed in the data center and is connected to Government Network (GovNET). GovNET interconnects all other government agencies and is further connected to the Internet Service Provider. GovNET team has assigned MoAF with 220.148.214.32/27 IPv4 and 2400:1440:1::/48 IPv6 addresses from its 220.148.212.0/22 and 2400:1440::/32 pool of addresses.
MoAF wants all their employees in the campus to access the Internet including their HR/Finance systems hosted in their data center using both Wired and Wireless LAN.

9. Name all types of IPv6 unicast address. Give one example each. (4 marks)', 'Global unicast (2000::/3) - publicly routable, e.g. 2400:1440:1:1101::10. Link-local (FE80::/10) - valid only on one link, created automatically, e.g. FE80::4F5:2AFF:FEE4:FED2. Unique local (FC00::/7, used as FD00::/8) - private addresses for use inside an organisation, e.g. FD12:3456:789A:1::1. Loopback - ::1/128. Unspecified - ::/128 (used as a source before an address is assigned). Also IPv4-mapped/ embedded addresses, e.g. ::FFFF:192.0.2.1 (site-local FEC0::/10 is deprecated).', null, '[{"point": "Global unicast 2000::/3, e.g. 2400:1440:1:1101::10 (1)", "marks": 1}, {"point": "Link-local FE80::/10, e.g. FE80::4F5:2AFF:FEE4:FED2 (1)", "marks": 1}, {"point": "Unique local FC00::/7 (FD00::/8), e.g. FD12:3456:789A:1::1 (1)", "marks": 1}, {"point": "Loopback ::1/128 and unspecified ::/128 (also IPv4-mapped ::FFFF:192.0.2.1; site-local FEC0::/10 is deprecated) (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, ICT", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2021-case2', 9, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C2Q9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C2Q9' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'C2Q9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'An information system that records the routine day-to-day transactions of an organisation, such as payroll, sales and leave records, is a', null, 'A transaction processing system (TPS) captures and processes routine business transactions.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Executive information system', false, 1), ('B', 'Expert system', false, 2), ('C', 'Decision support system', false, 3), ('D', 'Transaction processing system', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A security professional who is authorised by an organisation to attack its systems in order to find weaknesses is called a', null, 'White-hat (ethical) hackers test systems with permission; black-hat hackers attack without authorisation.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'hacktivist', false, 1), ('B', 'black-hat hacker', false, 2), ('C', 'script kiddie', false, 3), ('D', 'white-hat (ethical) hacker', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
commit;

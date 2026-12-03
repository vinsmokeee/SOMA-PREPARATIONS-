-- ME Paper III (Technical, ICT): BCSE 2012, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'ict', 'ICT' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'ict') is null then raise exception 'unknown specialisation ict'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is the most advanced data transmission technique for Wide Area Networks?', null, 'Of the four, ATM (fixed 53-byte cells, high speed, QoS) is the most advanced WAN technique; today it is itself legacy, replaced by MPLS and Carrier Ethernet.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, ICT", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ATM', true, 1), ('B', 'Circuit switching', false, 2), ('C', 'Frame Relay', false, 3), ('D', 'Packet switching', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The minimum size of a TCP header is:', null, 'A TCP header is 20 bytes without options (up to 60 bytes with options).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, ICT", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '20 bits', false, 1), ('B', '8 bits', false, 2), ('C', '60 bytes', false, 3), ('D', '20 bytes', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is TRUE when the SYN flag bit in a TCP header is set to 1?', null, 'With SYN = 1 (connection set-up) the sequence number field carries the initial (starting) sequence number.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, ICT", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The sequence number value is the starting sequence number', true, 1), ('B', 'The payload field is encrypted', false, 2), ('C', 'Data transfer is complete', false, 3), ('D', 'None of the above', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following TCP segment fields takes care of flow control?', null, 'The receiver advertises its window size, which limits how much the sender may send: flow control.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, ICT", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Destination Port', false, 1), ('B', 'Window Size', true, 2), ('C', 'Data Offset', false, 3), ('D', 'Source Port', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'An approach to error control involving detection of errors followed by further processing of the received information that attempts to correct the errors is known as:', null, 'Forward error correction (FEC) detects errors and corrects them at the receiver using redundant bits; ARQ asks for retransmission instead.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, ICT", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'FSK', false, 1), ('B', 'CRC', false, 2), ('C', 'FEC', true, 3), ('D', 'ARQ', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In an IPv4 header, the fields Destination Address and Protocol represent:', null, 'Destination Address is the IP address of the destination host; Protocol names the higher-layer protocol carried (e.g. 6 = TCP, 17 = UDP).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, ICT", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The destination port number and the UDP protocol', false, 1), ('B', 'None of the above', false, 2), ('C', 'The destination host IP address and the higher-layer protocol using the IP protocol', true, 3), ('D', 'The MAC address of the host and the ARP protocol', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The spectrum of a signal is:', null, 'The spectrum of a signal is the range of frequencies it contains.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, ICT", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'All of the above', false, 1), ('B', 'The range of frequencies it contains', true, 2), ('C', 'The fundamental frequency of the signal', false, 3), ('D', 'The maximum amplitude of the signal', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The following are all signal transmission impairments EXCEPT:', null, 'Attenuation, delay distortion and noise are impairments; frequency modulation is a modulation technique.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, ICT", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Noise', false, 1), ('B', 'Attenuation', false, 2), ('C', 'Frequency modulation', true, 3), ('D', 'Delay distortion', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following guided transmission media is not affected by electromagnetic fields?', null, 'Optical fibre carries light, so it is immune to electromagnetic interference; copper cables are not.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, ICT", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Optical fibre', true, 1), ('B', 'Coaxial cable', false, 2), ('C', 'CAT 5 UTP', false, 3), ('D', 'CAT 3 UTP', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Microwave frequencies are frequencies falling in the range:', null, 'Terrestrial and satellite microwave use about 1-40 GHz (Stallings); 30 MHz-1 GHz is the radio/ broadcast range.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, ICT", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '30 MHz - 1 GHz', false, 1), ('B', '100 Hz - 1 kHz', false, 2), ('C', '1 kHz - 100 MHz', false, 3), ('D', '1 GHz - 40 GHz', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'IEEE 802.11 is a:', null, 'IEEE 802.11 is the wireless LAN (Wi-Fi) standard; 802.3 is Ethernet.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, ICT", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'High-level programming language', false, 1), ('B', 'Wireless networking standard', true, 2), ('C', 'Microprocessor', false, 3), ('D', 'Ethernet LAN standard', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is not a UML behavioural diagram?', null, 'The class diagram is a structural diagram; activity, state machine and use case diagrams are behavioural.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, ICT", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Use case diagram', false, 1), ('B', 'State machine diagram', false, 2), ('C', 'Class diagram', true, 3), ('D', 'Activity diagram', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A fork in a UML activity diagram depicts:', null, 'A fork splits one flow into parallel (concurrent) flows; a join ends them.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, ICT", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Inheritance', false, 1), ('B', 'The end of a parallel activity', false, 2), ('C', 'The beginning of a parallel activity', true, 3), ('D', 'Decision making', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Encapsulation in OOP means:', null, 'Encapsulation bundles data and methods in an object and hides the data behind a public interface.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, ICT", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Packaging the methods and the data in an object and giving access to the object''s data through interfaces', true, 1), ('B', 'Packaging the methods and the data in an array', false, 2), ('C', 'Instantiating a class by using a constructor', false, 3), ('D', 'The ability of objects to provide context when methods or operators are called on the object', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which MS-DOS command displays the directory list, including files, in a tree structure?', null, 'tree /f shows the folder tree including the files in each folder.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, ICT", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'dir /f', false, 1), ('B', 'tree /f', true, 2), ('C', 'tree /s /f', false, 3), ('D', 'dir /s /f', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Private data members or member functions of a C++ class are accessible to:', null, 'Private members are accessible only inside the class - to its member functions (and friends).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, ICT", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'All the functions in the program with void return type', false, 1), ('B', 'All the functions in the program', false, 2), ('C', 'All of the above', false, 3), ('D', 'Any member function of the class', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '______________ is a measure of the lack of uniqueness of data in a table when working with indexes in a database.', null, 'Density measures how many duplicate values a column has (lack of uniqueness); selectivity is the opposite.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, ICT", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Index depth', false, 1), ('B', 'Density', true, 2), ('C', 'Composite index', false, 3), ('D', 'Selectivity', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In Java computing, an applet:', null, 'An applet is a small Java program that does one task and runs inside a larger program such as a browser.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, ICT", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Runs on its own whenever the computer is powered up', false, 1), ('B', 'Is a small application that performs one specific task and runs within the scope of a larger program', true, 2), ('C', 'Performs various tasks depending on the need', false, 3), ('D', 'All of the above', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is an asymmetric key cryptographic algorithm?', null, 'RSA uses a public/ private key pair; DES, 3DES and AES are symmetric.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, ICT", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'AES', false, 1), ('B', '3DES', false, 2), ('C', 'DES', false, 3), ('D', 'RSA', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'If we apply De Morgan''s theorem to (XYZ)'', the result is: (X'' means NOT X.)', null, 'De Morgan: (XYZ)'' = X'' + Y'' + Z''.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, ICT", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '(X + Y + Z)''', false, 1), ('B', 'X'' + Y'' + Z''', true, 2), ('C', 'X + Y + Z', false, 3), ('D', 'X(Y + Z)', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is NOT an element of the Web services platform?', null, 'Web services use SOAP, WSDL and UDDI (with XML); CORBA is an older, separate distributed-object standard.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, ICT", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'WSDL', false, 1), ('B', 'CORBA', true, 2), ('C', 'UDDI', false, 3), ('D', 'SOAP', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The following XML encoding is:
<customer>
<name>Pema</name>
<customerid>12</customerid>
</customer>', null, 'The data are held in child elements (<name>, <customerid>), not attributes: element-centric XML.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, ICT", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'None of the above', false, 1), ('B', 'Attribute centric', false, 2), ('C', 'Comma separated', false, 3), ('D', 'Element centric', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Hopcroft''s algorithm is:', null, 'Hopcroft''s algorithm minimises a deterministic finite automaton (DFA) by partition refinement.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, ICT", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A non-deterministic finite automaton minimisation algorithm', false, 1), ('B', 'A CPU scheduling algorithm', false, 2), ('C', 'A routing algorithm', false, 3), ('D', 'A deterministic finite automaton minimisation algorithm', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The post-order traversal of a binary tree is DEBFCA. The pre-order traversal of the binary tree is:', null, 'Post-order DEBFCA fits the tree A(B(D, E), C(F)), whose pre-order is ABDECF; no tree gives the other options.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, ICT", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ABFCDE', false, 1), ('B', 'ADBFEC', false, 2), ('C', 'ABDECF', true, 3), ('D', 'ABDCEF', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is the worst-case performance of the binary search algorithm?', null, 'Binary search halves the range each step: O(log n) comparisons in the worst case.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, ICT", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'O(n)', false, 1), ('B', 'O(n log n)', false, 2), ('C', 'O(n^2)', false, 3), ('D', 'O(log n)', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following data structures cannot hold non-homogeneous content?', null, 'All elements of an array have the same type; structures and classes can hold mixed types.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, ICT", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Arrays', true, 1), ('B', 'Classes', false, 2), ('C', 'All of the above', false, 3), ('D', 'Structures', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A function that calls itself is a:', null, 'A function that calls itself is recursive.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, ICT", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Recursive function', true, 1), ('B', 'Inline function', false, 2), ('C', 'Overloaded function', false, 3), ('D', 'Nested function', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is not a valid C++ data type?', null, 'C++ has int, float and double, but no ''real'' type.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, ICT", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'double', false, 1), ('B', 'float', false, 2), ('C', 'real', true, 3), ('D', 'int', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Run-time memory allocation is:', null, 'Memory allocated at run time (new/ malloc) is dynamic memory allocation.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, ICT", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Dynamically allocating memory', true, 1), ('B', 'Physical memory allocation', false, 2), ('C', 'Virtual memory allocation', false, 3), ('D', 'Static memory allocation', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 1. In object-oriented programming:
a) What do you mean by static/ early binding? (2 marks)
b) How is it different from dynamic/ late binding? (3 marks)', 'a) Binding is the linking of a function/ method call to the code (method body) that will run. In static (early) binding this link is made by the compiler at compile time, using the declared type of the variable. Examples: calls to overloaded methods, static, private and final methods in Java, and non-virtual functions in C++.
b) In dynamic (late) binding the link is made at run time, using the actual type of the object the reference points to. It is used for overridden methods (virtual functions in C++, all non-static, non-final, non-private methods in Java) and is what makes runtime polymorphism possible.
Differences:
1. Time - early binding happens at compile time; late binding at run time.
2. Information used - early binding uses the reference/ declared type; late binding uses the real object type.
3. Speed and flexibility - early binding is faster (no look-up at run time) but fixed; late binding has a small run-time cost (e.g. a virtual table look-up) but is flexible and extensible.
4. Examples - method overloading = static binding; method overriding = dynamic binding.
Example: Animal a = new Dog(); a.sound(); calls Dog''s sound() (late binding), although a is declared as Animal.', null, '[{"point": "a) Static/ early binding: the method call is linked to the method body at compile time, using the declared (reference) type; e.g. overloaded, static, private and final methods (2)", "marks": 2}, {"point": "b) Dynamic/ late binding: the call is resolved at run time using the actual object type; used for overridden/ virtual methods and runtime polymorphism (1)", "marks": 1}, {"point": "b) Differences (any two): compile time vs run time; type information used (reference vs object); early binding faster, late binding flexible; overloading vs overriding examples, virtual keyword in C++ (2)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, ICT", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2012-part2', 1, null, null, (select id from public.specialisations where code = 'ict'), null)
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
  values ('ME', 'short_answer', 'Part II, question 2. Transmission Control Protocol (TCP) is said to be a connection-oriented, reliable data transmission protocol.
a) What does it mean? (2 marks)
b) Briefly discuss how a typical TCP data transfer takes place. (3 marks)', 'a) Connection-oriented means that before any data are sent, TCP sets up a logical connection (a virtual circuit) between the sending and receiving processes, keeps state about it during the transfer and closes it at the end. Reliable means that TCP guarantees that the data arrive complete, free of errors, without duplicates and in the order sent: it uses sequence numbers, acknowledgements, checksums and retransmission of lost or damaged segments.
b) A typical TCP transfer:
1. Connection establishment (three-way handshake): the client sends a segment with SYN = 1 and its initial sequence number; the server replies with SYN = 1, ACK = 1, its own initial sequence number and an acknowledgement; the client sends ACK. Both sides now agree on sequence numbers and window sizes.
2. Data transfer: the byte stream is divided into segments, each with a sequence number. The receiver acknowledges the bytes received (cumulative ACKs). If an ACK does not arrive before the timer expires (or duplicate ACKs arrive), the segment is retransmitted. The receiver''s advertised window controls how much may be sent (flow control), and slow start/ congestion avoidance limit the rate when the network is congested. The receiver uses sequence numbers to reorder segments and drop duplicates.
3. Connection termination: each side sends a FIN and the other acknowledges it (FIN, ACK, FIN, ACK), so both directions are closed cleanly.', null, '[{"point": "a) Connection-oriented: a logical connection is set up between the two ends before data are sent and released after; reliable: data arrive complete, without errors or duplicates and in order (sequence numbers, acknowledgements, retransmission, checksum) (2)", "marks": 2}, {"point": "b) Connection set-up by three-way handshake: SYN, SYN-ACK, ACK with initial sequence numbers (1)", "marks": 1}, {"point": "b) Data transfer: data split into segments with sequence numbers; receiver sends ACKs; lost/ corrupted segments retransmitted after timeout; flow control by window size, congestion control (1)", "marks": 1}, {"point": "b) Connection release: FIN, ACK in each direction (four-way) (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, ICT", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2012-part2', 2, null, null, (select id from public.specialisations where code = 'ict'), null)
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
  values ('ME', 'short_answer', 'Part II, question 3. Briefly discuss how public key encryption works. (5 marks)', 'Public key (asymmetric) encryption uses a pair of mathematically related keys for each user: a public key, which is published to everyone, and a private key, which only the owner keeps. What one key encrypts, only the other key can decrypt, and the private key cannot practically be worked out from the public key (security rests on hard mathematical problems such as factoring large numbers in RSA, or the discrete logarithm in Diffie-Hellman and elliptic-curve cryptography).
1. Confidentiality - to send a secret message to Bob, Alice encrypts it with Bob''s public key; only Bob''s private key can decrypt it, so no shared secret is needed beforehand.
2. Authentication and integrity (digital signature) - Alice makes a hash of the message and encrypts (signs) it with her private key; anyone can verify it with Alice''s public key, which proves that Alice sent it (non-repudiation) and that it was not changed.
3. Key distribution - public key encryption is slow, so in practice (e.g. TLS/ HTTPS) it is used to exchange or agree a symmetric session key (AES), which then encrypts the bulk data (hybrid encryption).
4. Trust - certificates issued by a certificate authority (public key infrastructure, PKI) bind a public key to its owner, so users know the public key really belongs to Bob.', null, '[{"point": "Each user has a key pair: a public key (published) and a private key (kept secret); mathematically related, private key cannot be worked out from the public key (1)", "marks": 1}, {"point": "Confidentiality: sender encrypts with the receiver''s public key; only the receiver''s private key decrypts (1)", "marks": 1}, {"point": "Authentication/ digital signature: sender signs (encrypts a hash) with own private key; anyone verifies with the sender''s public key - integrity and non-repudiation (1)", "marks": 1}, {"point": "Example algorithms (RSA, ECC, Diffie-Hellman for key exchange) based on hard maths problems (factoring, discrete log) (1)", "marks": 1}, {"point": "Use in practice: slow, so used to exchange a symmetric session key (hybrid, e.g. TLS); public keys bound to owners by certificates/ PKI/ CA (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, ICT", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2012-part2', 3, null, null, (select id from public.specialisations where code = 'ict'), null)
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
  values ('ME', 'short_answer', 'Part II, question 4. In programming languages:
a) What is garbage collection? (2 marks)
b) Comment on its benefits. (1.5 marks)
c) In what contexts does it arise? Give examples. (1.5 marks)', 'a) Garbage collection is automatic memory management. The language run-time system (the garbage collector) periodically finds objects in heap memory that can no longer be reached through any reference from the running program, and frees that memory so it can be reused. Common methods are reference counting, mark-and-sweep (mark all reachable objects from the roots, then sweep away the rest), copying/ compacting collectors and generational collection (young objects are collected more often).
b) Benefits: the programmer does not have to free memory by hand; it prevents memory leaks from forgotten frees, dangling pointers (using memory already freed) and double-free errors; programs are safer and simpler, so development is faster; compacting collectors also reduce fragmentation. (The cost is some CPU time, extra memory and possible pauses.)
c) It arises in languages with dynamic (heap) allocation and a managed run time: Java (JVM), C# and other .NET languages (CLR), Python, JavaScript, Go, Lisp. An object becomes garbage when no reference points to it, e.g. obj = null; when a local reference goes out of scope at the end of a method; or when a reference is reassigned (s = new String("a"); s = new String("b"); - the first string becomes garbage). In C and C++ there is no built-in collector: the programmer frees memory with free() or delete (or uses smart pointers).', null, '[{"point": "a) Automatic memory management: the run-time system finds objects/ memory no longer reachable (referenced) by the program and frees it for reuse; methods such as mark-and-sweep, reference counting, generational/ copying collectors (2)", "marks": 2}, {"point": "b) Benefits (any three, 0.5 each): no need to free memory manually; prevents memory leaks, dangling pointers and double-free errors; safer, simpler code and faster development; can compact memory (1.5)", "marks": 1.5}, {"point": "c) Contexts with examples: languages with dynamic (heap) allocation and managed run times - Java (JVM), C#/.NET (CLR), Python, JavaScript, Lisp; arises when objects lose all references (set to null, go out of scope, reassigned); contrast C/ C++ manual free/ delete (1.5)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, ICT", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2012-part2', 4, null, null, (select id from public.specialisations where code = 'ict'), null)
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
  values ('ME', 'passage', 'Case I: Micro credit/ loan database
Micro credit/ loans are small loans given for starting up or developing small and medium enterprises. Unlike traditional loans, the money to be lent can come from many money lenders. The idea is to use information technology to bring the lenders together. Borrowers are people who want to start up small businesses or people who want to develop their existing small businesses.
A small database system to manage this credit facility is to be developed, and the following information has been given for developing the database system:
i. Borrower and lender details: name and address.
ii. Loan requests from borrowers, which contain (a) information about when the loan should at the latest be granted, (b) the total amount being requested in Ngultrum and (c) the payback period.
iii. A borrower can have more than one request and more than one loan at a time, but a borrower cannot make more than one loan request on the same day.
iv. The loan is paid through an ''agent'' who has a name and an address.
v. The borrower chooses when he or she will make a payment. Every payment must be registered in the database with an amount and a date. The lenders share the repayment based on the ratio of their contribution.
vi. The borrower can make multiple repayments on the same day, but not more than one repayment per loan per day.
vii. If the loan is not repaid before the agreed deadline, a new date is agreed. The database must not delete the old deadline, but must save the history.
viii. Each lender can create a ''risk profile'' for each borrower, which is a number between 0 and 50 that gives the lender''s evaluation of the risk of lending money to that person: 0 means no risk and 50 means high risk.

1. Provide an E-R model for the information given above. State all the assumptions you make. The E-R model must capture all properties such as entity attributes, relationships, cardinalities, etc. (10 marks)', 'Assumptions: every person has a system ID; a loan is created from one granted loan request; a loan is paid out through exactly one agent; each lender''s contribution to a loan is stored so the repayments can be shared by ratio; addresses are single attributes.
Entities and attributes (keys underlined in the drawing):
- Borrower (borrower_id, name, address)
- Lender (lender_id, name, address)
- Agent (agent_id, name, address)
- LoanRequest - weak entity of Borrower (borrower_id + request_date as key; latest_grant_date, amount_requested, payback_period). The key enforces ''not more than one request per borrower per day''.
- Loan (loan_id, amount, grant_date) - derived from one LoanRequest
- Repayment - weak entity of Loan (loan_id + repayment_date as key; amount). The key enforces ''one repayment per loan per day''; several loans can still be repaid on the same day.
- Deadline - weak entity of Loan (loan_id + deadline_date; agreed_on, is_current). Old deadlines are kept, giving the history.
Relationships and cardinalities:
- Borrower MAKES LoanRequest: 1 to many (a borrower may have several requests).
- LoanRequest RESULTS IN Loan: 1 to 0..1 (a request may or may not be granted).
- Lender CONTRIBUTES TO Loan: many to many, with attribute contribution_amount (used for the repayment share = contribution / total).
- Agent PAYS Loan: 1 to many (each loan through one agent).
- Loan HAS Repayment: 1 to many; Loan HAS Deadline: 1 to many.
- Lender RATES Borrower (RiskProfile): many to many, with attribute risk_score (0-50, CHECK constraint) and date.
Drawing: rectangles for entities (double rectangles for weak entities), ovals for attributes, diamonds for relationships with 1/ N/ M labels (or crow''s-foot notation).', null, '[{"point": "Entities with keys and attributes: Borrower, Lender, Agent (id, name, address); LoanRequest (borrower, request date, latest grant date, amount, payback period); Loan; Repayment (date, amount); Deadline history (2-3)", "marks": 3}, {"point": "Relationships with cardinalities: Borrower 1:N LoanRequest; LoanRequest 1:0..1 Loan (or request becomes loan); Lender M:N Loan via Contribution (amount/ share); Agent 1:N Loan (pays out); Loan 1:N Repayment; Loan 1:N Deadline; Lender M:N Borrower via RiskProfile (score 0-50) (4)", "marks": 4}, {"point": "Constraints shown: weak entities/ composite keys - request key (borrower_id, request_date), repayment key (loan_id, repayment_date), deadline history kept (agreed date, set on); risk score CHECK 0-50 (2)", "marks": 2}, {"point": "Assumptions stated clearly (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, ICT", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2012-case1', 1, null, null, (select id from public.specialisations where code = 'ict'), null)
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
  values ('ME', 'passage', 'Case I: Micro credit/ loan database
Micro credit/ loans are small loans given for starting up or developing small and medium enterprises. Unlike traditional loans, the money to be lent can come from many money lenders. The idea is to use information technology to bring the lenders together. Borrowers are people who want to start up small businesses or people who want to develop their existing small businesses.
A small database system to manage this credit facility is to be developed, and the following information has been given for developing the database system:
i. Borrower and lender details: name and address.
ii. Loan requests from borrowers, which contain (a) information about when the loan should at the latest be granted, (b) the total amount being requested in Ngultrum and (c) the payback period.
iii. A borrower can have more than one request and more than one loan at a time, but a borrower cannot make more than one loan request on the same day.
iv. The loan is paid through an ''agent'' who has a name and an address.
v. The borrower chooses when he or she will make a payment. Every payment must be registered in the database with an amount and a date. The lenders share the repayment based on the ratio of their contribution.
vi. The borrower can make multiple repayments on the same day, but not more than one repayment per loan per day.
vii. If the loan is not repaid before the agreed deadline, a new date is agreed. The database must not delete the old deadline, but must save the history.
viii. Each lender can create a ''risk profile'' for each borrower, which is a number between 0 and 50 that gives the lender''s evaluation of the risk of lending money to that person: 0 means no risk and 50 means high risk.

2. Provide SQL statements to create at least two of the relations/ tables (make reasonable assumptions about data types), and state the relation schemas for the other relations. (10 marks)', 'CREATE TABLE Borrower (
  borrower_id INT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  address VARCHAR(200)
);
CREATE TABLE LoanRequest (
  borrower_id INT NOT NULL REFERENCES Borrower(borrower_id),
  request_date DATE NOT NULL,
  latest_grant_date DATE,
  amount_requested DECIMAL(12,2) NOT NULL CHECK (amount_requested > 0),
  payback_period_months INT,
  PRIMARY KEY (borrower_id, request_date)   -- one request per borrower per day
);
CREATE TABLE Repayment (
  loan_id INT NOT NULL REFERENCES Loan(loan_id),
  repayment_date DATE NOT NULL,
  amount DECIMAL(12,2) NOT NULL CHECK (amount > 0),
  PRIMARY KEY (loan_id, repayment_date)     -- one repayment per loan per day
);
Relation schemas for the other relations (primary keys first, FK = foreign key):
Lender(lender_id, name, address)
Agent(agent_id, name, address)
Loan(loan_id, borrower_id, request_date, agent_id, amount, grant_date) - (borrower_id, request_date) FK to LoanRequest; agent_id FK to Agent
Contribution(lender_id, loan_id, contribution_amount) - both FKs
Deadline(loan_id, deadline_date, agreed_on, is_current) - loan_id FK
RiskProfile(lender_id, borrower_id, risk_score, assessed_on) - FKs; CHECK (risk_score BETWEEN 0 AND 50)', null, '[{"point": "Two correct CREATE TABLE statements with suitable data types, PRIMARY KEYs and FOREIGN KEYs (e.g. Borrower and LoanRequest/ Repayment) (3 each) (6)", "marks": 6}, {"point": "Constraints shown: NOT NULL, composite primary key enforcing one request/ repayment per day, CHECK on amounts or risk score 0-50 (1)", "marks": 1}, {"point": "Relation schemas for the remaining relations with keys and foreign keys (3)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, ICT", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2012-case1', 2, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I: Micro credit/ loan database
Micro credit/ loans are small loans given for starting up or developing small and medium enterprises. Unlike traditional loans, the money to be lent can come from many money lenders. The idea is to use information technology to bring the lenders together. Borrowers are people who want to start up small businesses or people who want to develop their existing small businesses.
A small database system to manage this credit facility is to be developed, and the following information has been given for developing the database system:
i. Borrower and lender details: name and address.
ii. Loan requests from borrowers, which contain (a) information about when the loan should at the latest be granted, (b) the total amount being requested in Ngultrum and (c) the payback period.
iii. A borrower can have more than one request and more than one loan at a time, but a borrower cannot make more than one loan request on the same day.
iv. The loan is paid through an ''agent'' who has a name and an address.
v. The borrower chooses when he or she will make a payment. Every payment must be registered in the database with an amount and a date. The lenders share the repayment based on the ratio of their contribution.
vi. The borrower can make multiple repayments on the same day, but not more than one repayment per loan per day.
vii. If the loan is not repaid before the agreed deadline, a new date is agreed. The database must not delete the old deadline, but must save the history.
viii. Each lender can create a ''risk profile'' for each borrower, which is a number between 0 and 50 that gives the lender''s evaluation of the risk of lending money to that person: 0 means no risk and 50 means high risk.

3. The following relation schema/ table is used to store data on the repayments on loans:
Repayment(borrower_id, name, address, loanamount, requestdate, repayment_date, request_amount)
(i) State a candidate key for the Repayment table. (5 marks)
(ii) Normalise the Repayment table to BCNF. (5 marks) (10 marks)', '(i) Functional dependencies (from the rules in the case):
- borrower_id -> name, address
- (borrower_id, requestdate) -> loanamount, request_amount, because a borrower makes at most one request per day, so the borrower and the request date identify a request/ loan.
- A loan has at most one repayment per day, so (borrower_id, requestdate, repayment_date) identifies one repayment row.
Candidate key: (borrower_id, requestdate, repayment_date). Note: the printed table has no column for the amount repaid; a repayment_amount column is assumed to depend on this whole key (alternatively request_amount may have been meant as that amount).
(ii) The table is not in BCNF (not even 2NF): borrower_id and (borrower_id, requestdate) are determinants that are not superkeys, so name and address are repeated for every repayment, and loan data for every repayment of the loan (update, insert and delete anomalies).
Decomposition:
Borrower(borrower_id, name, address) - key borrower_id
LoanRequest(borrower_id, requestdate, loanamount, request_amount) - key (borrower_id, requestdate); borrower_id FK to Borrower
Repayment(borrower_id, requestdate, repayment_date, repayment_amount) - key (borrower_id, requestdate, repayment_date); (borrower_id, requestdate) FK to LoanRequest
In each table every determinant is a candidate key, so all three are in BCNF; the decomposition is lossless (joined on the shared keys) and preserves the dependencies.', null, '[{"point": "(i) Functional dependencies identified: borrower_id -> name, address; (borrower_id, requestdate) -> loanamount, request_amount (one request per borrower per day) (2)", "marks": 2}, {"point": "(i) Candidate key (borrower_id, requestdate, repayment_date), with reason: one repayment per loan per day identifies a row (3)", "marks": 3}, {"point": "(ii) Not in 2NF/ BCNF: partial dependencies on part of the key (determinants not superkeys) (1)", "marks": 1}, {"point": "(ii) BCNF decomposition: Borrower(borrower_id, name, address); LoanRequest(borrower_id, requestdate, loanamount, request_amount); Repayment(borrower_id, requestdate, repayment_date, amount repaid) with keys and FKs; lossless (4)", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, ICT", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2012-case1', 3, null, null, (select id from public.specialisations where code = 'ict'), null)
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
  values ('ME', 'passage', 'Case I: Micro credit/ loan database
Micro credit/ loans are small loans given for starting up or developing small and medium enterprises. Unlike traditional loans, the money to be lent can come from many money lenders. The idea is to use information technology to bring the lenders together. Borrowers are people who want to start up small businesses or people who want to develop their existing small businesses.
A small database system to manage this credit facility is to be developed, and the following information has been given for developing the database system:
i. Borrower and lender details: name and address.
ii. Loan requests from borrowers, which contain (a) information about when the loan should at the latest be granted, (b) the total amount being requested in Ngultrum and (c) the payback period.
iii. A borrower can have more than one request and more than one loan at a time, but a borrower cannot make more than one loan request on the same day.
iv. The loan is paid through an ''agent'' who has a name and an address.
v. The borrower chooses when he or she will make a payment. Every payment must be registered in the database with an amount and a date. The lenders share the repayment based on the ratio of their contribution.
vi. The borrower can make multiple repayments on the same day, but not more than one repayment per loan per day.
vii. If the loan is not repaid before the agreed deadline, a new date is agreed. The database must not delete the old deadline, but must save the history.
viii. Each lender can create a ''risk profile'' for each borrower, which is a number between 0 and 50 that gives the lender''s evaluation of the risk of lending money to that person: 0 means no risk and 50 means high risk.

4. Write SQL statements for the following:
(i) Return all the tuples with information on repayments from the borrower with borrower_id equal to 82, where the lent amount exceeds Nu. 1500. (5 marks)
(ii) Find the total repayment amount for each address. (5 marks) (10 marks)', '(i) On the table as given:
SELECT *
FROM Repayment
WHERE borrower_id = 82
  AND loanamount > 1500;
(On the normalised tables: SELECT r.* FROM Repayment r JOIN LoanRequest l ON r.borrower_id = l.borrower_id AND r.requestdate = l.requestdate WHERE r.borrower_id = 82 AND l.loanamount > 1500;)
(ii) Assuming the amount repaid is held in repayment_amount:
SELECT address, SUM(repayment_amount) AS total_repaid
FROM Repayment
GROUP BY address;
(On the normalised tables: SELECT b.address, SUM(r.repayment_amount) AS total_repaid FROM Borrower b JOIN Repayment r ON r.borrower_id = b.borrower_id GROUP BY b.address;)', null, '[{"point": "(i) SELECT * FROM Repayment with WHERE borrower_id = 82 AND loanamount > 1500 (or the equivalent join on the normalised tables) (5)", "marks": 5}, {"point": "(ii) SELECT address, SUM(amount repaid) ... GROUP BY address (join Borrower and Repayment if normalised) (5)", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, ICT", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2012-case1', 4, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I: Micro credit/ loan database
Micro credit/ loans are small loans given for starting up or developing small and medium enterprises. Unlike traditional loans, the money to be lent can come from many money lenders. The idea is to use information technology to bring the lenders together. Borrowers are people who want to start up small businesses or people who want to develop their existing small businesses.
A small database system to manage this credit facility is to be developed, and the following information has been given for developing the database system:
i. Borrower and lender details: name and address.
ii. Loan requests from borrowers, which contain (a) information about when the loan should at the latest be granted, (b) the total amount being requested in Ngultrum and (c) the payback period.
iii. A borrower can have more than one request and more than one loan at a time, but a borrower cannot make more than one loan request on the same day.
iv. The loan is paid through an ''agent'' who has a name and an address.
v. The borrower chooses when he or she will make a payment. Every payment must be registered in the database with an amount and a date. The lenders share the repayment based on the ratio of their contribution.
vi. The borrower can make multiple repayments on the same day, but not more than one repayment per loan per day.
vii. If the loan is not repaid before the agreed deadline, a new date is agreed. The database must not delete the old deadline, but must save the history.
viii. Each lender can create a ''risk profile'' for each borrower, which is a number between 0 and 50 that gives the lender''s evaluation of the risk of lending money to that person: 0 means no risk and 50 means high risk.

5. What do you mean by a referential integrity constraint in databases? What are some advantages of enforcing referential integrity constraints in a database implementation? If you were to use an RDBMS, which solution would you choose to implement the loan database? State your reasons. (10 marks)', 'Referential integrity is a rule that keeps relationships between tables consistent: every foreign key value must match an existing primary key value in the table it refers to (or be NULL if allowed). For example, every Repayment.loan_id must be the ID of an existing Loan, and every LoanRequest.borrower_id must belong to an existing Borrower. The DBMS refuses an insert or update that would break this, and controls deletes of referenced rows (RESTRICT, CASCADE or SET NULL).
Advantages of enforcing it:
1. No orphan records - e.g. no repayment for a loan that does not exist.
2. Data accuracy and consistency across tables, so reports (totals per lender, risk) are correct.
3. Rules are enforced once, centrally by the DBMS, rather than in every application program; fewer programming errors.
4. Controlled cascading - deleting or changing a key is handled in a defined way; the deadline history cannot be lost accidentally.
5. It documents the relationships and helps the query optimiser.
Choice of RDBMS: for this small micro-credit database, an open-source RDBMS such as PostgreSQL (or MySQL with the InnoDB engine) is a good choice because:
- no licence cost, which suits a small lending scheme;
- full support for foreign keys, CHECK constraints (risk score 0-50) and ACID transactions, needed for money records;
- reliable, secure (user roles, encryption), with good backup and replication tools;
- runs on Linux or Windows, scales well if the scheme grows, and skills and community support are widely available.
(Oracle or Microsoft SQL Server are also acceptable if the organisation already has licences and support, with reasons.)', null, '[{"point": "Definition: a foreign key value must match an existing primary key value in the referenced table (or be NULL); example Repayment.loan_id -> Loan (3)", "marks": 3}, {"point": "Advantages (any three): no orphan records; consistent, accurate data; DBMS enforces rules centrally instead of each program; controlled cascading updates/ deletes (ON DELETE RESTRICT/ CASCADE); documents relationships, helps the optimiser (3)", "marks": 3}, {"point": "Choice of RDBMS named (e.g. MySQL, PostgreSQL, SQL Server, Oracle) (1)", "marks": 1}, {"point": "Reasons: cost/ licence, size of system, ACID transactions, foreign key support, security, backup, support/ skills available in Bhutan, platform (3)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, ICT", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2012-case1', 5, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C1Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II: Online G2C services from community centres
NewBytes is a private IT and business solutions firm with more than 100 employees. In a bid to modernise and automate public service delivery, the firm has recently been awarded the work of providing online Government to Citizen (G2C) services from the community centres (CCs) established in each of the Gewogs throughout the country by the Ministry of Science and Technology. The online systems for the public services are hosted in the respective government agencies in Thimphu and are owned by the agencies. NewBytes will deliver the services to the general public on behalf of the agencies through the CCs. These CCs will serve as a one-stop shop for any kind of Government to Citizen service, and are equipped with computers, printers, fax, telephone, digital camera, etc.
Every government agency delivering public services has its own data centre/ server located in its own premises. All these government agencies hosting the online systems are connected to a Wide Area Network (WAN) backbone. The 205 CCs are not connected to the WAN. In the interim period, the CCs will have to be connected to the agency data centres/ servers via the Internet or any other feasible connectivity facility to access the online systems for the different G2C services from the agencies in Thimphu. However, the WAN will be extended to all the Gewogs in 12 months'' time, which will enable the CCs to also use the WAN infrastructure.
NewBytes plans to deliver all the services efficiently from all the 205 CCs with speed, quality and customer friendliness. Every CC will have at least one operator.
A central control unit will be set up at the firm''s head office in Thimphu to monitor the connectivity status of every CC in real time. The control unit will also have features to check the status of the agency systems.
NewBytes has also been told by the Ministry to prepare a long-term plan to gradually centralise all the data centres into a state-of-the-art data centre.
The firm also plans to have a website to share information with the public on any new developments regarding its businesses. All the employees of the firm will have a company e-mail address with the newly registered newbytes.com.bt domain.
You have been recruited as the IT manager of NewBytes and assigned the task of developing a clear and concise proposal for the project. You have been told that you will be supported by a dedicated team of young IT professionals.

1. Prepare a clear work plan that will guide you and your project team for the next 6 months. The work plan must clearly show the outputs you intend to achieve at the end of six months. These outputs must be supported by activities. (10 marks)', 'Work plan, NewBytes G2C service delivery project (months 1-6):
Output 1 - Project set up and requirements known (month 1): form the team and assign roles; meet the Ministry and each agency to list the G2C services, their systems and access needs; sign service level agreements (SLAs); survey all 205 CCs (power, equipment, available Internet/ mobile coverage).
Output 2 - Interim connectivity for all 205 CCs (months 1-4): choose ISPs (leased line/ broadband/ 3G-4G) per Gewog; buy and configure routers/ firewalls with site-to-site VPN; agree VPN/ firewall access with each agency data centre; pilot in 10 CCs (month 2), then roll out in phases (months 3-4).
Output 3 - Trained CC operators and service procedures (months 2-5): write standard operating procedures and a citizen charter for each service; train at least one operator per CC (regional trainings); set up a helpdesk.
Output 4 - Central control unit operational (months 2-4): set up monitoring servers and software (e.g. Zabbix/ Nagios), dashboards, alerting by SMS/ e-mail; staff rosters.
Output 5 - Company website and e-mail (month 1-2): DNS for newbytes.com.bt, hosted website, e-mail accounts for all employees.
Output 6 - Long-term data centre plan drafted (months 4-6): study the existing agency server rooms, options (Thimphu TechPark/ government data centre, cloud), costs; submit the draft to the Ministry.
Output 7 - Services launched and reviewed (months 5-6): launch at all CCs, collect user feedback and performance data, report to the Ministry.
For each activity the plan shows the timeline (Gantt chart), the person responsible, budget/ resources and indicators (e.g. % of CCs connected, number of services delivered, uptime).', null, '[{"point": "Plan laid out as a table/ Gantt chart: outputs, activities, timeline (months 1-6), responsible person, resources/ budget, indicators (2)", "marks": 2}, {"point": "Realistic outputs with supporting activities (any four, 2 each): needs assessment and connectivity survey of 205 CCs; interim connectivity (Internet/ VPN) to all CCs; CC operators trained and service procedures/ SLAs agreed with agencies; central control/ monitoring unit operational; company website and e-mail on newbytes.com.bt live; draft long-term data centre plan; services launched/ pilot and evaluated (8)", "marks": 8}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, ICT", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2012-case2', 1, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II: Online G2C services from community centres
NewBytes is a private IT and business solutions firm with more than 100 employees. In a bid to modernise and automate public service delivery, the firm has recently been awarded the work of providing online Government to Citizen (G2C) services from the community centres (CCs) established in each of the Gewogs throughout the country by the Ministry of Science and Technology. The online systems for the public services are hosted in the respective government agencies in Thimphu and are owned by the agencies. NewBytes will deliver the services to the general public on behalf of the agencies through the CCs. These CCs will serve as a one-stop shop for any kind of Government to Citizen service, and are equipped with computers, printers, fax, telephone, digital camera, etc.
Every government agency delivering public services has its own data centre/ server located in its own premises. All these government agencies hosting the online systems are connected to a Wide Area Network (WAN) backbone. The 205 CCs are not connected to the WAN. In the interim period, the CCs will have to be connected to the agency data centres/ servers via the Internet or any other feasible connectivity facility to access the online systems for the different G2C services from the agencies in Thimphu. However, the WAN will be extended to all the Gewogs in 12 months'' time, which will enable the CCs to also use the WAN infrastructure.
NewBytes plans to deliver all the services efficiently from all the 205 CCs with speed, quality and customer friendliness. Every CC will have at least one operator.
A central control unit will be set up at the firm''s head office in Thimphu to monitor the connectivity status of every CC in real time. The control unit will also have features to check the status of the agency systems.
NewBytes has also been told by the Ministry to prepare a long-term plan to gradually centralise all the data centres into a state-of-the-art data centre.
The firm also plans to have a website to share information with the public on any new developments regarding its businesses. All the employees of the firm will have a company e-mail address with the newly registered newbytes.com.bt domain.
You have been recruited as the IT manager of NewBytes and assigned the task of developing a clear and concise proposal for the project. You have been told that you will be supported by a dedicated team of young IT professionals.

2. How would you plan to connect all the 205 CCs to the different government agency data centres/ servers in the interim period, before the WAN extension reaches the Gewogs? How will your connectivity set-up change after the WAN is extended to the Gewogs? Explain with the help of diagrams for both cases. (10 marks)', 'Interim set-up (before the WAN reaches the Gewogs):
- Each CC LAN (PCs, printer) connects to a small router/ firewall with an Internet link from the best available ISP: broadband/ ADSL or a leased line where available, 3G/ 4G mobile data in other Gewogs, and VSAT for the most remote ones.
- Because the agency systems are on the closed government WAN, each CC router builds an encrypted site-to-site IPsec VPN tunnel over the Internet to a VPN concentrator (hub) - either at NewBytes'' Thimphu office or at a government Internet gateway - which is connected to the government WAN. The agencies allow access only from the VPN address range, and the G2C systems are used over HTTPS. (Hub-and-spoke design; publicly exposed systems can also be used directly over HTTPS.)
Diagram 1: CC PCs - switch - CC router/ firewall - ISP/ Internet - IPsec VPN tunnel - VPN concentrator/ firewall (Thimphu hub) - government WAN backbone - agency data centres/ servers; central monitoring unit attached at the hub.
After the WAN is extended:
- Each CC router is connected directly to the government WAN (fibre/ MPLS link at the Gewog), so the CC becomes a node of the WAN; traffic to the agency data centres travels over the private WAN, faster and more reliable, and the VPN over the Internet is no longer needed for normal use.
- The Internet/ mobile link is kept as a backup path (failover, still with VPN), and routing/ VLANs and firewall rules separate CC traffic.
Diagram 2: CC PCs - switch - CC router - government WAN backbone - agency data centres; backup Internet link with VPN shown dashed; monitoring unit connected to the WAN.', null, '[{"point": "Interim: CCs connect to the Internet (ADSL/ broadband, leased line, 3G/ 4G mobile, VSAT for remote Gewogs) through a router/ firewall (2)", "marks": 2}, {"point": "Interim security: site-to-site IPsec VPN (or SSL VPN) from each CC to a VPN concentrator at the agency/ NewBytes hub, which links to the government WAN; only HTTPS access to the G2C systems (2)", "marks": 2}, {"point": "After WAN: CCs join the government WAN directly (MPLS/ fibre) as WAN nodes; traffic stays on the private WAN, routing/ VLANs, Internet kept only as backup (2)", "marks": 2}, {"point": "Two labelled diagrams (CC LAN - router - Internet/ VPN - hub - WAN - agency data centres; then CC - WAN - agency data centres, with backup link and monitoring) (4)", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, ICT", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2012-case2', 2, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II: Online G2C services from community centres
NewBytes is a private IT and business solutions firm with more than 100 employees. In a bid to modernise and automate public service delivery, the firm has recently been awarded the work of providing online Government to Citizen (G2C) services from the community centres (CCs) established in each of the Gewogs throughout the country by the Ministry of Science and Technology. The online systems for the public services are hosted in the respective government agencies in Thimphu and are owned by the agencies. NewBytes will deliver the services to the general public on behalf of the agencies through the CCs. These CCs will serve as a one-stop shop for any kind of Government to Citizen service, and are equipped with computers, printers, fax, telephone, digital camera, etc.
Every government agency delivering public services has its own data centre/ server located in its own premises. All these government agencies hosting the online systems are connected to a Wide Area Network (WAN) backbone. The 205 CCs are not connected to the WAN. In the interim period, the CCs will have to be connected to the agency data centres/ servers via the Internet or any other feasible connectivity facility to access the online systems for the different G2C services from the agencies in Thimphu. However, the WAN will be extended to all the Gewogs in 12 months'' time, which will enable the CCs to also use the WAN infrastructure.
NewBytes plans to deliver all the services efficiently from all the 205 CCs with speed, quality and customer friendliness. Every CC will have at least one operator.
A central control unit will be set up at the firm''s head office in Thimphu to monitor the connectivity status of every CC in real time. The control unit will also have features to check the status of the agency systems.
NewBytes has also been told by the Ministry to prepare a long-term plan to gradually centralise all the data centres into a state-of-the-art data centre.
The firm also plans to have a website to share information with the public on any new developments regarding its businesses. All the employees of the firm will have a company e-mail address with the newly registered newbytes.com.bt domain.
You have been recruited as the IT manager of NewBytes and assigned the task of developing a clear and concise proposal for the project. You have been told that you will be supported by a dedicated team of young IT professionals.

3. The long-term plan of the Ministry is to set up a common data centre for all the services. Provide clear strategies and options to the Ministry on how this could be achieved. Do we have any data centre establishment in the country? (10 marks)', 'Strategies:
1. Assessment - make an inventory of every agency''s servers, applications, data volumes, age of equipment and service needs.
2. Policy and governance - adopt a government data centre policy, standards (security, uptime tier, backup) and a lead agency to run it, with SLAs for the agencies.
3. Consolidation by virtualisation - move many applications onto fewer virtual servers and shared storage, which cuts cost, power and space.
4. Phased migration - start with less critical and newer systems, test, then move critical systems; run in parallel before switching off old server rooms.
5. Business continuity - build a disaster recovery (DR) site in another location (outside Thimphu, away from the same seismic risk) with replication and backups.
6. Security and operations - physical security, firewalls, monitoring, trained staff, and funding (government budget or development partners).
Options:
- Build a new purpose-built Tier III government data centre: full control, but high capital cost and needs skilled staff.
- Use or rent space in an existing national facility (co-location), such as the data centre at Thimphu TechPark: faster and cheaper to start.
- A government private cloud in the common data centre (infrastructure as a service for agencies) - flexible and efficient.
- Public cloud or hybrid cloud for non-sensitive systems - low capital cost, but data sovereignty and Internet dependence must be considered.
Data centres in Bhutan: at the time of the paper (2012) each agency ran its own server room, and Thimphu TechPark (Bhutan''s first IT park, ground-breaking May 2010) was being built with space for a data centre. Today the Government Data Centre (GDC), Bhutan''s first centralised government data centre, operates at Thimphu TechPark; it was launched by the Department of Information Technology and Telecom in March 2017. (Thimphu TechPark also offers commercial data-centre services.)', null, '[{"point": "Strategy steps (any four): inventory/ assessment of agency servers and applications; policy/ standards and governance; phased migration starting with less critical systems; virtualisation/ consolidation of servers; shared services (storage, backup, DR site); security, SLAs; capacity building and funding (4)", "marks": 4}, {"point": "Options with pros and cons (any two): build a new Tier III government data centre; use/ rent space in an existing national facility (Thimphu TechPark); co-location; private/ government cloud; public cloud/ hybrid; plus a disaster recovery site in another location (4)", "marks": 4}, {"point": "Bhutan: in 2012 agencies ran their own server rooms; data-centre space at Thimphu TechPark (IT park, from 2010); today the Government Data Centre (GDC) at Thimphu TechPark, launched by DITT in March 2017 (2)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, ICT", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2012-case2', 3, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II: Online G2C services from community centres
NewBytes is a private IT and business solutions firm with more than 100 employees. In a bid to modernise and automate public service delivery, the firm has recently been awarded the work of providing online Government to Citizen (G2C) services from the community centres (CCs) established in each of the Gewogs throughout the country by the Ministry of Science and Technology. The online systems for the public services are hosted in the respective government agencies in Thimphu and are owned by the agencies. NewBytes will deliver the services to the general public on behalf of the agencies through the CCs. These CCs will serve as a one-stop shop for any kind of Government to Citizen service, and are equipped with computers, printers, fax, telephone, digital camera, etc.
Every government agency delivering public services has its own data centre/ server located in its own premises. All these government agencies hosting the online systems are connected to a Wide Area Network (WAN) backbone. The 205 CCs are not connected to the WAN. In the interim period, the CCs will have to be connected to the agency data centres/ servers via the Internet or any other feasible connectivity facility to access the online systems for the different G2C services from the agencies in Thimphu. However, the WAN will be extended to all the Gewogs in 12 months'' time, which will enable the CCs to also use the WAN infrastructure.
NewBytes plans to deliver all the services efficiently from all the 205 CCs with speed, quality and customer friendliness. Every CC will have at least one operator.
A central control unit will be set up at the firm''s head office in Thimphu to monitor the connectivity status of every CC in real time. The control unit will also have features to check the status of the agency systems.
NewBytes has also been told by the Ministry to prepare a long-term plan to gradually centralise all the data centres into a state-of-the-art data centre.
The firm also plans to have a website to share information with the public on any new developments regarding its businesses. All the employees of the firm will have a company e-mail address with the newly registered newbytes.com.bt domain.
You have been recruited as the IT manager of NewBytes and assigned the task of developing a clear and concise proposal for the project. You have been told that you will be supported by a dedicated team of young IT professionals.

4. How will you set up the control unit to monitor both the CCs and the agency servers? What software and hardware facilities must be put into place to achieve this? (10 marks)', 'Set-up of the control unit:
- Place the monitoring system at the NewBytes head office, connected to the VPN hub and later to the WAN, so it can reach every CC router and every agency system.
- Configure each CC router/ firewall and agency server for monitoring (SNMP enabled, read-only community or SNMPv3; agents on servers where agencies allow; syslog to the central server).
- The monitoring server checks every few minutes: ping/ reachability and latency of all 205 CCs, link bandwidth use, VPN tunnel status, and service checks of each agency''s G2C system (HTTP/ HTTPS response, database port), plus CPU, memory and disk of servers.
- A dashboard and map show green/ red status of every CC and system; alerts go by e-mail and SMS to the duty staff; a helpdesk/ ticket system records faults and escalates to the ISP, agency or field technician; reports on uptime are produced monthly.
- Staff on shifts during service hours with clear procedures.
Software: a network monitoring system (Nagios, Zabbix, PRTG or SolarWinds); SNMP/ NetFlow collectors and a syslog server; a helpdesk/ ticketing system; remote desktop/ remote management tools for CC PCs; a database and reporting tool; SMS/ e-mail gateway; antivirus/ security tools.
Hardware: monitoring server(s) with a backup server, storage for logs; operator workstations and large wall displays; a firewall/ router and a reliable link to the WAN and VPN hub with a backup Internet link; UPS and generator; SNMP-capable managed routers at the CCs.', null, '[{"point": "Set-up: network monitoring system polling every CC router and agency server (ICMP/ ping, SNMP, agents, HTTP checks of the G2C systems) over the WAN/ VPN; dashboards/ map of 205 CCs; alerts by e-mail/ SMS; roster/ helpdesk and escalation (4)", "marks": 4}, {"point": "Software (any three): NMS such as Nagios/ Zabbix/ PRTG/ SolarWinds; SNMP, syslog server, NetFlow; ticketing/ helpdesk; remote access tools; database for logs and reports (3)", "marks": 3}, {"point": "Hardware (any three): monitoring servers (redundant), large display screens/ video wall, workstations, network link to WAN/ VPN hub, UPS/ generator, backup Internet link, SNMP-capable routers at CCs (3)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, ICT", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2012-case2', 4, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II: Online G2C services from community centres
NewBytes is a private IT and business solutions firm with more than 100 employees. In a bid to modernise and automate public service delivery, the firm has recently been awarded the work of providing online Government to Citizen (G2C) services from the community centres (CCs) established in each of the Gewogs throughout the country by the Ministry of Science and Technology. The online systems for the public services are hosted in the respective government agencies in Thimphu and are owned by the agencies. NewBytes will deliver the services to the general public on behalf of the agencies through the CCs. These CCs will serve as a one-stop shop for any kind of Government to Citizen service, and are equipped with computers, printers, fax, telephone, digital camera, etc.
Every government agency delivering public services has its own data centre/ server located in its own premises. All these government agencies hosting the online systems are connected to a Wide Area Network (WAN) backbone. The 205 CCs are not connected to the WAN. In the interim period, the CCs will have to be connected to the agency data centres/ servers via the Internet or any other feasible connectivity facility to access the online systems for the different G2C services from the agencies in Thimphu. However, the WAN will be extended to all the Gewogs in 12 months'' time, which will enable the CCs to also use the WAN infrastructure.
NewBytes plans to deliver all the services efficiently from all the 205 CCs with speed, quality and customer friendliness. Every CC will have at least one operator.
A central control unit will be set up at the firm''s head office in Thimphu to monitor the connectivity status of every CC in real time. The control unit will also have features to check the status of the agency systems.
NewBytes has also been told by the Ministry to prepare a long-term plan to gradually centralise all the data centres into a state-of-the-art data centre.
The firm also plans to have a website to share information with the public on any new developments regarding its businesses. All the employees of the firm will have a company e-mail address with the newly registered newbytes.com.bt domain.
You have been recruited as the IT manager of NewBytes and assigned the task of developing a clear and concise proposal for the project. You have been told that you will be supported by a dedicated team of young IT professionals.

5. You are also required to set up a mail server and a web server. What are the application and transport layer protocols used by these services? Briefly discuss how these protocols function. (10 marks)', 'Application layer protocols:
- E-mail: SMTP (Simple Mail Transfer Protocol, TCP port 25 between servers, 587 for clients submitting mail) sends and relays mail; POP3 (TCP 110, or 995 with TLS) or IMAP (TCP 143, or 993 with TLS) lets users read mail from their mailbox. DNS MX records for newbytes.com.bt tell other servers where to deliver mail.
- Web: HTTP (TCP port 80) and HTTPS (HTTP over TLS, TCP port 443).
Transport layer: all these use TCP, because mail and web pages must arrive complete and in order. (DNS look-ups that find the servers use UDP port 53.)
How they work:
- SMTP: the sender''s mail client connects (TCP) to its mail server and sends commands - EHLO, MAIL FROM, RCPT TO, DATA (the message), QUIT - and the server replies with numbered codes (250 OK...). The server looks up the MX record of the recipient''s domain and relays the message by SMTP to that server, which stores it in the mailbox.
- POP3 downloads the messages to the client (normally deleting them from the server); IMAP keeps them on the server and synchronises folders and read status across devices.
- HTTP: the browser resolves the name by DNS, opens a TCP connection and sends a request (e.g. GET /index.html with headers); the server returns a status line (200 OK, 404 Not Found), headers and the content. HTTP is stateless (cookies/ sessions keep state). With HTTPS a TLS handshake first authenticates the server certificate and agrees encryption keys.
- TCP: sets up a connection with a three-way handshake (SYN, SYN-ACK, ACK), numbers the bytes, acknowledges them, retransmits lost segments, controls flow with the window size, and closes with FIN/ ACK; port numbers deliver data to the right service.', null, '[{"point": "Mail: SMTP (port 25/ 587) to send and relay; POP3 (110/ 995) or IMAP (143/ 993) to retrieve; all over TCP; DNS MX record for newbytes.com.bt (3)", "marks": 3}, {"point": "Web: HTTP (port 80) and HTTPS (HTTP over TLS, port 443) over TCP; DNS lookup (UDP 53) (2)", "marks": 2}, {"point": "How they function: SMTP client-server commands (HELO/ EHLO, MAIL FROM, RCPT TO, DATA, QUIT), relay to recipient''s MX server; POP3 downloads and deletes, IMAP keeps mail on server and syncs folders (2)", "marks": 2}, {"point": "HTTP request-response: browser opens TCP connection, sends GET/ POST with headers, server returns status code and content; stateless; TLS encrypts (1)", "marks": 1}, {"point": "TCP: connection-oriented, reliable - three-way handshake, sequence numbers, acknowledgements, retransmission, ports identify the service (2)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, ICT", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2012-case2', 5, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C2Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C2Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following statements about abstract classes in Java is TRUE?', null, 'An abstract class may have constructors, fields and concrete methods (and need not have any abstract method); it cannot be instantiated, and a concrete subclass must implement every inherited abstract method.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'An abstract class can have constructors and fully implemented (concrete) methods', true, 1), ('B', 'A non-abstract subclass may leave inherited abstract methods unimplemented', false, 2), ('C', 'An object of an abstract class can be created with the new keyword', false, 3), ('D', 'An abstract class must contain at least one abstract method', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
commit;

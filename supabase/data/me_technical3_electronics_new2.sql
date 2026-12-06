-- ME Paper III (Technical, Electronics and Communication Engineering): new questions, batch 2: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'electronics-and-communication-engineering', 'Electronics and Communication Engineering' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'electronics-communication-engineering') is null then raise exception 'unknown specialisation electronics-communication-engineering'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A telephone-grade channel has a bandwidth of 3100 Hz and a signal-to-noise ratio of 30 dB.

a) State the Shannon-Hartley capacity theorem. (1 mark)', 'a) The Shannon-Hartley theorem states that the highest rate at which information can be sent with an arbitrarily small error probability over a channel with bandwidth B hertz and signal-to-noise power ratio S/N is C = B log2(1 + S/N) bit/s.', null, '[{"point": "C = B log2(1 + S/N): the maximum error-free bit rate for bandwidth B and signal-to-noise power ratio S/N (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-electnew2-ns1', 1, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'NS1a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A telephone-grade channel has a bandwidth of 3100 Hz and a signal-to-noise ratio of 30 dB.

b) Calculate the channel capacity. (2 marks)', 'b) A signal-to-noise ratio of 30 dB is a power ratio of 10^3 = 1000. C = 3100 x log2(1001) = 3100 x 9.967 = 30,898 bit/s, about 30.9 kbit/s.', null, '[{"point": "S/N = 10^(30/10) = 1000; C = 3100 x log2(1001) = 30,898 bit/s (about 30.9 kbit/s) (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-electnew2-ns1', 2, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'NS1b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A telephone-grade channel has a bandwidth of 3100 Hz and a signal-to-noise ratio of 30 dB.

c) Find the Nyquist rate for a noiseless binary channel of the same bandwidth and the number of signal levels that would be needed to reach the capacity. (2 marks)', 'c) For a noiseless channel with two levels the Nyquist limit is 2B = 6,200 bit/s. A multilevel signal with M levels carries 2B log2(M) bit/s, so reaching the capacity needs log2(M) = 4.98, i.e. M = about 32 levels. In practice noise limits how many levels can be distinguished, which is why the capacity is lower than an unlimited number of levels would suggest.', null, '[{"point": "Nyquist (noiseless, binary): 2B = 6,200 bit/s; levels M from 2B log2 M = C: M = 2^(30,898/6,200) = about 32 levels (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-electnew2-ns1', 3, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'NS1c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS1c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A first-order passive RC low-pass filter is to have a cut-off frequency of 1000 Hz.

a) Write the cut-off frequency formula and find R if C = 100 nF. (2 marks)', 'a) fc = 1 / (2 pi R C), so R = 1 / (2 pi x 1000 x 100 x 10^-9) = 1,592 ohm, about 1.6 kohm (a standard 1.5 kohm gives fc = 1.06 kHz).', null, '[{"point": "fc = 1/(2 pi R C); R = 1/(2 pi x 1000 x 100 x 10^-9) = 1.59 kohm (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-electnew2-ns2', 1, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'NS2a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A first-order passive RC low-pass filter is to have a cut-off frequency of 1000 Hz.

b) Calculate the attenuation (in dB) at 10 kHz. (2 marks)', 'b) The gain of the filter is |H| = 1 / sqrt(1 + (f/fc)^2). At 10 kHz, f/fc = 10, so |H| = 1 / sqrt(101) = 0.0995, which is 20 log10(0.0995) = -20.0 dB.', null, '[{"point": "|H| = 1/sqrt(1 + (f/fc)^2) = 1/sqrt(101) = 0.0995; 20 log10 = -20.0 dB (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-electnew2-ns2', 2, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'NS2b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A first-order passive RC low-pass filter is to have a cut-off frequency of 1000 Hz.

c) State the roll-off rate. (1 mark)', 'c) Above the cut-off the output falls at 20 dB per decade of frequency (6 dB per octave), as shown by the answer to part (b): one decade above fc gives about -20 dB.', null, '[{"point": "20 dB per decade (6 dB per octave) above the cut-off frequency (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-electnew2-ns2', 3, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'NS2c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS2c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'An optical fibre link of length 20 km uses a transmitter of -3 dBm, fibre attenuation 0.35 dB/km, 2 connectors of 0.5 dB each, and a receiver with a sensitivity of -28 dBm.

a) Calculate the total link loss and the received power. (2.5 marks)', 'a) Fibre loss = 20 km x 0.35 dB/km = 7.0 dB. Connector loss = 2 x 0.5 = 1.0 dB. The total link loss is 8.0 dB, so the received power is -3 dBm - 8.0 dB = -11 dBm.', null, '[{"point": "Fibre loss = 20 x 0.35 = 7.0 dB; connectors = 2 x 0.5 = 1.0 dB; total = 8.0 dB; received power = -3 - 8 = -11 dBm (2.5 marks)", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-electnew2-ns3', 1, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'NS3a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS3a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'An optical fibre link of length 20 km uses a transmitter of -3 dBm, fibre attenuation 0.35 dB/km, 2 connectors of 0.5 dB each, and a receiver with a sensitivity of -28 dBm.

b) Find the power margin. (1 mark)', 'b) The power margin is the received power minus the receiver sensitivity: -11 - (-28) = 17 dB. This margin must cover ageing, splices added for repairs, temperature and bending losses (a margin of 3 to 6 dB is usually kept), so the link is comfortable.', null, '[{"point": "Margin = received power - receiver sensitivity = -11 - (-28) = 17 dB (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-electnew2-ns3', 2, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'NS3b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS3b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'An optical fibre link of length 20 km uses a transmitter of -3 dBm, fibre attenuation 0.35 dB/km, 2 connectors of 0.5 dB each, and a receiver with a sensitivity of -28 dBm.

c) State two ways to extend the link distance. (1.5 marks)', 'c) The link can be extended by using a longer wavelength with lower attenuation (1550 nm instead of 1310 nm), more transmit power, a more sensitive receiver (an avalanche photodiode), fewer connectors and splices, single-mode fibre, or optical amplifiers or repeaters along the route.', null, '[{"point": "Use a laser at 1550 nm (lower loss), higher transmit power, a more sensitive receiver (APD), fewer splices/ connectors, optical amplifier (EDFA) or repeater, single-mode fibre (1.5 marks)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-electnew2-ns3', 3, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'NS3c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS3c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS3c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A mobile base station transmits 30 dBm at 900 MHz using an antenna of 2 dBi gain; the receiving antenna has a gain of 12 dBi and is 5 km away in free space.

a) Write the free-space path loss formula for f in MHz and d in km. (1 mark)', 'a) Free-space path loss in decibels is FSPL = 32.44 + 20 log10(d) + 20 log10(f), with d in kilometres and f in megahertz.', null, '[{"point": "FSPL (dB) = 32.44 + 20 log10(d km) + 20 log10(f MHz) (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-electnew2-ns4', 1, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'NS4a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS4a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A mobile base station transmits 30 dBm at 900 MHz using an antenna of 2 dBi gain; the receiving antenna has a gain of 12 dBi and is 5 km away in free space.

b) Calculate the path loss. (2 marks)', 'b) FSPL = 32.44 + 20 log10(5) + 20 log10(900) = 32.44 + 13.98 + 59.08 = 105.5 dB.', null, '[{"point": "FSPL = 32.44 + 20 log10(5) + 20 log10(900) = 32.44 + 13.98 + 59.08 = 105.5 dB (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-electnew2-ns4', 2, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'NS4b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS4b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A mobile base station transmits 30 dBm at 900 MHz using an antenna of 2 dBi gain; the receiving antenna has a gain of 12 dBi and is 5 km away in free space.

c) Calculate the received power in dBm and in watts. (2 marks)', 'c) Prx = Ptx + Gtx + Grx - FSPL = 30 + 2 + 12 - 105.5 = -61.5 dBm. In watts, 10^(-61.5/10) mW = 7.07e-07 mW = 7.07e-10 W. Real mountain links also have diffraction, rain and obstruction losses on top of the free-space value.', null, '[{"point": "Prx = 30 + 2 + 12 - 105.5 = -61.5 dBm = 7.07e-10 W (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-electnew2-ns4', 3, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'NS4c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS4c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS4c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS4c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Simplify the Boolean function F(A, B, C, D) = sum of minterms (0, 1, 2, 5, 8, 9, 10).

a) Draw the Karnaugh map and mark the groups. (2 marks)', 'a) Draw a 4 x 4 map with AB on the rows (00, 01, 11, 10) and CD on the columns (00, 01, 11, 10). Ones lie at m0 (0000), m1 (0001), m2 (0010), m5 (0101), m8 (1000), m9 (1001) and m10 (1010). The four corner-and-edge cells m0, m1, m8, m9 (B = 0, C = 0) make one group of four; the cells m0, m2, m8, m10 (B = 0, D = 0) make a second group of four (wrapping round the corners); the remaining one, m5, is paired with m1 (A = 0, C = 0, D = 1) in a group of two.', null, '[{"point": "4-variable K-map with ones at m0, m1, m2, m5, m8, m9, m10; groups: B''C'' (m0, m1, m8, m9), B''D'' (m0, m2, m8, m10), A''C''D (m1, m5) (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-electnew2-ns5', 1, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'NS5a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS5a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS5a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS5a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Simplify the Boolean function F(A, B, C, D) = sum of minterms (0, 1, 2, 5, 8, 9, 10).

b) Write the minimal sum-of-products expression. (2 marks)', 'b) F = B''C'' + B''D'' + A''C''D. (Check: the expression is 1 exactly for the minterms 0, 1, 2, 5, 8, 9 and 10.)', null, '[{"point": "F = B''C'' + B''D'' + A''C''D (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-electnew2-ns5', 2, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'NS5b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS5b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS5b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS5b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Simplify the Boolean function F(A, B, C, D) = sum of minterms (0, 1, 2, 5, 8, 9, 10).

c) State the advantage of implementing it with NAND gates only. (1 mark)', 'c) Any sum-of-products can be built with two levels of NAND gates (NAND-NAND), so only one type of gate is needed, which reduces the number of ICs and cost and makes wiring simpler.', null, '[{"point": "NAND is a universal gate: the two-level sum of products becomes NAND-NAND using one type of gate, simplifying fabrication and stocking, lower cost, fewer ICs (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-electnew2-ns5', 3, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'NS5c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS5c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'An 8051 microcontroller with a 12 MHz crystal is to generate a delay of 1 ms using Timer 0 in mode 1 (16-bit timer).

a) Find the machine cycle time. (1 mark)', 'a) The 8051 takes 12 oscillator cycles for one machine cycle, so with a 12 MHz crystal the machine cycle is 12 / 12 MHz = 1 microsecond.', null, '[{"point": "Machine cycle = 12 / 12 MHz = 1 microsecond (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-electnew2-ns6', 1, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'NS6a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS6a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'An 8051 microcontroller with a 12 MHz crystal is to generate a delay of 1 ms using Timer 0 in mode 1 (16-bit timer).

b) Calculate the initial value to load in TH0 and TL0. (3 marks)', 'b) A delay of 1 ms needs 1000 machine cycles, so the timer must count 1000 pulses before overflowing. In mode 1 the timer overflows after 65536 counts, so the initial value is 65536 - 1000 = 64536 = 0xFC18. Load TH0 = 0xFC and TL0 = 0x18, then set TR0.', null, '[{"point": "Count = 1 ms / 1 us = 1000; initial value = 65536 - 1000 = 64536 = 0xFC18, so TH0 = 0xFC and TL0 = 0x18 (3 marks)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-electnew2-ns6', 2, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'NS6b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS6b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS6b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS6b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'An 8051 microcontroller with a 12 MHz crystal is to generate a delay of 1 ms using Timer 0 in mode 1 (16-bit timer).

c) State what happens when the timer overflows. (1 mark)', 'c) After 1000 counts the timer rolls over from 0xFFFF to 0x0000 and sets the overflow flag TF0 (if the Timer 0 interrupt is enabled, an interrupt is generated). The program clears TF0, stops the timer and reloads TH0 and TL0 before the next delay.', null, '[{"point": "The timer rolls over from 0xFFFF to 0000 and sets the TF0 flag (and generates an interrupt if enabled); software or ISR must stop or reload the timer (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-electnew2-ns6', 3, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'NS6c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS6c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A carrier is frequency modulated by a 15 kHz sinusoid with a peak frequency deviation of 75 kHz (as in FM broadcasting).

a) Find the modulation index. (1 mark)', 'a) The modulation index is the ratio of the peak frequency deviation to the modulating frequency: 75 kHz / 15 kHz = 5.', null, '[{"point": "Modulation index = peak deviation / modulating frequency = 75/15 = 5 (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-electnew2-ns7', 1, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'NS7a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS7a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A carrier is frequency modulated by a 15 kHz sinusoid with a peak frequency deviation of 75 kHz (as in FM broadcasting).

b) Use Carson''s rule to find the bandwidth. (2 marks)', 'b) Carson''s rule gives the approximate bandwidth as B = 2 (delta f + fm) = 2 (75 + 15) kHz = 180 kHz, which is why FM broadcast stations are spaced 200 kHz apart.', null, '[{"point": "Carson''s rule: B = 2 (deviation + highest modulating frequency) = 2 (75 + 15) = 180 kHz (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-electnew2-ns7', 2, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'NS7b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS7b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS7b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS7b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A carrier is frequency modulated by a 15 kHz sinusoid with a peak frequency deviation of 75 kHz (as in FM broadcasting).

c) State two advantages of FM over AM. (2 marks)', 'c) FM is less affected by noise and interference than AM because the information is in the frequency, and amplitude variations are removed by a limiter in the receiver; the transmitted power is constant, so efficient non-linear (class C) amplifiers can be used; and the capture effect lets the stronger of two stations on the same channel dominate, with good audio quality. The price is a much larger bandwidth.', null, '[{"point": "Better noise immunity (amplitude noise removed by limiter), constant transmitted power/ efficient class C amplifiers, capture effect, better fidelity (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-electnew2-ns7', 3, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'NS7c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS7c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS7c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS7c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A Zener diode regulator has a 5.1 V Zener diode and is fed from an unregulated supply of 10 V to 14 V. The load current ranges from 0 to 20 mA, and the minimum Zener current needed for regulation is 5 mA.

a) Calculate the maximum value of the series resistor. (2 marks)', 'a) For regulation the Zener must carry at least 5 mA even when the input is at its lowest (10 V) and the load takes the full 20 mA. The resistor must therefore pass 25 mA at 10 V: Rs = (10 - 5.1) / 0.025 = 196 ohm at most. A standard 180 ohm resistor (below the limit) is chosen.', null, '[{"point": "Worst case: lowest input and full load: Rs <= (10 - 5.1)/(5 mA + 20 mA) = 196 ohm (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-electnew2-ns8', 1, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'NS8a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS8a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS8a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS8a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A Zener diode regulator has a 5.1 V Zener diode and is fed from an unregulated supply of 10 V to 14 V. The load current ranges from 0 to 20 mA, and the minimum Zener current needed for regulation is 5 mA.

b) If a 180 ohm resistor is used, calculate the maximum Zener current and its power dissipation. (2 marks)', 'b) The worst case for the Zener is the highest input (14 V) with the load disconnected, when the whole current flows through the Zener: Iz = (14 - 5.1) / 180 = 49.4 mA, and the power is Pz = 5.1 V x 49.4 mA = 252 mW.', null, '[{"point": "Worst case: highest input and no load: Iz = (14 - 5.1)/180 = 49.4 mA; Pz = 5.1 x 49.4 mA = 252 mW (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-electnew2-ns8', 2, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'NS8b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS8b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS8b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS8b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A Zener diode regulator has a 5.1 V Zener diode and is fed from an unregulated supply of 10 V to 14 V. The load current ranges from 0 to 20 mA, and the minimum Zener current needed for regulation is 5 mA.

c) Select a Zener power rating. (1 mark)', 'c) A 500 mW (or 1 W) Zener gives a safe margin over 252 mW. The series resistor dissipates (14 - 5.1)^2 / 180 = 0.44 W, so a 1 W resistor is used.', null, '[{"point": "Choose a 500 mW (or 1 W) Zener to leave margin; resistor power = (14 - 5.1)^2/180 = 0.44 W so use a 1 W resistor (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-electnew2-ns8', 3, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'NS8c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS8c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The network 192.168.10.0/24 is to be divided into four equal subnets for four departments of a hospital.

a) Find the new subnet mask and the number of usable hosts per subnet. (2 marks)', 'a) Four subnets need two extra bits, so the prefix becomes 24 + 2 = /26, i.e. 255.255.255.192. Six host bits remain, so each subnet has 2^6 = 64 addresses and 64 - 2 = 62 usable hosts.', null, '[{"point": "Two bits borrowed: mask /26 = 255.255.255.192; 2^6 - 2 = 62 usable hosts per subnet (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-electnew2-ns9', 1, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'NS9a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS9a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS9a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS9a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The network 192.168.10.0/24 is to be divided into four equal subnets for four departments of a hospital.

b) List the network address, usable range and broadcast address of each subnet. (2 marks)', 'b) Subnet 1: network 192.168.10.0/26, usable 192.168.10.1 to 192.168.10.62, broadcast 192.168.10.63; Subnet 2: network 192.168.10.64/26, usable 192.168.10.65 to 192.168.10.126, broadcast 192.168.10.127; Subnet 3: network 192.168.10.128/26, usable 192.168.10.129 to 192.168.10.190, broadcast 192.168.10.191; Subnet 4: network 192.168.10.192/26, usable 192.168.10.193 to 192.168.10.254, broadcast 192.168.10.255.', null, '[{"point": "192.168.10.0 - .63; 192.168.10.64; 192.168.10.128; 192.168.10.192 with ranges and broadcasts as in the model answer (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-electnew2-ns9', 2, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'NS9b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS9b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS9b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS9b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The network 192.168.10.0/24 is to be divided into four equal subnets for four departments of a hospital.

c) State the reason why subnetting is done. (1 mark)', 'c) Subnetting divides a large network into smaller broadcast domains, which reduces broadcast traffic, allows security rules between departments, uses the address space efficiently and makes the network easier to manage and troubleshoot.', null, '[{"point": "Smaller broadcast domains, better security and traffic control, efficient use of addresses, easier management (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-electnew2-ns9', 3, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'NS9c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS9c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I: A microwave link across a valley
A telecom operator wants to connect a village exchange to the district headquarters by a point-to-point microwave radio link of 30 km at 5.8 GHz across a deep valley. The transmitter output is 27 dBm, each parabolic antenna has a gain of 34 dBi, each cable and connector set has a loss of 2 dB, and the receiver sensitivity for the chosen data rate is -80 dBm. Assume free-space propagation, an effective earth radius factor k = 4/3, and a path with the highest obstacle in the middle of the path.

1. Draw a block diagram of the link and calculate the free-space path loss, the received signal level and the fade margin. (20 marks)', 'Block diagram: data/baseband equipment and modem -> transmitter (radio unit) -> feeder cable -> antenna on the tower; across the 30 km path; then antenna -> feeder cable -> receiver -> modem and baseband equipment at the other end; each site has tower, power supply with battery backup, earthing and lightning protection. Free-space path loss = 32.44 + 20 log10(30 km) + 20 log10(5800 MHz) = 32.44 + 29.54 + 75.27 = 137.3 dB. Received level = transmit power + both antenna gains - both cable losses - path loss = 27 + 34 + 34 - 2 - 2 - 137.3 = -46.3 dBm. Fade margin = -46.3 - (-80) = 33.7 dB. A margin around 30 dB or more is usually considered good against multipath fading and rain, though the exact need depends on the required availability.', null, '[{"point": "Block diagram: baseband/ modem - transmitter - cable - antenna ... air path ... antenna - cable - receiver - modem; tower, power, lightning protection", "marks": 5}, {"point": "FSPL = 32.44 + 20 log10(30) + 20 log10(5800) = 32.44 + 29.54 + 75.27 = 137.3 dB", "marks": 5}, {"point": "Received level = 27 + 34 + 34 - 2 - 2 - 137.3 = -46.3 dBm", "marks": 5}, {"point": "Fade margin = received level - sensitivity = -46.3 - (-80) = 33.7 dB; adequate, a margin of 30 dB or more is commonly used for good availability (rain, multipath)", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-electnew2-case1', 1, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'NC1Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'NC1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'NC1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'NC1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I: A microwave link across a valley
A telecom operator wants to connect a village exchange to the district headquarters by a point-to-point microwave radio link of 30 km at 5.8 GHz across a deep valley. The transmitter output is 27 dBm, each parabolic antenna has a gain of 34 dBi, each cable and connector set has a loss of 2 dB, and the receiver sensitivity for the chosen data rate is -80 dBm. Assume free-space propagation, an effective earth radius factor k = 4/3, and a path with the highest obstacle in the middle of the path.

2. Calculate the first Fresnel zone radius and the earth bulge at the middle of the path, and find the minimum clearance height needed above the obstacle. Use r1 = 17.3 sqrt(d1 d2 / (f d)) in metres (d in km, f in GHz) and bulge = d1 d2 / (12.75 k) in metres. (15 marks)', 'At the mid-point d1 = d2 = 15 km, f = 5.8 GHz and d = 30 km: first Fresnel radius = 17.3 x sqrt(225 / 174) = 17.3 x 1.137 = 19.7 m. Good practice is to keep at least 60 per cent of this radius clear of obstacles, i.e. 11.8 m. The earth bulge at the middle is 15 x 15 / (12.75 x 1.333) = 13.2 m. The straight line between the antennas must pass above the top of the obstacle by the bulge plus the clearance, a total of 13.2 + 11.8 = 25.0 m, so the tower heights (or the choice of hill-top sites) must be set to give this clearance.', null, '[{"point": "First Fresnel radius = 17.3 x sqrt(15 x 15 / (5.8 x 30)) = 19.7 m", "marks": 5}, {"point": "60 per cent of it = 11.8 m (clearance target)", "marks": 3}, {"point": "Earth bulge = 15 x 15 / (12.75 x 4/3) = 13.2 m", "marks": 4}, {"point": "Antenna height needed above the obstacle top at mid-path (line-of-sight must clear bulge plus 0.6 F1) = 13.2 + 11.8 = 25.0 m (above the straight line between towers)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-electnew2-case1', 2, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'NC1Q2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'NC1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'NC1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'NC1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I: A microwave link across a valley
A telecom operator wants to connect a village exchange to the district headquarters by a point-to-point microwave radio link of 30 km at 5.8 GHz across a deep valley. The transmitter output is 27 dBm, each parabolic antenna has a gain of 34 dBi, each cable and connector set has a loss of 2 dB, and the receiver sensitivity for the chosen data rate is -80 dBm. Assume free-space propagation, an effective earth radius factor k = 4/3, and a path with the highest obstacle in the middle of the path.

3. Discuss how the availability of the link can be improved in a mountain area with heavy rain, snow and lightning. (15 marks)', 'Raise the fade margin with higher antenna gain or lower-frequency bands (rain attenuation grows with frequency), and use space or frequency diversity or a protected (1+1 hot standby) radio for multipath and equipment failure. Protect the sites from lightning with air terminals, a good earthing system, surge arresters on the power and feeder lines, shielded cables and waterproof enclosures; use radomes and de-icing measures for snow. Provide reliable power with solar panels, batteries and a generator, remote monitoring with alarms (network management system), regular maintenance access and a spare-parts stock.', null, '[{"point": "Larger fade margin, higher antenna gain/ lower frequency (rain attenuation increases with frequency), space/ frequency diversity", "marks": 5}, {"point": "Protection: lightning rods, surge arresters, grounding, shielded feeders, waterproof enclosures, radome, snow/ ice management", "marks": 5}, {"point": "Power: solar plus batteries, generator; remote monitoring (NMS), spares, maintenance access, alarms", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-electnew2-case1', 3, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'NC1Q3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'NC1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'NC1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'NC1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II: A solar-powered mobile base station on a ridge
A mobile operator is installing a small base station on a remote ridge with no grid. The station draws 150 W continuously (3,600 Wh a day). The design must run for 2 days without sun. Use a 48 V battery bank with a permitted depth of discharge of 50 per cent and a battery round-trip efficiency of 90 per cent, and assume 4 equivalent full-sun hours per day and an overall system efficiency of 75 per cent for the solar part.

1. Draw a block diagram of the power system and explain the function of each block. Calculate the solar array size in watts-peak and the number of 300 W panels. (20 marks)', 'Block diagram: solar array -> DC isolator and fuse -> MPPT charge controller -> 48 V battery bank -> DC distribution with breakers -> base station equipment; a diesel generator with a rectifier as a back-up charger; a monitoring unit; surge protection devices and a common earthing system. The solar array converts sunlight to DC. The MPPT charge controller adjusts the operating point for maximum power and prevents overcharge and deep discharge. The battery bank stores energy for the night and for cloudy days, and the protection devices guard against short circuits and lightning surges. Array size = daily energy / (equivalent sun hours x system efficiency) = 3,600 / (4 x 0.75) = 1,200 Wp, which is 4 panels of 300 W each (for example two strings of two panels).', null, '[{"point": "Block diagram: PV array - charge controller (MPPT) - battery bank - DC load (48 V telecom) via protection; optional generator/ rectifier; monitoring, lightning/ surge protection, earthing", "marks": 6}, {"point": "Functions: PV converts sunlight to DC; MPPT controller tracks maximum power and protects battery from overcharge; battery stores energy for night and cloudy days; protection (fuses, breakers, SPD)", "marks": 6}, {"point": "PV size = daily energy / (sun hours x efficiency) = 3,600 / (4 x 0.75) = 1,200 Wp", "marks": 4}, {"point": "Panels = 1,200/300 = 4.0, so 4 panels of 300 W (series/ parallel arrangement to match the controller)", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-electnew2-case2', 1, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'NC2Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'NC2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'NC2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'NC2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II: A solar-powered mobile base station on a ridge
A mobile operator is installing a small base station on a remote ridge with no grid. The station draws 150 W continuously (3,600 Wh a day). The design must run for 2 days without sun. Use a 48 V battery bank with a permitted depth of discharge of 50 per cent and a battery round-trip efficiency of 90 per cent, and assume 4 equivalent full-sun hours per day and an overall system efficiency of 75 per cent for the solar part.

2. Calculate the battery bank capacity in Wh and in Ah, and comment on the choice between lead-acid and lithium batteries. (15 marks)', 'Energy for two days = 150 W x 24 h x 2 = 7,200 Wh. Allowing for the permitted depth of discharge (50 per cent) and efficiency (90 per cent) the bank must be 7,200 / (0.5 x 0.9) = 16,000 Wh, which is 16,000 / 48 = 333 Ah at 48 V. Lead-acid (especially sealed or gel) batteries are cheaper but heavy, limited to about 50 per cent depth of discharge and last a few years; lithium iron phosphate batteries are lighter, accept deeper discharge and last much longer, but cost more and need a battery management system. In a cold mountain site, battery capacity falls with temperature and weight matters for transport, so these factors must be included in the choice.', null, '[{"point": "Energy for autonomy = 150 x 24 x 2 = 7,200 Wh", "marks": 3}, {"point": "Required capacity = 7,200/(0.5 x 0.9) = 16,000 Wh = 333 Ah at 48 V", "marks": 6}, {"point": "Lead-acid: low cost, heavy, 50 per cent DoD, 3-5 year life, maintenance; lithium iron phosphate: higher cost, deeper discharge, longer life, lighter, needs BMS; cold performance and transport in mountains matter", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-electnew2-case2', 2, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'NC2Q2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'NC2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'NC2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'NC2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II: A solar-powered mobile base station on a ridge
A mobile operator is installing a small base station on a remote ridge with no grid. The station draws 150 W continuously (3,600 Wh a day). The design must run for 2 days without sun. Use a 48 V battery bank with a permitted depth of discharge of 50 per cent and a battery round-trip efficiency of 90 per cent, and assume 4 equivalent full-sun hours per day and an overall system efficiency of 75 per cent for the solar part.

3. State the checks and maintenance for the solar site and list the protection against lightning. (15 marks)', 'Regular checks: clean the panels and look for shading, damage and loose connectors; measure string voltage and current; check battery voltage, temperature and terminals; verify the charge controller settings and alarms; and keep log records with remote monitoring. Lightning protection: an air terminal on its own mast, down conductors to a low-resistance earth electrode, equipotential bonding of the array frame, tower, equipment and battery negative, and surge protection devices on the PV, DC and communication lines. Keep spares, use DC isolators and personal protective equipment for safe work, and plan snow removal and access in winter.', null, '[{"point": "Panels cleaning, tilt/ shading check, connectors, string voltage/ current; battery voltage/ temperature, terminals; controller settings and alarms", "marks": 5}, {"point": "Lightning: air terminal on a separate mast, down conductor, earthing electrode (low resistance), equipotential bonding, surge protection devices on PV, DC and signal lines", "marks": 5}, {"point": "Records, remote monitoring, spares, safety (DC isolators, PPE), snow removal", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-electnew2-case2', 3, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'NC2Q3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'NC2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'NC2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'NC2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case III: A battery-powered landslide-monitoring sensor node
An engineer designs a wireless sensor node to monitor soil moisture and slope movement on a hillside. The sensor output is 0 to 5 V and the controller must resolve changes of 1 mV. Every 10 minutes the node wakes, measures for 2 s drawing 15 mA, then transmits a 20-byte packet for 1 s drawing 40 mA, and sleeps otherwise drawing 20 microamperes. It is powered by a 2000 mAh battery.

1. Draw a block diagram of the sensor node and gateway. Calculate the minimum ADC resolution in bits. (20 marks)', 'Block diagram: soil moisture and tilt sensors -> signal conditioning (amplifier and low-pass filter) -> ADC (inside the microcontroller) -> microcontroller with timer and sleep modes -> radio module (for example LoRa) and antenna -> gateway -> internet or cellular link -> cloud server and dashboard with alerts; the power block has a battery (optionally a small solar panel) and a regulator. Resolution: the range is 5 V and the smallest change to detect is 1 mV, so at least 5000 steps are needed; 2^12 = 4096 is too few and 2^13 = 8192 is enough, so a 13-bit ADC is the minimum (a 16-bit ADC gives margin for noise). A low-pass filter before the ADC limits noise and aliasing.', null, '[{"point": "Block diagram: sensors - signal conditioning (amplifier/ filter) - ADC (in MCU) - microcontroller - radio (LoRa/ GSM) - antenna; power: battery/ solar, regulator; gateway - internet/ cloud server - dashboard/ alert", "marks": 8}, {"point": "Number of steps = 5 V / 1 mV = 5000", "marks": 4}, {"point": "Bits n: 2^n >= 5000, so n = 13 (2^12 = 4096 is too few, 2^13 = 8192)", "marks": 5}, {"point": "Add sampling/ reference/ noise considerations and filtering (anti-aliasing)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-electnew2-case3', 1, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'NC3Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'NC3Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'NC3Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'NC3Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case III: A battery-powered landslide-monitoring sensor node
An engineer designs a wireless sensor node to monitor soil moisture and slope movement on a hillside. The sensor output is 0 to 5 V and the controller must resolve changes of 1 mV. Every 10 minutes the node wakes, measures for 2 s drawing 15 mA, then transmits a 20-byte packet for 1 s drawing 40 mA, and sleeps otherwise drawing 20 microamperes. It is powered by a 2000 mAh battery.

2. Calculate the average current of the node and the expected battery life. (15 marks)', 'Charge in one cycle: sleep 20 uA x 597 s = 11.940 mC; measuring 15 mA x 2 s = 30 mC; transmitting 40 mA x 1 s = 40 mC. The total is 81.940 mC every 600 s, so the average current is 0.0819 / 600 = 137 uA. Battery life = 2000 mAh / 0.137 mA = 14,645 hours = about 610 days (1.7 years) in the ideal case. In practice self-discharge, cold weather and ageing reduce the usable capacity, so a derating of 30 to 50 per cent is applied, and a small solar panel can extend the life. Most of the energy goes to the measuring and transmitting phases, so shortening them or sending data less often is the best way to save power.', null, '[{"point": "Charge per cycle = sleep (20 uA x 597 s) + measure (15 mA x 2 s) + transmit (40 mA x 1 s) = 81.940 mC", "marks": 6}, {"point": "Average current = 0.0819 C / 600 s = 137 uA", "marks": 4}, {"point": "Battery life = 2000 mAh / 0.137 mA = 14,645 h = about 610 days (1.7 years), ideal; real life shorter (self-discharge, cold, ageing: apply derating)", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-electnew2-case3', 2, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'NC3Q2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'NC3Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'NC3Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'NC3Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case III: A battery-powered landslide-monitoring sensor node
An engineer designs a wireless sensor node to monitor soil moisture and slope movement on a hillside. The sensor output is 0 to 5 V and the controller must resolve changes of 1 mV. Every 10 minutes the node wakes, measures for 2 s drawing 15 mA, then transmits a 20-byte packet for 1 s drawing 40 mA, and sleeps otherwise drawing 20 microamperes. It is powered by a 2000 mAh battery.

3. Compare LoRa, GSM/ cellular and satellite for sending the data from the hillside, and calculate the daily data volume. (15 marks)', 'Daily data volume: 20 bytes x 8 = 160 bits per packet and 144 packets a day gives 23,040 bits, which is only 2,880 bytes a day, a very small amount. LoRa gives a range of several kilometres at very low power and low data rate (a higher spreading factor extends the range but reduces the data rate) and needs a gateway on a high point with a back-haul to the internet; it is ideal for small packets. GSM or other cellular modules use the existing mobile network and need no gateway, but where coverage exists they draw much more current and need a SIM subscription. Satellite links work anywhere but cost more in money and power. For this node, LoRa to a gateway with a cellular or fixed connection to the server is the best match for battery life and cost, and a second path (cellular or satellite) may be used for alerts if the slope starts to move.', null, '[{"point": "Data = 20 bytes x 8 = 160 bits every 10 min, 144 packets a day = 23,040 bits = 2,880 bytes a day", "marks": 4}, {"point": "LoRa: long range (kilometres), low power, low data rate, needs a gateway, license-free band; higher spreading factor = longer range but lower data rate", "marks": 4}, {"point": "GSM/ cellular: existing coverage, higher power, SIM cost; satellite: remote areas, higher cost/ power; choose by coverage, power and cost", "marks": 4}, {"point": "Recommendation with reasoning (small packets, long battery life: LoRa to a gateway with a cellular or fixed back-haul)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-electnew2-case3', 3, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'NC3Q3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'NC3Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'NC3Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'NC3Q3';
commit;

-- ME Paper III (Technical, ICT): BCSE 2015, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'ict', 'ICT' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'ict') is null then raise exception 'unknown specialisation ict'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The four basic functions of a CPU to perform its operations are:', null, 'The machine cycle: fetch the instruction, decode it, execute it and store (write back) the result.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, ICT", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Fetch, Decode, Execute and Store', true, 1), ('B', 'Decode, Read, Execute and Store', false, 2), ('C', 'Run, Decode, Fetch and Execute', false, 3), ('D', 'Read, Decode, Fetch and Execute', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following database system models is in accordance with the parent-child relationship in data processing?', null, 'The hierarchical model arranges records in a tree of parent-child relationships.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, ICT", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Structural', false, 1), ('B', 'Object Oriented', false, 2), ('C', 'Network', false, 3), ('D', 'Hierarchical', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is the fastest sorting algorithm?', null, 'Quick sort runs in O(n log n) on average; insertion, selection and bubble sort are O(n^2).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, ICT", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Insertion sort', false, 1), ('B', 'Selection sort', false, 2), ('C', 'Quick sort', true, 3), ('D', 'Bubble sort', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following statements regarding the Protocol Data Unit (PDU) of different layers of the OSI model is NOT true?', null, 'The transport-layer PDU is the segment (TCP) or datagram (UDP), not ''data''.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, ICT", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'For the Network Layer, the PDU is the packet', false, 1), ('B', 'For the Transport Layer, the PDU is the data', true, 2), ('C', 'For the Physical Layer, the PDU is the bits', false, 3), ('D', 'For the Data Link Layer, the PDU is the frame', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following statements about XML is NOT correct?', null, 'XML tags are case sensitive (<Name> and <name> are different), so statement c is wrong.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, ICT", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'XML is a markup language', false, 1), ('B', 'XML tags are not case sensitive', true, 2), ('C', 'XML was designed to store and transfer data', false, 3), ('D', 'XML is not dependent on hardware or software', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following Boolean expressions correspond with the logic circuit given? (A'' means NOT A.)
f = (A . B)'' + (A'' . C)
g = (A'' + B'') . (A'' + C)
h = (A . B)'' . (A'' + C)', null, 'The circuit gives X = (A.B)'' . (A'' + C) = h; by De Morgan (A.B)'' = A'' + B'', so g is the same. f uses OR and A''.C, so it differs.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, ICT", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), '/papers/me/tech3-ict-2015-logic-circuit.png')
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'f and g', false, 1), ('B', 'All of them', false, 2), ('C', 'f and h', false, 3), ('D', 'g and h', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is data scrubbing?', null, 'Data scrubbing (cleansing) upgrades data quality before the data are loaded into the warehouse.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, ICT", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A process to upgrade the quality of data after it is moved into a data warehouse', false, 1), ('B', 'A process to upgrade the quality of data before it is moved into a data warehouse', true, 2), ('C', 'A process to load the data in the data warehouse and to create the necessary indexes', false, 3), ('D', 'A process to reject data from the data warehouse and to create the necessary indexes', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the output of the following code?
// Java code for do-while loop
public class Loop {
    public static void main(String[] args) {
        int b = 0;
        do {
            int a = 2;
            b++;
            System.out.print(a++);
        }
        while (b != 3);
    }
}', null, 'a is declared as 2 inside the loop on every pass, so 2 is printed three times: 222.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, ICT", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '234', false, 1), ('B', '012', false, 2), ('C', '333', false, 3), ('D', '222', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The output of the following code is:
public class SomeProgram {
    public static void main(String[] args) {
        char c = ''2'';
        int a = 3;
        a = a + ''a'';
        switch (c) {
        }
        System.out.print(a);
    }
}', null, '''a'' has code 97, so a = 3 + 97 = 100; an empty switch block is legal, so 100 is printed.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, ICT", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '6', false, 1), ('B', '100', true, 2), ('C', 'Switch without any case, compile error', false, 3), ('D', '68', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The value of the hexadecimal sum (A1C + 2BE) is:', null, 'A1C (2588) + 2BE (702) = 3290 = CDA in hexadecimal.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, ICT", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'B2F', false, 1), ('B', 'DBE', false, 2), ('C', 'CDA', true, 3), ('D', 'E5A', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'CISC stands for', null, 'CISC = Complex Instruction Set Computer(s).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, ICT", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Common Instruction Set Computers', false, 1), ('B', 'Complex Instruction Set Computers', true, 2), ('C', 'Common Instruction Set Compilers', false, 3), ('D', 'Complex Instruction Set Compilers', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is/are necessary to protect the diodes in a rectifier and capacitor-input filter circuit?', null, 'A small series surge resistor limits the large charging current of the filter capacitor at switch-on, protecting the diodes.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, ICT", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Surge resistor', true, 1), ('B', 'Surge capacitor', false, 2), ('C', 'All of the above', false, 3), ('D', 'Surge inductor', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'An amplifier has a large ac input signal. Clipping occurs on both peaks. The output voltage will be nearly a:', null, 'When both peaks of a large sine wave are clipped, the output is flat-topped and nearly a square wave.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, ICT", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Sine wave', false, 1), ('B', 'Square wave', true, 2), ('C', 'Triangular wave', false, 3), ('D', 'Irregular wave', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The software used to drive microprocessor-based systems is called:', null, 'Firmware is the program stored in ROM/flash that drives a microprocessor-based system.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, ICT", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'BASIC interpreter instructions', false, 1), ('B', 'Machine language code', false, 2), ('C', 'Assembly language', false, 3), ('D', 'Firmware', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'When referring to instruction words, a mnemonic is a:', null, 'A mnemonic (e.g. ADD, MOV) is a short abbreviation for the operation to be performed.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, ICT", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Short abbreviation for the operation to be performed', true, 1), ('B', 'Short abbreviation for the data word stored at the operand address', false, 2), ('C', 'Short abbreviation for the operand address', false, 3), ('D', 'Shorthand for machine language', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The bit strings for two sets are 1111100000 and 1010101010. The union of these sets is:', null, 'Union = bitwise OR: 1111100000 OR 1010101010 = 1111101010.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, ICT", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1010101101', false, 1), ('B', '1111111100', false, 2), ('C', '1010100000', false, 3), ('D', '1111101010', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Identify the correct statement: "Software engineers shall ..."', null, 'The software engineering code of ethics: software engineers shall act consistently with the public interest.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, ICT", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Act consistently with the public interest.', true, 1), ('B', 'Ensure that their products only meet the SRS.', false, 2), ('C', 'Act in a manner that is in the best interests of their expertise and favour.', false, 3), ('D', 'Ensure that the focus is given only to the usage of technologies.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which four framework activities are found in Extreme Programming?', null, 'Kent Beck describes four basic XP activities: coding, testing, listening and designing.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, ICT", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Planning, Analysing, Coding, Implementing', false, 1), ('B', 'Planning, Analysing, Listening, Coding', false, 2), ('C', 'Coding, Testing, Listening, Designing', true, 3), ('D', 'Analysing, Designing, Coding, Testing', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A decision tree is a tree in which every node is either a _______________ or a decision node.', null, 'Every node of a decision tree is either a leaf (answer) node or a decision (test) node.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, ICT", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Leaf node', true, 1), ('B', 'End node', false, 2), ('C', 'Root node', false, 3), ('D', 'Sub-node', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is/are purpose(s) of URIs in HTML?
A - Link to another document or resource
B - Link to an external style sheet or script
C - Create an image map', null, 'URIs in HTML link to documents/resources, to style sheets or scripts, and are used in image maps.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, ICT", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'All of the above', true, 1), ('B', 'B and C', false, 2), ('C', 'A and B', false, 3), ('D', 'A and C', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'On the upper layer of SSL, the protocol for initial authentication and transfer of encryption keys is called:', null, 'The SSL handshake protocol authenticates the parties and agrees the encryption keys.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, ICT", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'SSL cipher protocol', false, 1), ('B', 'SSL record protocol', false, 2), ('C', 'SSL authentication protocol', false, 3), ('D', 'SSL handshake protocol', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which bitwise operator is suitable for checking whether a particular bit is ON or OFF?', null, 'Bitwise AND (&) with a mask, e.g. x & (1 << n), tests whether bit n is on.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, ICT", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '&& operator', false, 1), ('B', '|| operator', false, 2), ('C', '& operator', true, 3), ('D', '! operator', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Using De Morgan''s theorem, the simplified Boolean expression for the function F = [(x'' . y'') . (x + z)'']'' is: (x'' means NOT x.)', null, '(x + z)'' = x''.z'', so the bracket is x''.y''.z''; its complement is x + y + z.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, ICT", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'F = x + y + z''', false, 1), ('B', 'F = x + y + z', true, 2), ('C', 'F = x + y'' + z''', false, 3), ('D', 'F = x + (y'' . z'')', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following statements about network devices is NOT correct?', null, 'A bridge usually has only two ports (it joins two segments); a multiport bridge is a switch.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, ICT", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A switch forwards data packets using MAC addresses to the intended PCs', false, 1), ('B', 'A bridge usually has many ports', true, 2), ('C', 'A router distributes information between networks', false, 3), ('D', 'A hub does not manage any of the data traffic through it', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In HTML, which of the following sets belongs to the type property of the input element of a form?', null, 'radio, text and checkbox are values of the input type attribute; textarea and select are separate elements.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, ICT", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '{textarea, radio, textbox}', false, 1), ('B', '{radio, checkbox, select}', false, 2), ('C', '{radio, text, checkbox}', true, 3), ('D', '{radio, text, textarea}', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 1. A dice is rolled and a coin is tossed. Answer the following questions:
a) Provide the sample space of the above event. (1 mark)
b) What is the probability that the dice shows an odd number and the coin shows a head? (2 marks)
c) Now only a coin is tossed three times, but it is biased to give a head 75% of the time. What is the probability of getting one head and two tails in any order? (2 marks)', 'a) Each of the 6 dice faces can occur with a head (H) or a tail (T):
S = {1H, 2H, 3H, 4H, 5H, 6H, 1T, 2T, 3T, 4T, 5T, 6T} - 12 equally likely outcomes.
b) Odd number and head: {1H, 3H, 5H} = 3 outcomes. P = 3/12 = 1/4 = 0.25. (Independent events: P(odd) x P(head) = 3/6 x 1/2 = 1/4.)
c) P(H) = 0.75 and P(T) = 0.25. One head and two tails can happen in 3 orders: HTT, THT, TTH, each with probability 0.75 x 0.25 x 0.25 = 0.046875.
P = 3 x 0.75 x (0.25)^2 = 3 x 0.046875 = 0.140625 = 9/64 (about 14%). (Binomial: C(3,1) p^1 q^2.)', null, '[{"point": "a) S = {1H, 2H, 3H, 4H, 5H, 6H, 1T, 2T, 3T, 4T, 5T, 6T}: 12 equally likely outcomes (1)", "marks": 1}, {"point": "b) Favourable {1H, 3H, 5H} = 3; P = 3/12 = 1/4 (or 3/6 x 1/2 = 0.25) (2)", "marks": 2}, {"point": "c) P(H) = 0.75, P(T) = 0.25; 3 orders (HTT, THT, TTH); P = 3 x 0.75 x 0.25^2 = 9/64 = 0.140625 (about 0.14) (2)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, ICT", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2015-part2', 1, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'S1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 2. Study the table and answer the following questions. The table shows the record of contract employees recruited by RCSC; each recruit is given a unique employee ID.
Employee ID | Contract No | Duration | Employee Name | Agency ID | Agency Location
201501080 | C001025 | 72 months | Karma | 10101 | Paro
201501081 | C001025 | 48 months | Dorji | 10101 | Paro
201508100 | C001027 | 24 months | Dechen | 20101 | Thimphu
201408101 | C001027 | 24 months | Karma | 20101 | Thimphu
a) In which normal form is the given table? (1 mark)
b) Find the primary key for the relation and explain your choice. (1 mark)
c) Find the full functional dependencies on the PK and the partial dependencies on the PK. (1 mark)
d) Normalise the table to 2NF. (2 marks)', 'a) The table is in first normal form (1NF): every cell holds a single atomic value and there are no repeating groups, but non-key attributes depend on only part of the key, so it is not in 2NF.
b) Primary key: the composite key (Employee ID, Contract No). Employee Name cannot be the key (two employees are called Karma). Each contract number covers several employees, and an employee may be given more than one contract over time (renewals), so the employee and the contract together identify one row, and Duration belongs to that combination (contract C001025 is 72 months for one employee and 48 for another). (In the four rows shown Employee ID alone happens to be unique; the composite key is chosen because recruits may sign further contracts.)
c) Full functional dependency: (Employee ID, Contract No) -> Duration.
Partial dependencies: Employee ID -> Employee Name; Contract No -> Agency ID, Agency Location. (Also a transitive dependency Agency ID -> Agency Location, removed in 3NF.)
d) 2NF - remove the partial dependencies into their own tables:
Employee (Employee ID PK, Employee Name)
Contract (Contract No PK, Agency ID, Agency Location)
Employee_Contract (Employee ID FK, Contract No FK, Duration; PK = (Employee ID, Contract No))
(For 3NF, Agency (Agency ID PK, Agency Location) would also be split out of Contract.)', null, '[{"point": "a) First normal form (1NF): atomic values, no repeating groups, but partial (and transitive) dependencies remain (1)", "marks": 1}, {"point": "b) Composite key (Employee ID, Contract No): an employee may hold more than one contract, so both are needed to identify a row; Employee Name is not unique (two Karmas) (1)", "marks": 1}, {"point": "c) Full: (Employee ID, Contract No) -> Duration; partial: Employee ID -> Employee Name; Contract No -> Agency ID, Agency Location (0.5 + 0.5) (1)", "marks": 1}, {"point": "d) Employee(Employee ID PK, Employee Name); Contract(Contract No PK, Agency ID, Agency Location); Employee_Contract(Employee ID FK, Contract No FK, Duration, PK both) (2)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, ICT", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2015-part2', 2, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'S2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 3. In data mining:
a) What is a snowflake schema? (2 marks)
b) What is the difference between data warehousing and business intelligence? (3 marks)', 'a) A snowflake schema is a way of organising a data warehouse in which a central fact table (e.g. Sales: amount, quantity, keys) is linked to dimension tables, and the dimension tables are themselves normalised into further related tables - e.g. Product -> Category -> Department, or Store -> City -> Dzongkhag. Drawn, it branches out like a snowflake. Compared with a star schema it reduces redundancy and storage but needs more joins, so queries can be slower.
b) Data warehousing is the process of collecting data from many operational sources, cleaning and integrating it (extract-transform-load) and storing it, usually historical and subject-oriented, in one central repository designed for analysis. Business intelligence (BI) is the set of tools, technologies and practices - reports, dashboards, OLAP, data mining, analytics - used to analyse data (often from the warehouse) and present information that helps managers make decisions. In short, the data warehouse stores and prepares the data (the back end), while BI uses that data to produce insight (the front end); a warehouse is one foundation of BI.', null, '[{"point": "a) Multidimensional data-warehouse schema: central fact table linked to dimension tables that are normalised into further sub-dimension tables, like a snowflake; less redundancy, more joins; with example (2)", "marks": 2}, {"point": "b) Data warehousing: collecting, integrating (ETL) and storing historical data from many sources in a central subject-oriented repository (1.5)", "marks": 1.5}, {"point": "b) Business intelligence: tools and processes (reports, dashboards, OLAP, data mining, analytics) that analyse that data to support decisions; DW is the foundation/ storage, BI the use/ analysis (1.5)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, ICT", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2015-part2', 3, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'S3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 4. Using Java, complete the following skeleton code (the dotted lines) for exception handling using the throw, try and catch keywords. Assume the header and main class files are included.
// The method Division takes two integers, divides the first integer by the second, and throws an exception if divided by zero.
public static double Division (..............)
{
    ..............
}
// The main function handles the exception without a run-time error
public static void main(String[] args)
{
    int a = 20, b = 0;
    double result;
    try {
        ..............
    } catch (..............) {
        ..............
    }
}', 'public static double Division(int x, int y) throws ArithmeticException
{
    if (y == 0)
        throw new ArithmeticException("Cannot divide by zero");
    return (double) x / y;
}

public static void main(String[] args)
{
    int a = 20, b = 0;
    double result;
    try {
        result = Division(a, b);
        System.out.println("Result = " + result);
    } catch (ArithmeticException e) {
        System.out.println("Error: " + e.getMessage());
    }
}
Explanation: because b is 0, Division throws an ArithmeticException with the throw keyword (note that dividing doubles by zero would give Infinity, so the explicit check is needed). The call is inside try, so the exception is caught by the matching catch block, which prints ''Error: Cannot divide by zero'' and the program ends normally without a run-time error. (Catching Exception e is also accepted.)', null, '[{"point": "Method header with two int parameters, e.g. Division(int x, int y) (may declare throws ArithmeticException) (1)", "marks": 1}, {"point": "if (y == 0) throw new ArithmeticException(...); otherwise return (double) x / y (2)", "marks": 2}, {"point": "try block calls result = Division(a, b) and prints the result (1)", "marks": 1}, {"point": "catch (ArithmeticException e) prints a message (e.g. e.getMessage()) so the program ends normally (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, ICT", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2015-part2', 4, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'S4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I: BhutanOnlineShopping e-commerce application
The Business Association of Bhutan has recently approached you to help develop a simple e-commerce application called BhutanOnlineShopping. The system may be developed using open-source or proprietary technologies. The requirements provided by the manager of the system are not clear and many changes are expected during the course of system development. To be more adaptive, you decide to use Agile methodology to develop the system.
The database of the system must minimally capture the following information:
- Customer information has customer name, customer number, contact number, address and payment detail. The payment detail includes credit card type, card number, expiry date and bank name.
- Product information has product ID, name, description and brand.
- Stock information has product ID, quantity and unit price.
Customers can visit the BhutanOnlineShopping site and browse the available products. If they find a particular product of interest, an order is placed for the products. The purchase order detail has order number, order date, invoice number and other relevant information to sufficiently identify specific orders. The products of confirmed purchases are shipped to the customer.
Based on the above information, answer the following questions.

1. Briefly explain the Agile software development methodology. (5 marks)', 'Agile is an iterative and incremental approach to software development. Instead of one long plan-design-build-test sequence (waterfall), the system is built in short, time-boxed iterations (sprints) of about 1-4 weeks, each delivering a small, working, tested part of the system that the customer can see and use.
It follows the Agile Manifesto, which values individuals and interactions over processes and tools, working software over comprehensive documentation, customer collaboration over contract negotiation, and responding to change over following a plan.
Typical practices (e.g. Scrum, Extreme Programming, Kanban): requirements kept as a prioritised product backlog of user stories; sprint planning; daily stand-up meetings; a small self-organising team working closely with the customer (product owner); a review/ demonstration at the end of each sprint and a retrospective to improve; continuous integration and testing.
For BhutanOnlineShopping, where the manager''s requirements are unclear and expected to change, Agile lets the team deliver the most important features first (e.g. product catalogue, then ordering, then payment), get feedback after every sprint and change direction cheaply, reducing the risk of building the wrong system.', null, '[{"point": "Definition: iterative and incremental development in short time-boxed iterations/ sprints delivering working software (1)", "marks": 1}, {"point": "Agile Manifesto values: individuals and interactions, working software, customer collaboration, responding to change (1)", "marks": 1}, {"point": "Practices: product backlog/ user stories, sprint planning, daily stand-up, review/ demo, retrospective; frameworks Scrum, XP, Kanban (2)", "marks": 2}, {"point": "Why it suits this case: unclear and changing requirements handled by frequent customer feedback; early delivery; reduced risk (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, ICT", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2015-case1', 1, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I: BhutanOnlineShopping e-commerce application
The Business Association of Bhutan has recently approached you to help develop a simple e-commerce application called BhutanOnlineShopping. The system may be developed using open-source or proprietary technologies. The requirements provided by the manager of the system are not clear and many changes are expected during the course of system development. To be more adaptive, you decide to use Agile methodology to develop the system.
The database of the system must minimally capture the following information:
- Customer information has customer name, customer number, contact number, address and payment detail. The payment detail includes credit card type, card number, expiry date and bank name.
- Product information has product ID, name, description and brand.
- Stock information has product ID, quantity and unit price.
Customers can visit the BhutanOnlineShopping site and browse the available products. If they find a particular product of interest, an order is placed for the products. The purchase order detail has order number, order date, invoice number and other relevant information to sufficiently identify specific orders. The products of confirmed purchases are shipped to the customer.
Based on the above information, answer the following questions.

2. Provide the conceptual design of the database of the system using an E-R model. Include all the entities, attributes and relationships. (10 marks)', 'E-R model (drawn). Entities and attributes (primary key first):
Customer (customer_no PK, name, contact_no, address)
Payment_Card (card_no PK, card_type, expiry_date, bank_name, customer_no) - payment detail; a customer may register one or more cards (could also be a multi-valued composite attribute of Customer)
Product (product_id PK, name, description, brand)
Stock (product_id PK/FK, quantity, unit_price) - one stock record per product
Purchase_Order (order_no PK, order_date, invoice_no, status, total_amount)
Order_Line (order_no + product_id as PK, quantity, unit_price) - associative entity
Shipment (shipment_id PK, ship_date, shipping_address, status)
Relationships: Customer places Purchase_Order (1 : N; every order must have one customer - total participation); Customer owns Payment_Card (1 : N); Purchase_Order is paid by Payment_Card (N : 1); Purchase_Order contains Product (M : N, resolved by Order_Line with quantity and price); Product has Stock (1 : 1); Purchase_Order is shipped by Shipment (1 : 1 or 1 : N, only for confirmed orders).', null, '[{"point": "Entities with attributes and keys: Customer (customer_no PK, name, contact, address), Payment/ Card (card_no PK, card type, expiry date, bank name), Product (product_id PK, name, description, brand), Stock (product_id, quantity, unit price), Order (order_no PK, order date, invoice no, status), Order_Line, Shipment (5)", "marks": 5}, {"point": "Relationships and cardinality: Customer 1-N Order; Customer 1-N payment card; Order M-N Product via Order_Line (quantity, price); Product 1-1 Stock; Order 1-1/ 1-N Shipment; Order paid by card (4)", "marks": 4}, {"point": "Correct notation and participation shown (keys underlined, total participation of Order in Customer) (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, ICT", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2015-case1', 2, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I: BhutanOnlineShopping e-commerce application
The Business Association of Bhutan has recently approached you to help develop a simple e-commerce application called BhutanOnlineShopping. The system may be developed using open-source or proprietary technologies. The requirements provided by the manager of the system are not clear and many changes are expected during the course of system development. To be more adaptive, you decide to use Agile methodology to develop the system.
The database of the system must minimally capture the following information:
- Customer information has customer name, customer number, contact number, address and payment detail. The payment detail includes credit card type, card number, expiry date and bank name.
- Product information has product ID, name, description and brand.
- Stock information has product ID, quantity and unit price.
Customers can visit the BhutanOnlineShopping site and browse the available products. If they find a particular product of interest, an order is placed for the products. The purchase order detail has order number, order date, invoice number and other relevant information to sufficiently identify specific orders. The products of confirmed purchases are shipped to the customer.
Based on the above information, answer the following questions.

3. Based on your E-R model:
(i) Use DDL to create the Order table with all the necessary constraints. (5 marks)
(ii) The manager of BhutanOnlineShopping wants to look at a specific purchase order, order No = 1200, for a customer, with the order detail and total price. Using standard SQL, write a query to display the required information. (10 marks) (15 marks)', '(i) CREATE TABLE Purchase_Order (
    order_no     INT          PRIMARY KEY,
    order_date   DATE         NOT NULL DEFAULT CURRENT_DATE,
    invoice_no   VARCHAR(20)  UNIQUE,
    customer_no  INT          NOT NULL,
    card_no      VARCHAR(19),
    status       VARCHAR(12)  NOT NULL DEFAULT ''Pending''
        CHECK (status IN (''Pending'', ''Confirmed'', ''Shipped'', ''Cancelled'')),
    CONSTRAINT fk_order_customer FOREIGN KEY (customer_no) REFERENCES Customer(customer_no)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_order_card FOREIGN KEY (card_no) REFERENCES Payment_Card(card_no)
);
(The table is named Purchase_Order because ORDER is a reserved word in SQL; "Order" in quotes is also acceptable.)
(ii) Order detail, one row per product, with the line price:
SELECT o.order_no, o.order_date, o.invoice_no, c.customer_no, c.name AS customer_name,
       p.product_id, p.name AS product_name, ol.quantity, ol.unit_price,
       ol.quantity * ol.unit_price AS line_total
FROM Purchase_Order o
JOIN Customer c     ON c.customer_no = o.customer_no
JOIN Order_Line ol  ON ol.order_no = o.order_no
JOIN Product p      ON p.product_id = ol.product_id
WHERE o.order_no = 1200;
Total price of the order:
SELECT o.order_no, c.name AS customer_name, SUM(ol.quantity * ol.unit_price) AS total_price
FROM Purchase_Order o
JOIN Customer c    ON c.customer_no = o.customer_no
JOIN Order_Line ol ON ol.order_no = o.order_no
WHERE o.order_no = 1200
GROUP BY o.order_no, c.name;
(If the price is kept only in Stock, join Stock s ON s.product_id = ol.product_id and use s.unit_price. A single query using SUM(...) OVER () or a subquery for the total is also accepted.)', null, '[{"point": "(i) CREATE TABLE Purchase_Order with order_no PRIMARY KEY, order_date NOT NULL (DEFAULT), invoice_no UNIQUE, customer_no NOT NULL FOREIGN KEY REFERENCES Customer, status CHECK, suitable data types (5)", "marks": 5}, {"point": "(ii) Correct joins: Purchase_Order with Customer, Order_Line and Product (keys matched) (4)", "marks": 4}, {"point": "(ii) WHERE order_no = 1200; selects customer, order and product detail with line total quantity x unit price (3)", "marks": 3}, {"point": "(ii) Total price: SUM(quantity * unit_price) with GROUP BY, or a separate total query/ subquery (3)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, ICT", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2015-case1', 3, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I: BhutanOnlineShopping e-commerce application
The Business Association of Bhutan has recently approached you to help develop a simple e-commerce application called BhutanOnlineShopping. The system may be developed using open-source or proprietary technologies. The requirements provided by the manager of the system are not clear and many changes are expected during the course of system development. To be more adaptive, you decide to use Agile methodology to develop the system.
The database of the system must minimally capture the following information:
- Customer information has customer name, customer number, contact number, address and payment detail. The payment detail includes credit card type, card number, expiry date and bank name.
- Product information has product ID, name, description and brand.
- Stock information has product ID, quantity and unit price.
Customers can visit the BhutanOnlineShopping site and browse the available products. If they find a particular product of interest, an order is placed for the products. The purchase order detail has order number, order date, invoice number and other relevant information to sufficiently identify specific orders. The products of confirmed purchases are shipped to the customer.
Based on the above information, answer the following questions.

4. For any web application like BhutanOnlineShopping, if you do not consider non-functional requirements, the solution could be rendered useless.
(i) What do you understand by the non-functional requirements of a system? (1 mark)
(ii) As a web application developer, you must take measures during development to prevent common web application security threats. Mention any 3 common web security threats and their preventive measures. (6 marks)
(iii) Briefly explain any other 3 important non-functional requirements for BhutanOnlineShopping besides the security requirement. (3 marks) (10 marks)', '(i) Non-functional requirements state how well the system must do its work - its qualities and constraints - rather than what it does. Examples are performance, security, availability, usability, scalability and maintainability.
(ii) Three common web security threats and their prevention:
1. SQL injection - an attacker types SQL code into a form or URL (e.g. the login or search box) to read or change the database. Prevention: parameterised queries/ prepared statements or an ORM, validate all input, least-privilege database accounts.
2. Cross-site scripting (XSS) - malicious script is stored in or reflected through a page (e.g. a product review) and runs in other users'' browsers, stealing cookies. Prevention: encode/ escape output, validate and sanitise input, Content Security Policy, HttpOnly cookies.
3. Cross-site request forgery (CSRF) - a logged-in customer is tricked into sending an unwanted request (e.g. changing the delivery address). Prevention: anti-CSRF tokens, SameSite cookies, re-authentication for sensitive actions.
(Also accepted: broken authentication/ session hijacking - strong passwords, MFA, secure session cookies, HTTPS; exposure of card data - HTTPS/ TLS, encryption, do not store card numbers (use a payment gateway, PCI DSS).)
(iii) Other non-functional requirements:
1. Performance - pages and searches should load quickly (e.g. under 2-3 seconds) even with many users.
2. Availability/ reliability - the shop should be available 24 hours a day (e.g. 99.5% uptime) with backups and recovery so orders are not lost.
3. Usability - simple, consistent, mobile-friendly interface in which customers can find products and check out easily.
(Also: scalability for growth in customers and products; maintainability; compatibility with different browsers and devices.)', null, '[{"point": "(i) Non-functional requirements describe how well the system performs (quality attributes/ constraints: performance, security, usability, reliability) rather than what it does (1)", "marks": 1}, {"point": "(ii) Any three threats, each named and explained (1) with a correct prevention (1): SQL injection - parameterised queries/ input validation; XSS - output encoding, input validation, CSP; CSRF - anti-CSRF tokens, SameSite cookies; broken authentication/ session hijacking - strong passwords, MFA, secure cookies, HTTPS; sensitive data exposure - TLS, encryption, PCI DSS for cards (6)", "marks": 6}, {"point": "(iii) Any three explained (1 each): performance/ response time; availability/ reliability 24x7; scalability; usability; maintainability; portability/ compatibility with browsers and mobiles (3)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, ICT", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2015-case1', 4, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I: BhutanOnlineShopping e-commerce application
The Business Association of Bhutan has recently approached you to help develop a simple e-commerce application called BhutanOnlineShopping. The system may be developed using open-source or proprietary technologies. The requirements provided by the manager of the system are not clear and many changes are expected during the course of system development. To be more adaptive, you decide to use Agile methodology to develop the system.
The database of the system must minimally capture the following information:
- Customer information has customer name, customer number, contact number, address and payment detail. The payment detail includes credit card type, card number, expiry date and bank name.
- Product information has product ID, name, description and brand.
- Stock information has product ID, quantity and unit price.
Customers can visit the BhutanOnlineShopping site and browse the available products. If they find a particular product of interest, an order is placed for the products. The purchase order detail has order number, order date, invoice number and other relevant information to sufficiently identify specific orders. The products of confirmed purchases are shipped to the customer.
Based on the above information, answer the following questions.

5. For BhutanOnlineShopping, many different types of users and data flows are expected. Based on the DFD design concept, what is a context diagram? Provide a simple context diagram for the above system and state any assumptions you have made. (5 marks)', 'A context diagram is the top-level (level-0) data flow diagram. It shows the whole system as a single process, the external entities (people or systems outside it) that interact with it, and the main data flows between them. It shows the system''s boundary and scope; it has no internal processes or data stores.
Context diagram (drawn): one circle in the centre labelled ''0 BhutanOnlineShopping System'', with four rectangles around it:
- Customer -> system: registration details, product search, order, payment details; system -> Customer: product information, order confirmation, invoice, shipping status.
- Manager/ Administrator -> system: product details, prices, stock updates; system -> Manager: sales and stock reports, order list.
- Bank/ payment gateway: system -> bank: payment request (card details, amount); bank -> system: payment authorisation/ rejection.
- Shipping company/ courier: system -> courier: shipping request (address, items); courier -> system: delivery status.
Assumptions: payments are made by card through the customer''s bank or a payment gateway; delivery is done by an outside courier; the manager maintains products and stock; suppliers are outside the scope of the first version.', null, '[{"point": "Definition: level-0 DFD showing the whole system as one process with external entities and the data flows between them; no data stores or internal processes (1)", "marks": 1}, {"point": "Diagram: single process ''BhutanOnlineShopping system'' in the centre (1)", "marks": 1}, {"point": "External entities: Customer, Manager/ Administrator, Bank/ payment gateway, Shipping/ courier (and suppliers) (1)", "marks": 1}, {"point": "Labelled data flows in and out, e.g. order, payment details, invoice/ confirmation, product/ stock updates, reports, payment authorisation, shipping request/ status (1.5)", "marks": 1.5}, {"point": "Assumptions stated (0.5)", "marks": 0.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, ICT", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2015-case1', 5, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C1Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C1Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I: BhutanOnlineShopping e-commerce application
The Business Association of Bhutan has recently approached you to help develop a simple e-commerce application called BhutanOnlineShopping. The system may be developed using open-source or proprietary technologies. The requirements provided by the manager of the system are not clear and many changes are expected during the course of system development. To be more adaptive, you decide to use Agile methodology to develop the system.
The database of the system must minimally capture the following information:
- Customer information has customer name, customer number, contact number, address and payment detail. The payment detail includes credit card type, card number, expiry date and bank name.
- Product information has product ID, name, description and brand.
- Stock information has product ID, quantity and unit price.
Customers can visit the BhutanOnlineShopping site and browse the available products. If they find a particular product of interest, an order is placed for the products. The purchase order detail has order number, order date, invoice number and other relevant information to sufficiently identify specific orders. The products of confirmed purchases are shipped to the customer.
Based on the above information, answer the following questions.

6. User interface (UI) design is one of the important design tasks in application development. There are many fundamentals/ principles to keep in mind while designing UIs. Provide any 5 principles of UI design. (5 marks)', '1. Consistency - the same layout, colours, terms and controls are used on every page (e.g. the ''Add to cart'' button always looks and works the same), so users learn once.
2. Simplicity and clarity - show only what is needed, with clear labels and a clean, uncluttered design and a clear visual hierarchy.
3. Feedback and visibility of system status - tell users what is happening, e.g. ''Item added to cart'', a progress indicator while paying, an order confirmation.
4. User control and freedom - users can easily go back, undo, edit the cart or cancel an order.
5. Error prevention and helpful error messages - validate input as it is typed (e.g. card expiry date), confirm important actions and explain errors in plain language with how to fix them.
(Also: recognition rather than recall - familiar icons and menus; accessibility for people with disabilities; responsive design for mobile phones; efficiency with shortcuts and search.)', null, '[{"point": "Any five principles, each briefly explained (1 each): consistency; simplicity/ clarity; visibility of system status and feedback; user control and freedom (undo, cancel); error prevention and helpful error messages; recognition rather than recall/ familiar conventions; accessibility; efficiency/ flexibility (shortcuts); visual hierarchy/ aesthetic minimal design; responsiveness to devices (5)", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, ICT", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2015-case1', 6, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C1Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C1Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II: Network for a new bank
A new bank with its headquarters in Thimphu has 4 branch offices in 4 different Dzongkhags. The bank provides the following centralised services:
- Self-inquiry facility: customers log into specified self-inquiry terminals at the branch to inquire about and view the transactions in their account.
- Anytime and anywhere banking: ATMs, which offer non-stop cash withdrawal, remittance and inquiry facilities from any of the branches.
- Telebanking: a 24-hour phone service to inquire about balances and transactions in the account.
- Electronic banking: online services for customers to inquire about their financial transactions, transfer cash and request a chequebook without visiting the bank.

1. Based on the above scenario:
(i) What are the three typical WAN topologies that can be used to connect the headquarters and the 4 branch offices? (3 marks)
(ii) What are the advantages and disadvantages of each topology? (6 marks)
(iii) What is an advantage of providing centralised services? (1 mark) (10 marks)', '(i) Three typical WAN topologies: hub-and-spoke (star), full mesh and partial mesh.
(ii) Hub-and-spoke (star): the headquarters is the hub and each branch has one link to it. Advantages - fewest links (4), lowest cost, simple to manage, central control and security at the hub, suits traffic that flows mainly between branches and HQ. Disadvantages - the hub is a single point of failure; branch-to-branch traffic must pass through the hub, adding delay; the hub link can become congested.
Full mesh: every site has a direct link to every other site (5 sites need 5 x 4 / 2 = 10 links). Advantages - highest redundancy and reliability, direct shortest paths, no single point of failure. Disadvantages - expensive (many links and router interfaces), complex to configure and manage, poor scalability as sites are added.
Partial mesh: some sites (usually HQ and important branches) have several links, others only one. Advantages - good compromise: redundancy where it is needed at lower cost than full mesh. Disadvantages - more complex than a star; sites with one link still have a single point of failure; some traffic takes indirect paths.
(iii) Centralised services keep one central database and set of servers at HQ, so every branch, ATM and online channel sees the same up-to-date account data (customers can be served from any branch), and management, security, backup and upgrades are done in one place at lower cost.', null, '[{"point": "(i) Hub-and-spoke (star), full mesh, partial mesh (1 each) (also accepted: point-to-point/ ring) (3)", "marks": 3}, {"point": "(ii) Hub-and-spoke: cheap, simple, central control vs single point of failure at hub, branch-to-branch via hub (2)", "marks": 2}, {"point": "(ii) Full mesh: maximum redundancy and direct paths vs cost and complexity, n(n-1)/2 links (= 10 for 5 sites) (2)", "marks": 2}, {"point": "(ii) Partial mesh: balance of redundancy and cost, critical sites meshed vs more complex than star, not every path direct (2)", "marks": 2}, {"point": "(iii) Any one: single central database/ consistent up-to-date data, easier management, security and backup, lower cost, any-branch service (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, ICT", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2015-case2', 1, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II: Network for a new bank
A new bank with its headquarters in Thimphu has 4 branch offices in 4 different Dzongkhags. The bank provides the following centralised services:
- Self-inquiry facility: customers log into specified self-inquiry terminals at the branch to inquire about and view the transactions in their account.
- Anytime and anywhere banking: ATMs, which offer non-stop cash withdrawal, remittance and inquiry facilities from any of the branches.
- Telebanking: a 24-hour phone service to inquire about balances and transactions in the account.
- Electronic banking: online services for customers to inquire about their financial transactions, transfer cash and request a chequebook without visiting the bank.

2. The services provided by the bank are hierarchical in nature, and the amount of data exchanged between the branch offices is negligible or non-existent. It is recommended to deploy VPNs based on Layer 2 technologies such as Frame Relay or ATM to reduce cost and routing complexity. It is also recommended to implement redundancy in the headquarters office.
(i) Explain your physical network topology with a diagram. (10 marks)
(ii) What are the disadvantages of implementing redundancy at the headquarters office? (5 marks) (15 marks)', '(i) Topology: hub-and-spoke (star) WAN. Drawing: the HQ in Thimphu in the centre, connected through the service provider''s Frame Relay/ ATM cloud to Branch 1-4 in the four Dzongkhags; each branch has one virtual circuit (PVC) to HQ.
Headquarters (hub, with redundancy): two WAN edge routers, each with a link into the provider cloud (preferably different access lines or providers), running HSRP/ VRRP so one takes over if the other fails; a pair of firewalls; two core/ distribution switches connected to each other; the data centre with the core banking server, database, ATM switch/ card server, telebanking (IVR) server and the electronic banking web servers placed in a DMZ behind the firewall; an internet link for e-banking; UPS/ generator.
Each branch (spoke): a branch router with its PVC to HQ (optionally a backup link, e.g. leased line or internet VPN), a LAN switch connecting teller PCs, self-inquiry terminals and the ATM(s).
Explanation: all services are centralised at HQ and branches hardly exchange data with each other, so every branch needs only one path to HQ - a hub-and-spoke design needs the fewest circuits and the simplest routing (a default route at each branch, static or simple routes at HQ), giving low cost. Layer-2 VPN circuits over Frame Relay/ ATM give private, dedicated logical links over a shared carrier network. Because HQ hosts every service, it is the single point on which the whole bank depends, so redundancy is put there (duplicate routers, links, firewalls, switches and power).
(ii) Disadvantages of redundancy at HQ:
1. Higher cost - duplicate routers, switches, firewalls, links and licences.
2. More complex design and configuration - failover protocols (HSRP/ VRRP), spanning tree, dynamic routing, synchronising firewalls.
3. More management and maintenance work, and staff need higher skills.
4. Risk of new problems - misconfiguration, switching loops, failover not working when needed, or split-brain.
5. Extra space, power and cooling; standby equipment is idle most of the time; and it still does not protect against a branch link or the provider cloud failing, so failover must be tested regularly.', null, '[{"point": "(i) Diagram: hub-and-spoke - HQ hub with each of 4 branches connected by a Layer-2 VPN virtual circuit (Frame Relay PVC/ ATM VC) through the provider cloud (3)", "marks": 3}, {"point": "(i) HQ redundancy: two edge routers (and/ or two WAN links/ providers), redundant firewalls and core switches, server farm (core banking, ATM switch, e-banking/ web in DMZ, IVR for telebanking), HSRP/ VRRP (3)", "marks": 3}, {"point": "(i) Branch side: router, switch, self-inquiry terminals, ATMs, staff PCs; Internet connection at HQ with firewall/ DMZ for e-banking (2)", "marks": 2}, {"point": "(i) Explanation: why hub-and-spoke suits hierarchical services and negligible branch-to-branch traffic; lower cost and simple routing (static/ default routes); redundancy only at the critical hub (2)", "marks": 2}, {"point": "(ii) Any five (1 each): higher cost of duplicate equipment and links; more complex design and configuration (HSRP/ VRRP, STP, routing); more management and maintenance effort/ skills; risk of misconfiguration, loops or failover problems; extra power, space, cooling; idle standby capacity; branches/ provider cloud still single points of failure; needs regular failover testing (5)", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, ICT", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2015-case2', 2, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II: Network for a new bank
A new bank with its headquarters in Thimphu has 4 branch offices in 4 different Dzongkhags. The bank provides the following centralised services:
- Self-inquiry facility: customers log into specified self-inquiry terminals at the branch to inquire about and view the transactions in their account.
- Anytime and anywhere banking: ATMs, which offer non-stop cash withdrawal, remittance and inquiry facilities from any of the branches.
- Telebanking: a 24-hour phone service to inquire about balances and transactions in the account.
- Electronic banking: online services for customers to inquire about their financial transactions, transfer cash and request a chequebook without visiting the bank.

3. Assume you are working as the network administrator for the bank.
(i) What are the potential security threats that you foresee for the above services? (5 marks)
(ii) Explain each of the threats, with possible solutions to mitigate or prevent the threats. (10 marks) (15 marks)', '(i) Potential threats: (1) ATM skimming and card fraud; (2) phishing and identity theft against electronic banking customers; (3) malware and ransomware on bank computers and servers; (4) denial-of-service (DoS/ DDoS) attacks on online banking and ATM services; (5) unauthorised access and password attacks, including insider misuse; (6) eavesdropping/ man-in-the-middle on WAN links; (7) social engineering through telebanking; (8) physical theft or tampering at self-inquiry terminals and ATMs.
(ii) Threats explained with solutions:
1. ATM skimming/ card fraud - criminals fit hidden card readers and cameras to ATMs to copy cards and PINs. Solutions: EMV chip cards, anti-skimming devices and PIN shields, CCTV, regular ATM inspection, transaction SMS alerts and fraud monitoring.
2. Phishing and identity theft - fake e-mails, SMS or websites trick customers into giving login details, then money is transferred. Solutions: multi-factor authentication (OTP) for logins and transfers, HTTPS with valid certificates, transaction limits, customer awareness campaigns, monitoring for fake sites.
3. Malware/ ransomware - malicious software infects PCs or servers, steals data or encrypts systems. Solutions: antivirus/ EDR, regular patching, e-mail and web filtering, restricted USB use, least privilege, offline backups and a recovery plan.
4. DoS/ DDoS - floods of traffic make e-banking or ATM services unavailable. Solutions: firewall/ IPS, rate limiting, DDoS protection from the ISP, redundant links and servers, load balancing.
5. Unauthorised access/ insider threats - weak passwords or dishonest staff access or alter accounts. Solutions: strong password policy and MFA, role-based access and least privilege, segregation of duties, audit logs and monitoring, quick removal of leavers'' accounts.
6. Eavesdropping/ man-in-the-middle - data on WAN or wireless links is intercepted. Solutions: encrypt traffic (IPsec VPN over the Frame Relay/ ATM circuits, TLS for e-banking), secure Wi-Fi (WPA2/3-Enterprise), network segmentation.
7. Social engineering on telebanking - callers pretend to be customers to obtain information. Solutions: caller verification with a telephone PIN or OTP, limiting the information given by phone, staff training, call recording.
8. Physical threats - theft or tampering with terminals, ATMs or the server room. Solutions: locked, access-controlled server room, CCTV, kiosk lock-down of self-inquiry terminals, alarms.', null, '[{"point": "(i) Any five threats named (1 each): ATM skimming/ card fraud; phishing and identity theft for e-banking; malware/ ransomware; DoS/ DDoS on online services; unauthorised access/ password attacks; insider threats; man-in-the-middle/ eavesdropping on WAN; social engineering/ vishing on telebanking; physical theft/ tampering (5)", "marks": 5}, {"point": "(ii) Each threat explained (how it affects the bank''s services) (5)", "marks": 5}, {"point": "(ii) Matching solutions: EMV chip, anti-skimming devices, CCTV; MFA, customer awareness, anti-phishing; antivirus/ EDR, patching, backups; DDoS protection, firewall/ IPS; strong authentication, least privilege, logging; encrypted VPN/ TLS; caller verification/ PIN for telebanking; physical security (5)", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, ICT", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2015-case2', 3, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II: Network for a new bank
A new bank with its headquarters in Thimphu has 4 branch offices in 4 different Dzongkhags. The bank provides the following centralised services:
- Self-inquiry facility: customers log into specified self-inquiry terminals at the branch to inquire about and view the transactions in their account.
- Anytime and anywhere banking: ATMs, which offer non-stop cash withdrawal, remittance and inquiry facilities from any of the branches.
- Telebanking: a 24-hour phone service to inquire about balances and transactions in the account.
- Electronic banking: online services for customers to inquire about their financial transactions, transfer cash and request a chequebook without visiting the bank.

4. A security policy document is a "living document" that states how to protect the company''s physical and information technology assets. The core of a security program is all about risk management.
(i) What do you understand by a "living document"? (1 mark)
(ii) What is risk management? (2 marks)
(iii) What are the basic steps of risk management? (7 marks) (10 marks)', '(i) A ''living document'' is one that is never finished: it is reviewed and updated regularly, and whenever something changes - new technology or services, new threats, new laws or regulations, incidents, or changes in the organisation - so that it always reflects current practice.
(ii) Risk management is the continuous process of identifying, assessing and prioritising risks to the organisation''s assets (information, systems, people, premises) and then applying cost-effective measures to reduce those risks to an acceptable level, monitoring them over time. It balances the cost of controls against the possible loss.
(iii) Basic steps:
1. Identify and value assets - list the bank''s assets (customer data, core banking server, ATMs, network) and their importance.
2. Identify threats - what could harm each asset (hackers, malware, fraud, fire, power failure, insiders).
3. Identify vulnerabilities - weaknesses that threats could exploit (unpatched software, weak passwords, no backup).
4. Analyse/ assess risk - estimate the likelihood and impact of each threat exploiting each vulnerability (risk = likelihood x impact).
5. Evaluate and prioritise - rank the risks and decide which are unacceptable.
6. Treat the risks - choose a response: avoid, reduce (mitigate with controls), transfer (e.g. insurance, outsourcing) or accept; implement the chosen controls (policies, firewalls, backups, training).
7. Monitor, review and communicate - track risks and controls, report to management, and repeat the process regularly as things change.', null, '[{"point": "(i) A document that is continually reviewed and updated as technology, threats, laws and the organisation change - never final (1)", "marks": 1}, {"point": "(ii) Process of identifying, assessing and prioritising risks to assets and applying cost-effective controls to reduce them to an acceptable level, then monitoring them (2)", "marks": 2}, {"point": "(iii) Steps (1 each, any seven, in order): identify/ value assets; identify threats; identify vulnerabilities; assess risk - likelihood and impact (risk analysis); evaluate/ prioritise risks; treat risks - avoid, reduce/ mitigate (controls), transfer (insurance), accept; implement controls; monitor and review/ communicate (7)", "marks": 7}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, ICT", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2015-case2', 4, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the correct statement(s) about operating systems:
A. An operating system manages the computer''s hardware and software resources.
B. Linux is an open-source operating system.
C. An operating system is a type of application software.', null, 'A and B are true; an operating system is system software, not application software, so C is false.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A and B only', true, 1), ('B', 'B and C only', false, 2), ('C', 'C only', false, 3), ('D', 'A only', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In Java web development, what happens to a JSP page before it handles its first request?', null, 'The JSP container translates the JSP into a servlet class, compiles it and then runs it like any servlet.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'It is translated into a servlet, which is then compiled', true, 1), ('B', 'It is compiled into JavaScript', false, 2), ('C', 'It is interpreted line by line by the web browser', false, 3), ('D', 'It is converted once into a static HTML file', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In the ETL process of a data warehouse, which step converts, cleans and reformats source data so that it matches the warehouse design?', null, 'Extract reads data from sources, Transform cleans and converts it, and Load writes it into the warehouse.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Archive', false, 1), ('B', 'Load', false, 2), ('C', 'Transform', true, 3), ('D', 'Extract', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'For a two-input XOR gate, the output is 1 when:', null, 'XOR (exclusive OR) gives 1 only when exactly one input is 1, i.e. when the inputs differ.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Both inputs are 0', false, 1), ('B', 'At least one input is 1', false, 2), ('C', 'Both inputs are 1', false, 3), ('D', 'The inputs are different', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following IP addresses can be assigned to a host in the network 192.168.0.0/24?', null, '192.168.0.0 is the network address and 192.168.0.255 the broadcast address of the /24; 127.0.0.1 is loopback. Hosts use .1 to .254.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '192.168.0.0', false, 1), ('B', '192.168.0.255', false, 2), ('C', '192.168.0.100', true, 3), ('D', '127.0.0.1', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
commit;

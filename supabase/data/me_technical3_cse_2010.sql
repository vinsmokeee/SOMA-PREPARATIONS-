-- ME Paper III (Technical, Computer Science & Engineering): BCSE 2010, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'computer-science-engineering', 'Computer Science & Engineering' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'computer-science-engineering') is null then raise exception 'unknown specialisation computer-science-engineering'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following mode is based on the direction of data transmission?', null, 'Simplex, half-duplex and full-duplex are modes defined by the direction of data flow; synchronous/ serial/ parallel describe timing or wiring.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science & Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Computer Science & Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Serial Transmission', false, 1), ('B', 'Parallel Transmission', false, 2), ('C', 'Synchronous Transmission', false, 3), ('D', 'Full-Duplex Transmission', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The following digital circuit using NAND gates represents which output?', null, 'X and Z pass through NANDs with joined inputs (inverters): X'' and Z''. NAND(Y, Z'') = (YZ'')''. Output = NAND(X'', (YZ'')'') = X + YZ''.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science & Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Computer Science & Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), '/papers/me/tech3-cse-2010-nand.png')
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'X'' + Y + Z''', false, 1), ('B', 'X + Y''Z', false, 2), ('C', 'X''Y + Z''', false, 3), ('D', 'X + YZ''', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The following type of image is defined as a grid whose cells are filled with colour.', null, 'A bitmap (raster) image is a grid of pixels, each filled with a colour; vector images are made of shapes defined by maths.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science & Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Computer Science & Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'printed', false, 1), ('B', 'interactive', false, 2), ('C', 'bitmap', true, 3), ('D', 'vector', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Cookies that are stored on your computer''s hard disk until they expire or you delete them are known as:', null, 'Persistent cookies stay on the disk until their expiry date or until deleted; session cookies are removed when the browser closes.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science & Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Computer Science & Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'persistent cookies', true, 1), ('B', 'first-party cookies', false, 2), ('C', 'third-party cookies', false, 3), ('D', 'session cookies', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Technician A says that a Trojan Horse is a malicious program that can replicate itself, while Technician B says that a Worm is a program whose purpose is to create a backdoor to the infected system.', null, 'A Trojan does not replicate (it hides inside a useful-looking program, often opening a backdoor); a worm''s purpose is to replicate itself across networks.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science & Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Computer Science & Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Technician A is correct', false, 1), ('B', 'Both Technician A and Technician B are correct', false, 2), ('C', 'Both Technician A and Technician B are incorrect', true, 3), ('D', 'Technician B is correct', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is NOT an example of a popular anti-virus program:', null, 'Moodle is a learning management system; McAfee, PC-cillin (Trend Micro) and Avast are anti-virus programs.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science & Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Computer Science & Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Avast', false, 1), ('B', 'Moodle', true, 2), ('C', 'McAfee', false, 3), ('D', 'PC-cilin', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following development tools are used in Software Engineering:', null, 'CASE (computer-aided software engineering) tools support analysis, design, coding and testing in software engineering.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science & Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Computer Science & Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Interactive Development Environment (IDE) Tools', false, 1), ('B', 'CAD Tools', false, 2), ('C', 'CASE Tools', true, 3), ('D', 'Decision Support System (DSS) Tools', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is true regarding computer algorithms?', null, 'An algorithm is a finite, platform-independent sequence of steps that can be traced (desk-checked) and then coded.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science & Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Computer Science & Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'is subject to tracing and coding the solution', true, 1), ('B', 'an infinite sequence of steps in determining a solution to a problem', false, 2), ('C', 'is determined by the software platform', false, 3), ('D', 'is determined by the hardware specifications', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'With reference to IP routing, which of the following methods is used to route IPv4 packets in an IPv6 network?', null, 'Tunnelling carries IPv4 packets inside IPv6 packets (and vice versa) across a network of the other version.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science & Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Computer Science & Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'phishing', false, 1), ('B', 'masking', false, 2), ('C', 'encapsulation', false, 3), ('D', 'tunneling', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which statement would be correct with regard to the following program?
int main( )
{
    float compute(float, float);
    ...
}
void run(void)
{
    float a, b, r;
    cin >> a >> b;
    r = compute(a, b);
}', null, 'compute() is declared only inside main(), so the declaration is not visible in run(); run() cannot call it (compile error: compute not declared in this scope).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science & Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Computer Science & Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'There are no errors and the code will run properly', false, 1), ('B', 'The function run( ) can invoke the function compute( )', false, 2), ('C', 'The function run( ) cannot invoke the function compute( )', true, 3), ('D', 'The function compute( ) can be invoked globally', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which OSI layer, in networking is concerned mainly with the file formats:', null, 'The presentation layer (layer 6) handles data formats, translation, encryption and compression.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science & Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Computer Science & Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'transport layer', false, 1), ('B', 'data link layer', false, 2), ('C', 'presentation layer', true, 3), ('D', 'applications layer', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following routing protocols use both vector-distance and link-state algorithms?', null, 'EIGRP is an advanced distance-vector (hybrid) protocol that also uses link-state-like features (DUAL, neighbour tables, triggered updates).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science & Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Computer Science & Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Border Gateway Protocol (BGP)', false, 1), ('B', 'Open Shortest Path First (OSPF)', false, 2), ('C', 'Routing Information Protocol (RIP)', false, 3), ('D', 'Enhanced Interior Gateway Routing Protocol (EIGRP)', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A small self-contained program used within a web application is called:', null, 'A widget is a small self-contained application embedded in a web page or web application (e.g. a weather or clock box).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science & Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Computer Science & Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'gadget', false, 1), ('B', 'wiki', false, 2), ('C', 'midget', false, 3), ('D', 'widget', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Data in the working memory of PCs are usually stored in which of the following physical forms:', null, 'Main memory (DRAM) stores each bit as charge on a tiny capacitor, refreshed regularly.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science & Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Computer Science & Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'charged capacitors', true, 1), ('B', 'LEDs', false, 2), ('C', 'polarized magnetic particles', false, 3), ('D', 'pits and lands', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following statement is incorrect with regard to operating systems:', null, 'The bootstrap (boot loader) program is stored in ROM/ firmware (BIOS/ UEFI) and loads the OS; the OS does not store it.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science & Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Computer Science & Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'it is a system software', false, 1), ('B', 'it stores the bootstrap program', true, 2), ('C', 'it is a platform for applications', false, 3), ('D', 'it manages all the resources on the computer', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Secure Hash Algorithms (SHA) maybe employed by which of the following security features:', null, 'Digital signatures hash the message with a secure hash such as SHA and sign the hash with the private key.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science & Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Computer Science & Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Digital Signature', true, 1), ('B', 'Firewall', false, 2), ('C', 'Anti-Virus', false, 3), ('D', 'WEP (Wireless Equivalent Privacy)', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on software quality metrics.

a) What do you understand by the term software quality metrics? (1 mark)', 'a) Software quality metrics are quantitative measures of the attributes of a software product, of the process that produces it, or of the project, used to judge, predict and improve its quality (for example how reliable, maintainable or defect-free it is).', null, '[{"point": "Quantitative measures of attributes of software products, processes or projects used to assess and improve quality", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science & Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Computer Science & Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-cse2010-s1', 1, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'S1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on software quality metrics.

b) Name four (4) metrics normally used and briefly describe each one of them. (4 marks)', 'b) Four common metrics: (1) Defect density - number of confirmed defects per thousand lines of code (KLOC) or per function point; lower is better. (2) Mean time to failure (MTTF)/ reliability - average operating time between failures of the running system. (3) Cyclomatic complexity (McCabe) - the number of independent paths through a module (edges - nodes + 2); high values mean code that is harder to test and maintain. (4) Test (code) coverage - percentage of statements, branches or paths exercised by the tests. Others: customer problems/ satisfaction metrics, defect removal efficiency, mean time to repair, maintainability index, function points.', null, '[{"point": "Any four, 1 mark each, named and described: defect density (defects per KLOC/ function point); mean time to failure/ reliability; cyclomatic complexity; code coverage (test coverage); customer problems/ satisfaction; maintainability index/ mean time to repair; lines of code/ function points (size); defect removal efficiency", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science & Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Computer Science & Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-cse2010-s1', 2, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'S1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on web services architecture.

a) What is n-tier technology with respect to web services architecture? (2 marks)', 'a) n-tier (multi-tier) architecture divides an application into separate layers (tiers), each with its own job, that may run on different machines and talk to each other through defined interfaces such as web service calls. Because the tiers are separate, each can be changed, scaled, secured and reused independently.', null, '[{"point": "Application split into n logical/ physical layers (tiers), each with a separate responsibility, communicating through defined interfaces; gives scalability, maintainability, security, reuse", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science & Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Computer Science & Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-cse2010-s2', 1, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'S2a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S2a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on web services architecture.

b) For a 3-tier architecture, briefly outline the functions and technologies that may be used in each tier. (3 marks)', 'b) 3-tier architecture: (1) Presentation tier - the user interface that shows data and takes input; runs in the browser or a mobile/ desktop client using HTML, CSS, JavaScript, or a mobile app. (2) Application (business logic) tier - processes requests, applies business rules and calls services; runs on a web/ application server using Java EE/ Spring, ASP.NET, PHP, Python or Node.js, exposing SOAP or REST web services. (3) Data tier - stores and retrieves data; a DBMS such as Oracle, MySQL, PostgreSQL or SQL Server, accessed through SQL/ JDBC/ ODBC.', null, '[{"point": "Presentation tier (user interface: HTML/ CSS/ JavaScript, browser, mobile app); application/ business logic tier (web/ application server: Java EE, .NET, PHP, Python, web services SOAP/ REST); data tier (DBMS: Oracle, MySQL, SQL Server, file storage) - 1 mark each", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science & Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Computer Science & Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-cse2010-s2', 2, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'S2b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S2b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on graphical user interfaces.

a) What do you understand by the term GUI? (1 mark)', 'a) A GUI (graphical user interface) lets users interact with a computer through graphical elements - windows, icons, menus, buttons and a pointer (WIMP) - instead of typing commands.', null, '[{"point": "Graphical user interface: interaction through graphical elements - windows, icons, menus, pointer (WIMP) - instead of typed commands", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science & Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Computer Science & Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-cse2010-s3', 1, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'S3a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S3a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on graphical user interfaces.

b) Name three (3) devices and describe how they may be employed for GUI. (3 marks)', 'b) (1) Mouse (or touchpad/ trackball): moves the pointer on screen to point, click, double-click and drag icons, menus and windows. (2) Touch screen: the user taps, swipes, pinches and drags directly on the displayed objects (phones, tablets, kiosks). (3) Keyboard: types text into fields and uses shortcut keys and arrow/ tab keys to move between controls. (A stylus/ pen, joystick or the display itself are also accepted.)', null, '[{"point": "Three devices, 1 mark each: mouse/ touchpad (point, click, drag), touch screen (tap, swipe, gestures), keyboard (shortcuts, text entry), stylus/ pen, joystick, trackball, monitor/ display", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science & Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Computer Science & Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-cse2010-s3', 2, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'S3b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S3b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on graphical user interfaces.

c) State an example of a non-GUI interface. (1 mark)', 'c) A command-line interface such as the MS-DOS prompt or a Unix/ Linux shell (bash), where the user types text commands.', null, '[{"point": "Command-line interface (e.g. MS-DOS, Unix/ Linux shell) or menu/ text-based or voice interface", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science & Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Computer Science & Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-cse2010-s3', 3, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'S3c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S3c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on the relational database model.

a) What do you understand by the term decomposition? (1 mark)', 'a) Decomposition is the replacement of one relation (table) by two or more smaller relations, each holding some of its attributes, in order to remove redundancy and update, insert and delete anomalies. A good decomposition is lossless (joining the parts gives back exactly the original relation) and preserves the functional dependencies.', null, '[{"point": "Decomposition: splitting a relation into two or more smaller relations to remove redundancy/ anomalies, ideally lossless-join and dependency-preserving", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science & Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Computer Science & Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-cse2010-s4', 1, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'S4a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S4a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on the relational database model.

b) Briefly describe each of the following: (i) functional dependency; (ii) 3NF (third normal form); (iii) 4NF (fourth normal form); (iv) BCNF (Boyce-Codd normal form). (4 marks)', 'b) (i) Functional dependency X -> Y: in every valid state of the relation, each value of attribute set X is associated with exactly one value of Y (e.g. StudentID -> StudentName).
(ii) 3NF: the relation is in 2NF and no non-key attribute depends transitively on the primary key (no non-key attribute depends on another non-key attribute); formally, for every FD X -> A, X is a superkey or A is part of a candidate key.
(iii) 4NF: the relation is in BCNF and has no non-trivial multivalued dependency X ->> Y unless X is a superkey (independent multi-valued facts are put in separate tables).
(iv) BCNF: a stronger form of 3NF - for every non-trivial functional dependency X -> Y, X must be a superkey (every determinant is a candidate key).', null, '[{"point": "(i) FD X -> Y: each value of X determines exactly one value of Y; (ii) 3NF: in 2NF and no transitive dependency of a non-key attribute on the key; (iii) 4NF: in BCNF and no non-trivial multivalued dependency; (iv) BCNF: for every non-trivial FD X -> Y, X is a superkey - 1 mark each", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science & Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Computer Science & Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-cse2010-s4', 2, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'S4b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S4b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S4b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 1: Bhutan Board Products Limited (BBPL) wants to go online.
You are an information technology (IT) consultant to Bhutan Board Products Limited (BBPL), a major particle board manufacturer and distributor. Its products include graded plain and pre-laminated particleboards and knockdown furniture. BBPL has been in business for over 30 years and sells more than Nu. 200 lakhs worth of board products each year to over 1000 customers. BBPL''s customers are located all over the world, but most are in India and Bhutan.
Pema Wangdi, BBPL''s director of sales, has retained you to help him with a new marketing idea. He has read about other companies that have created Web portal sites for customers, and he is interested in developing a portal site that BBPL could operate with three other companies that sell products (such as timber, equipment, chemicals) and services (such as design, standardization, transportation and distribution) that are complementary to BBPL products. The portal would provide BBPL customers with a Web site at which they could buy BBPL products, buy the products of three BBPL strategic partners, and obtain information about current trends in industrial design and technologies with regard to particle board products. The portal site would also include a second-hand furniture area in which BBPL customers could list used furniture for sale. Pema believes that giving customers a convenient way to liquidate old furniture will make it easier for his sales representatives to sell new products to those customers.
Pema has put together an internal team to examine the feasibility of the portal site, including key employees from BBPL Sales, Finance, Product Engineering, and IT Service departments. The team has identified several security and design issues which need to be finalized before deploying the portal. Pema would like you to help the team understand how the overall design (Web Service Architecture) should be done and also understand two security technologies, namely, digital certificates and encryption, and how these techniques might be used in BBPL''s proposed portal site.

Question 1: Prepare a briefing report of about 200 words (excluding diagrams/ sketches) for the BBPL portal team describing your overall design of the portal. The report should explain the technologies and describe the applications/ services that the portal is expected to provide. (25 marks)', 'Briefing report - BBPL customer portal design.
Architecture: a three-tier web service architecture. (1) Presentation tier - a responsive website (HTML5, CSS, JavaScript) for browsers and mobiles. (2) Application tier - web and application servers (e.g. Apache/ Nginx with Java, .NET or PHP) behind a firewall and load balancer; business logic is exposed as web services (REST/ SOAP with JSON/ XML) so that the three partner companies'' systems can publish their catalogues, prices and stock and receive orders automatically. (3) Data tier - a relational database (e.g. MySQL/ Oracle) holding customers, products, orders and listings, with daily backups. The portal is hosted in a secure data centre or cloud, with HTTPS throughout.
Services: customer registration and single sign-on; a combined catalogue with search for BBPL and partner products; shopping cart, online ordering and a payment gateway, with orders routed to the right company; order tracking and invoices; partner services (design, transport, distribution) bookable online; a content section on trends in industrial design and particle-board technology (managed with a CMS); a second-hand furniture area where customers list used furniture with photos, moderated by BBPL, linked to offers on new products; customer support (FAQ, enquiry forms) and sales reports for management.
(Diagram: users -> Internet -> firewall -> web server -> application server/ web services <-> partners'' systems; application server -> database server.)', null, '[{"point": "Architecture: multi-tier (presentation - web/ application - database) web service architecture, with a diagram; hosting, load balancing, DMZ/ firewall", "marks": 7}, {"point": "Integration with the three partners: web services/ APIs (REST/ SOAP, XML/ JSON), shared catalogue, single sign-on, order routing to each partner", "marks": 5}, {"point": "Applications/ services: customer registration/ login, product catalogue and search, shopping cart and online ordering/ payment, order tracking, partner storefronts, design and technology news/ content section, second-hand furniture listing (classifieds) with moderation, customer support", "marks": 8}, {"point": "Technologies named sensibly (web server, application platform, DBMS, CMS, payment gateway, HTTPS) and report format/ clarity within about 200 words", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 25,
    2700, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Marks set by Claude (none printed): two required parts, 25 marks each. Diagrams may be uploaded as photos."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science & Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Computer Science & Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-cse2010-case1', 1, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 15.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 6.0, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 4.0, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 1: Bhutan Board Products Limited (BBPL) wants to go online.
You are an information technology (IT) consultant to Bhutan Board Products Limited (BBPL), a major particle board manufacturer and distributor. Its products include graded plain and pre-laminated particleboards and knockdown furniture. BBPL has been in business for over 30 years and sells more than Nu. 200 lakhs worth of board products each year to over 1000 customers. BBPL''s customers are located all over the world, but most are in India and Bhutan.
Pema Wangdi, BBPL''s director of sales, has retained you to help him with a new marketing idea. He has read about other companies that have created Web portal sites for customers, and he is interested in developing a portal site that BBPL could operate with three other companies that sell products (such as timber, equipment, chemicals) and services (such as design, standardization, transportation and distribution) that are complementary to BBPL products. The portal would provide BBPL customers with a Web site at which they could buy BBPL products, buy the products of three BBPL strategic partners, and obtain information about current trends in industrial design and technologies with regard to particle board products. The portal site would also include a second-hand furniture area in which BBPL customers could list used furniture for sale. Pema believes that giving customers a convenient way to liquidate old furniture will make it easier for his sales representatives to sell new products to those customers.
Pema has put together an internal team to examine the feasibility of the portal site, including key employees from BBPL Sales, Finance, Product Engineering, and IT Service departments. The team has identified several security and design issues which need to be finalized before deploying the portal. Pema would like you to help the team understand how the overall design (Web Service Architecture) should be done and also understand two security technologies, namely, digital certificates and encryption, and how these techniques might be used in BBPL''s proposed portal site.

Question 2: Prepare a security report (about 200 words) for the portal team explaining (i) digital certificates and (ii) encryption. The report may include diagrams and sketches, and should describe at least two applications on the portal where these technologies will be used. (25 marks)', 'Security report - BBPL portal.
(i) Digital certificates: a digital certificate is an electronic ''identity card'' issued by a trusted certificate authority (CA). It contains the owner''s name (e.g. www.bbpl.bt), the owner''s public key, the validity period and the CA''s digital signature (X.509 standard). A browser checks the CA''s signature to confirm that it is really talking to BBPL''s server and not an impostor. Certificates can also identify partner systems and, if needed, users.
(ii) Encryption: encryption turns readable data (plaintext) into unreadable ciphertext using a key, so only holders of the right key can read it. Symmetric encryption (e.g. AES) uses one shared secret key and is fast; asymmetric (public-key) encryption (e.g. RSA) uses a public key to encrypt and a private key to decrypt. SSL/TLS uses the certificate''s public key to agree a session key, then encrypts the session with fast symmetric encryption.
Applications on the portal: (1) HTTPS (TLS with BBPL''s certificate) on all pages, especially customer login, the shopping cart and online payment, protecting passwords and card details; (2) secure web-service links between the portal and the three partners'' systems using certificates on both sides (mutual TLS) and signed, encrypted order messages; (3) encryption of stored customer data and backups; (4) digitally signed invoices and order confirmations.
(Diagram: browser <-> TLS handshake (certificate check, key exchange) <-> BBPL web server.)', null, '[{"point": "(i) Digital certificate: electronic document issued by a certificate authority (CA) binding a public key to an identity (X.509: owner, public key, CA signature, validity); used to authenticate the server/ users, trust chain", "marks": 8}, {"point": "(ii) Encryption: converting plaintext to ciphertext with a key; symmetric (same key, e.g. AES) and asymmetric/ public-key (public/ private key pair, e.g. RSA); how SSL/ TLS combines them", "marks": 8}, {"point": "At least two portal applications: HTTPS/ TLS for login and checkout/ payment; encrypted storage of customer and payment data; secure partner web-service exchange (mutual TLS, signed messages); digital signatures on orders/ invoices; secure email", "marks": 6}, {"point": "Diagram/ clarity", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 25,
    2700, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Marks set by Claude (none printed): two required parts, 25 marks each. Diagrams may be uploaded as photos."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science & Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Computer Science & Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-cse2010-case1', 2, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 15.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 6.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 4.0, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 2: Daejong Honda Motors Bhutan wants a Customer Information System.
Daejong Motors Bhutan specializes in selling new vehicles from Honda. The company advertises in local newspapers and also is listed as an authorized dealer on the Honda Web site and major web sites for auto buyers. The company benefits from good local word of mouth reputation and name recognition and is a leading source of Honda vehicles in Bhutan.
When a prospective customer enters the showroom, he or she is greeted by a Daejong sales representative who fills out a form with information such as the prospective customer''s name, address, telephone number, date of visit, and model and make of vehicle in which he or she is interested. The representative also asks where the prospect heard about Daejong - whether it was a newspaper ad, the Web, or word of mouth - and notes this information down on the form.
If the customer decides to purchase an auto, the dealer fills out a bill of sale form, listing the vehicle identification number, vehicle make and model, colour, options selected, the base price, total price, and date of purchase along with the purchaser''s name, address and telephone number. Both forms are filed in manual folders - one for sales prospects and another for actual purchases.
Daejong does not feel it knows enough about its customers. It cannot easily identify repeat customers at its dealership and also cannot determine which prospects have made purchases. It also cannot identify which channels of advertising are working for them and also cannot tell which cars customers preferred most.

Question 1: Prepare a systems analysis report detailing Daejong''s problem and a system solution that can be implemented using database management software. Your report should include: (i) description of the problem and its organisational and business impact; (ii) proposed solution, solution objectives and solution feasibility; (iii) costs and benefits of the solution you have selected (the company has a few PCs, Internet access and a full suite of desktop productivity tools); (iv) information requirements to be addressed by the solution; (v) management, organisation and technology issues to be addressed by the solution, including changes in business processes. (25 marks)', '(i) Problem: prospect forms and bills of sale are kept in two separate manual folders with no link between them. Daejong cannot tell which prospects bought a car, cannot recognise repeat customers, does not know which advertising channel (newspaper, web, word of mouth) brings buyers, and cannot see which models, colours and options are most popular. Impact: advertising money may be wasted, follow-up of prospects is weak, repeat and loyal customers are not recognised, stock ordering is guesswork, and sales are lost to competitors.
(ii) Solution: a customer information system built on a desktop DBMS (e.g. Microsoft Access, already in the office suite) that records every customer, every showroom visit and every sale, linked by customer ID. Objectives: identify repeat customers and converted prospects; measure the response to each advertising channel; find the most preferred models; support follow-up and marketing. Feasibility: technically feasible with the existing PCs and software; economically feasible because costs are low; operationally feasible because sales staff already collect the same data on forms - they only need to key it in.
(iii) Costs: database design and development (in-house or a consultant), data entry of past forms, staff training, a backup device, small ongoing maintenance; no new hardware or licences needed. Benefits: better-targeted advertising budget, higher conversion of prospects, more repeat sales, better stock planning, faster reports for management - benefits that clearly outweigh the small cost.
(iv) Information requirements: customer details; visit date, models of interest and source of the lead; sales with vehicle details and prices; reports of prospects who did/ did not buy, repeat customers, sales and prospects by advertising source, most popular models/ colours/ options, and sales by month.
(v) Management: managers must support the project, decide how the reports will be used and who owns the data. Organisation: new business process - the sales representative enters each visit and sale directly into the system (or the same day); data-quality checks; staff training; protecting customer privacy. Technology: choice of DBMS, form and report design, a shared database on a network or single PC, regular backup and password protection; later move to a web-based CRM if the business grows.', null, '[{"point": "(i) Problem: manual paper files, data not linked; cannot identify repeat customers, prospects who bought, effective advertising channels, preferred models; impact - wasted advertising, lost sales, poor customer service", "marks": 5}, {"point": "(ii) Solution: customer information database (e.g. MS Access/ desktop DBMS) linking prospects and sales; objectives; technical, economic and operational feasibility", "marks": 5}, {"point": "(iii) Costs (software already available/ low, design time, data entry, training, maintenance) and benefits (targeted marketing, more sales, repeat business, better reports)", "marks": 5}, {"point": "(iv) Information requirements: which prospects bought, repeat customers, sales by advertising source, most popular models/ colours/ options, conversion rates, sales by period", "marks": 5}, {"point": "(v) Management (support, data ownership), organisation (new procedures: enter every visit and sale into the database, data quality, training, privacy) and technology (DBMS, PCs, backup, security) issues", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 25,
    2700, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Marks set by Claude (none printed): two required parts, 25 marks each. Database design and sample records may be uploaded as photos."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science & Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Computer Science & Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-cse2010-case2', 1, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 15.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 6.0, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 4.0, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 2: Daejong Honda Motors Bhutan wants a Customer Information System.
Daejong Motors Bhutan specializes in selling new vehicles from Honda. The company advertises in local newspapers and also is listed as an authorized dealer on the Honda Web site and major web sites for auto buyers. The company benefits from good local word of mouth reputation and name recognition and is a leading source of Honda vehicles in Bhutan.
When a prospective customer enters the showroom, he or she is greeted by a Daejong sales representative who fills out a form with information such as the prospective customer''s name, address, telephone number, date of visit, and model and make of vehicle in which he or she is interested. The representative also asks where the prospect heard about Daejong - whether it was a newspaper ad, the Web, or word of mouth - and notes this information down on the form.
If the customer decides to purchase an auto, the dealer fills out a bill of sale form, listing the vehicle identification number, vehicle make and model, colour, options selected, the base price, total price, and date of purchase along with the purchaser''s name, address and telephone number. Both forms are filed in manual folders - one for sales prospects and another for actual purchases.
Daejong does not feel it knows enough about its customers. It cannot easily identify repeat customers at its dealership and also cannot determine which prospects have made purchases. It also cannot identify which channels of advertising are working for them and also cannot tell which cars customers preferred most.

Question 2: On the basis of the requirements you have identified, design the database and populate it with a few records per table. Show how the new system you have created would use this database to generate queries and reports that would be of most interest to the Daejong management. (25 marks)', 'Design (PK = primary key, FK = foreign key):
CUSTOMER (CustomerID PK, Name, Address, Phone)
MODEL (ModelID PK, Make, ModelName)
VISIT (VisitID PK, CustomerID FK, VisitDate, ModelID FK, LeadSource [''Newspaper'', ''Web'', ''Word of mouth''])
SALE (SaleID PK, CustomerID FK, VIN, ModelID FK, Colour, Options, BasePrice, TotalPrice, SaleDate)
Relationships: one customer has many visits and many sales; one model appears in many visits and sales.
Sample records: CUSTOMER - (C1, Karma Dorji, Thimphu, 17xxxxxx), (C2, Sonam Wangmo, Paro, 17xxxxxx), (C3, Tashi Penjor, Phuentsholing, 77xxxxxx). MODEL - (M1, Honda, City), (M2, Honda, CR-V), (M3, Honda, Jazz). VISIT - (V1, C1, 2010-03-02, M2, Web), (V2, C2, 2010-03-05, M1, Newspaper), (V3, C3, 2010-04-10, M3, Word of mouth), (V4, C1, 2010-06-01, M1, Web). SALE - (S1, C1, VIN001, M2, Silver, Sunroof, 1,800,000, 1,950,000, 2010-03-20), (S2, C3, VIN002, M3, Red, None, 900,000, 920,000, 2010-04-15), (S3, C1, VIN003, M1, White, Alloy wheels, 1,100,000, 1,160,000, 2010-06-10).
Queries and reports for management:
1. Repeat customers: SELECT c.Name, COUNT(*) AS Purchases FROM Customer c JOIN Sale s ON c.CustomerID = s.CustomerID GROUP BY c.Name HAVING COUNT(*) > 1; (Karma Dorji, 2).
2. Prospects who bought / did not buy: visits joined to sales on CustomerID (LEFT JOIN, where Sale is NULL = not converted) - list for follow-up calls.
3. Effectiveness of advertising: number of visits and number of resulting sales grouped by LeadSource, with the conversion rate (sales/ visits) - shows which channel works.
4. Most preferred models/ colours: COUNT of sales grouped by ModelName (and Colour), sorted descending.
5. Monthly sales report: total sales value and number of cars by month.
These reports, run from saved queries in the DBMS, give management the customer knowledge it lacked.', null, '[{"point": "Table design with keys: Customer (CustomerID PK, name, address, phone), Vehicle/ Model (ModelID PK, make, model), Visit/ Prospect (VisitID PK, CustomerID FK, date, ModelID FK, LeadSource), Sale (SaleID PK, CustomerID FK, VIN, ModelID FK, colour, options, base price, total price, date); relationships (one-to-many) shown", "marks": 9}, {"point": "A few sample records per table, consistent with the keys", "marks": 5}, {"point": "Queries/ reports with SQL or query-design description: repeat customers (count of sales per customer > 1); prospects who bought (join visits and sales); sales/ prospects by lead source (conversion rate); most popular models/ colours; monthly sales", "marks": 9}, {"point": "Clarity of design and presentation", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 25,
    2700, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Marks set by Claude (none printed): two required parts, 25 marks each. Database design and sample records may be uploaded as photos."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science & Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Computer Science & Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-cse2010-case2', 2, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 15.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 6.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 4.0, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a relational database table, each column (field) represents', null, 'Rows (tuples/ records) are entity instances; columns (fields) are attributes, each with a data type and length.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science & Engineering): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'an attribute of the entity', true, 1), ('B', 'an index', false, 2), ('C', 'a relationship between tables', false, 3), ('D', 'a record', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'By De Morgan''s theorem, the complement of the Boolean expression AB + C is', null, '(AB + C)'' = (AB)''C'' = (A'' + B'')C''.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science & Engineering): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A''B''C''', false, 1), ('B', '(A'' + B'')C''', true, 2), ('C', 'A''B'' + C''', false, 3), ('D', '(A + B)C', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In C++, an enum (enumeration) type is used to', null, 'enum Colour {RED, GREEN, BLUE}; gives the names RED = 0, GREEN = 1, BLUE = 2 - named integral constants that make code readable.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science & Engineering): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'allocate memory dynamically', false, 1), ('B', 'convert numbers into text', false, 2), ('C', 'define a set of named integer constants', true, 3), ('D', 'store floating-point numbers', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A routed network is said to have converged when', null, 'Convergence is reached when routing protocols have exchanged updates and every router agrees on the best routes; fast convergence reduces outages.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science & Engineering): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'the routing tables are empty', false, 1), ('B', 'all routers have the same, consistent view of the network topology and routes', true, 2), ('C', 'every packet takes the longest path', false, 3), ('D', 'all links run at the same speed', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Intel''s Hyper-Threading technology allows', null, 'Hyper-Threading (simultaneous multithreading) makes each physical core appear as two logical processors that share its execution units.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science & Engineering): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'two processors to share one cache only', false, 1), ('B', 'the clock speed to double', false, 2), ('C', 'the CPU to run without an operating system', false, 3), ('D', 'one physical core to run two threads at the same time', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'FM radio broadcasts at about 88-108 MHz fall in which band of the radio spectrum?', null, 'VHF covers 30-300 MHz; HF is 3-30 MHz, UHF 300 MHz-3 GHz and SHF 3-30 GHz.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science & Engineering): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'N6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'UHF', false, 1), ('B', 'VHF', true, 2), ('C', 'HF', false, 3), ('D', 'SHF', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In ''push'' technology on the internet,', null, 'Push: the server initiates delivery (push notifications, push email); pull: the client requests content (web browsing, RSS polling).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science & Engineering): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'N7', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'only email can be used', false, 1), ('B', 'content is printed automatically', false, 2), ('C', 'the server sends new content to the client without a request each time', true, 3), ('D', 'the user must request every update', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'When a function is called by value in C, the called function receives', null, 'Call by value copies the argument; changes inside the function do not affect the caller. Passing a pointer (address) lets the function change the original.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science & Engineering): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'N8', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'a copy of the value of the argument', true, 1), ('B', 'a reference to a global variable', false, 2), ('C', 'the address of the argument', false, 3), ('D', 'nothing', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The maximum segment length of 100BASE-TX Ethernet over Category 5 unshielded twisted-pair cable is', null, 'Twisted-pair Ethernet (10/100/1000BASE-T) allows 100 m per segment; longer runs need a switch/ repeater or fibre.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science & Engineering): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'N9', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '500 m', false, 1), ('B', '100 m', true, 2), ('C', '2 km', false, 3), ('D', '10 m', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which interface replaced parallel ATA (PATA/ IDE) for connecting hard disks in desktop PCs?', null, 'Serial ATA (SATA) replaced the parallel IDE/ ATA interface from the mid-2000s.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science & Engineering): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'N10', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'SCSI', false, 1), ('B', 'SATA', true, 2), ('C', 'PS/2', false, 3), ('D', 'USB 1.1', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is a clustering (unsupervised) data mining technique?', null, 'k-means groups data into k clusters without labels; decision trees, regression and naive Bayes are supervised methods.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science & Engineering): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'N11', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'k-means', true, 1), ('B', 'linear regression', false, 2), ('C', 'decision tree', false, 3), ('D', 'naive Bayes classifier', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'WiMAX broadband wireless access is defined by which IEEE standard?', null, 'IEEE 802.16 is WiMAX; 802.3 is Ethernet, 802.11 Wi-Fi and 802.15 wireless PAN (e.g. Bluetooth).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science & Engineering): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'N12', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '802.3', false, 1), ('B', '802.15', false, 2), ('C', '802.11', false, 3), ('D', '802.16', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A device driver is', null, 'A device driver translates OS requests into commands for a particular device (printer, network card, disk) and handles its interrupts.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science & Engineering): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'N13', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'a database of registry keys', false, 1), ('B', 'a program that lets the operating system communicate with a hardware device', true, 2), ('C', 'a user who installs hardware', false, 3), ('D', 'a compiler for assembly language', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Java programs connect to relational databases through the standard API called', null, 'JDBC (Java Database Connectivity) provides drivers, connections, statements and result sets for SQL databases.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science & Engineering): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'N14', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'JDBC', true, 1), ('B', 'JSP', false, 2), ('C', 'JVM', false, 3), ('D', 'AWT', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N14';
commit;

-- ME Paper III (Technical, ICT): BCSE 2022, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'ict', 'ICT' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'ict') is null then raise exception 'unknown specialisation ict'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'If ROSE is coded as 6821, CHAIR is coded as 73456, and PREACH is coded as 961473, then what will be the code for SEARCH?', null, 'Letter codes from the three words: S=2, E=1, A=4, R=6, C=7, H=3, so SEARCH = 214673.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, ICT", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '214673', true, 1), ('B', '214763', false, 2), ('C', '216473', false, 3), ('D', '246173', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Find the value of x in 42 : 20 :: 64 : x', null, '42/2 - 1 = 20, so 64/2 - 1 = 31.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, ICT", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '33', false, 1), ('B', '32', false, 2), ('C', '34', false, 3), ('D', '31', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What tag is used in html to display a web page inside a web page?', null, '<iframe> embeds another web page.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, ICT", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '<iframe>', true, 1), ('B', '<page>', false, 2), ('C', '<content>', false, 3), ('D', '<aside>', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Select the correct selector to hide an element with id="test"?', null, 'jQuery selects an id with ''#'': $("#test").hide().', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, ICT", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '$(".test").hide()', false, 1), ('B', '$("$test").hide()', false, 2), ('C', '$("test").hide()', false, 3), ('D', '$("#test").hide()', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Convert the given infix notation into postfix notation.
((a + b) * c) - d', null, '(a + b) → ab+; × c → ab+c*; - d → ab+c*d-.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, ICT", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'abc+c*d', false, 1), ('B', 'ab + c * d -', true, 2), ('C', 'a+bc*-d', false, 3), ('D', 'a + b * cd -', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following range of IP addresses is Class C?', null, 'Class C covers 192.0.0.0-223.255.255.255; 172.16 and 128.13 are class B.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, ICT", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '172.16.x.x', false, 1), ('B', '192.168.x.x', true, 2), ('C', 'All of the above', false, 3), ('D', '128.13.x.x', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is the HTML Comments?', null, 'HTML comments are written <!-- comment -->.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, ICT", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '<!-- -->', true, 1), ('B', '</-- -->', false, 2), ('C', '<?-- -->', false, 3), ('D', '<!-- --!>', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the octal equivalent of decimal 425?', null, '425 = 6 × 64 + 5 × 8 + 1, so 651 in octal.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, ICT", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '643', false, 1), ('B', '652', false, 2), ('C', '651', true, 3), ('D', '654', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '____________is a collection of similar data elements stored at contiguous memory locations.', null, 'An array stores elements of the same type in contiguous memory.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, ICT", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Array', true, 1), ('B', 'List', false, 2), ('C', 'Collection', false, 3), ('D', 'None of the above', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is one gigabyte equivalent to?', null, '1 GB = 1024 MB (binary units).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, ICT", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1024 KB', false, 1), ('B', '1024 GB', false, 2), ('C', '1024 MB', true, 3), ('D', '1024 BITS', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is/are major issues arising out of the growing reliance on information technology?
i. Profitability
ii. Security threats
iii. Privacy concerns
Choose the correct option:', null, 'Security threats and privacy concerns; profitability is not an issue of reliance on IT.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, ICT", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'All of the above', false, 1), ('B', 'i and iii Only', false, 2), ('C', 'i and ii Only', false, 3), ('D', 'ii and iii Only', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A variable which is declared inside a method is called ___________ variable.', null, 'A variable declared inside a method is local to it.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, ICT", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Private', false, 1), ('B', 'Static', false, 2), ('C', 'Local', true, 3), ('D', 'Public', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In OOP, when two or more methods in the same class have the same name but different parameters, it is called:', null, 'Same name, different parameters in one class = method overloading.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, ICT", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Overloading', true, 1), ('B', 'Overriding', false, 2), ('C', 'Multiplexing', false, 3), ('D', 'Duplexing', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is NOT the mobile app development framework?', null, 'Laravel is a PHP web framework; Ionic, Flutter and React Native build mobile apps.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, ICT", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Flutter', false, 1), ('B', 'Laravel', true, 2), ('C', 'React Native', false, 3), ('D', 'Ionic', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which topology combines characteristics of linear bus and star topologies?', null, 'A tree topology links star-configured groups along a bus backbone.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, ICT", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Mesh topology', false, 1), ('B', 'A hybrid topology', false, 2), ('C', 'A tree topology', true, 3), ('D', 'Ring topology', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'How many hosts/machines can be attached to a network using a class B address?', null, 'Class B has 16 host bits: 2¹⁶ - 2 = 65,534 hosts.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, ICT", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '256', false, 1), ('B', '128', false, 2), ('C', '65534', true, 3), ('D', '16,777,212', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Mapping of name to an IP address is done by:', null, 'DNS maps names to IP addresses (ARP maps IP to MAC).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, ICT", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Reverse address resolution protocol', false, 1), ('B', 'Ethernet', false, 2), ('C', 'Address Resolution Protocol', false, 3), ('D', 'Domain Name Server', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What are the subnet masks in dotted decimal notation for /20 networks?', null, '/20 = 11111111.11111111.11110000.00000000 = 255.255.240.0.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, ICT", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '255.255.255.0', false, 1), ('B', '255.255.240.0', true, 2), ('C', '255.255.252.0', false, 3), ('D', '255.255.254.0', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '____________ means that the data contained in the database is both accurate and consistent.', null, 'Data integrity is the accuracy and consistency of stored data.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, ICT", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Data Checking', false, 1), ('B', 'Data Integrity', true, 2), ('C', 'Data Mining', false, 3), ('D', 'Data Binding', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the odd tag of the HTML:', null, '<table>, <td> and <tr> are table tags; <form> is not.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, ICT", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'tr', false, 1), ('B', 'td', false, 2), ('C', 'table', false, 3), ('D', 'form', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A table column that contains values that are primary-key values in another table.', null, 'A foreign key holds primary-key values of another table.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, ICT", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Primary Key', false, 1), ('B', 'Foreign Key', true, 2), ('C', 'Value Key', false, 3), ('D', 'Relation Key', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'If a relation has several candidate keys, one is chosen arbitrarily to be the __________ key.', null, 'The candidate key chosen is the primary key.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, ICT", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Foreign', false, 1), ('B', 'Candidate', false, 2), ('C', 'Secondary', false, 3), ('D', 'Primary', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a hierarchical database, the parent-child relationship is:', null, 'In a hierarchical model each parent can have many children, each child one parent.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, ICT", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Many to Many', false, 1), ('B', 'Many to one', false, 2), ('C', 'One to Many', true, 3), ('D', 'One to one', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A sorting algorithm which can prove to be a best time algorithm in one case and a worst time algorithm at another time:', null, 'Quick sort is O(n log n) on average/ best but O(n²) in the worst case.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, ICT", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Heap Sort', false, 1), ('B', 'All of the above', false, 2), ('C', 'Quick Sort', true, 3), ('D', 'Selection Sort', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is the feature of queue?', null, 'A queue is first in, first out.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, ICT", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'LIFO', false, 1), ('B', 'LILO', false, 2), ('C', 'FILO', false, 3), ('D', 'FIFO', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A new technology which provides the ability to create an artificial world and have people interact with it is called:', null, 'Virtual reality creates an artificial world users interact with.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, ICT", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '3D Reality', false, 1), ('B', 'Virtual Reality', true, 2), ('C', 'Tele-virtuality', false, 3), ('D', 'Tele-communication', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'As network administrator, what is the subnet mask that allows 510 hosts given the IP address 172.30.0.0?', null, '510 hosts need 9 host bits (2⁹ - 2 = 510): /23 = 255.255.254.0.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, ICT", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '255.255.254.0', true, 1), ('B', '255.255.248.0', false, 2), ('C', '255.255.252.0', false, 3), ('D', '255.255.0.0', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 1. Complete the following C program to sort the given array. (10 marks)
void main ()
{
  int SIZE = 10;
  int inputArray[SIZE] = {10, 23, 14, 12, 9, 4, 11, 5, 1, 2};
  //Declare required variables below (3 marks)
  .......
  //Write outer loop (1 mark)
  {
    //Write inner loop (1 mark)
    {
      //Complete condition check (1 mark)
      if(inputArray[?] > inputArray[?])
      {
        //Write code to swap numbers (3 marks)
      }
    } // inner loop end
  } //outer loop end
  //Print the sorted array (1 mark)
  .....
}', 'Bubble sort (ascending):
#include <stdio.h>
#define SIZE 10          /* standard C cannot initialise an array whose size is a variable */
int main(void)
{
    int inputArray[SIZE] = {10, 23, 14, 12, 9, 4, 11, 5, 1, 2};
    int i, j, temp;                                  /* required variables */
    for (i = 0; i < SIZE - 1; i++)                   /* outer loop: one pass per element */
    {
        for (j = 0; j < SIZE - 1 - i; j++)           /* inner loop: compare neighbours */
        {
            if (inputArray[j] > inputArray[j + 1])   /* condition check */
            {
                temp = inputArray[j];                /* swap */
                inputArray[j] = inputArray[j + 1];
                inputArray[j + 1] = temp;
            }
        }
    }
    for (i = 0; i < SIZE; i++)                       /* print the sorted array */
        printf("%d ", inputArray[i]);
    return 0;
}
Output: 1 2 4 5 9 10 11 12 14 23', null, '[{"point": "Declare loop counters and a temporary variable: int i, j, temp; (3)", "marks": 3}, {"point": "Outer loop: for (i = 0; i < SIZE - 1; i++) (1)", "marks": 1}, {"point": "Inner loop: for (j = 0; j < SIZE - 1 - i; j++) (1)", "marks": 1}, {"point": "Condition: if (inputArray[j] > inputArray[j + 1]) (1)", "marks": 1}, {"point": "Swap: temp = inputArray[j]; inputArray[j] = inputArray[j + 1]; inputArray[j + 1] = temp; (3)", "marks": 3}, {"point": "Print with a loop: for (i = 0; i < SIZE; i++) printf(\"%d \", inputArray[i]); (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, ICT", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2022-part2', 1, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'S1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'S1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'S1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 2. What is DNS and IP? How are they related to each other, give one example? (2 + 2 + 1 marks)', 'DNS (Domain Name System) is the internet''s hierarchical, distributed naming system that translates human-readable domain names into IP addresses (and back, in reverse lookups). An IP address (Internet Protocol address) is the numeric logical address that identifies a device on a network so that packets can be routed to it - IPv4 is 32 bits (e.g. 192.168.1.10), IPv6 128 bits. Relation: people use names, computers use IP addresses; when a user types a domain name, the computer asks a DNS server, which returns the matching IP address, and the browser then connects to that IP address. Example: typing www.google.com - DNS returns an address such as 142.250.183.4 and the browser connects to it (seen with nslookup www.google.com).', null, '[{"point": "DNS: Domain Name System - hierarchical, distributed system that translates domain names into IP addresses (2)", "marks": 2}, {"point": "IP: Internet Protocol address - numeric logical address identifying a device on a network (IPv4 32-bit, IPv6 128-bit); IP routes packets (2)", "marks": 2}, {"point": "Relation and example: DNS resolves the name to the IP address the computer then uses, e.g. www.google.com → 142.250.x.x, or nslookup a site (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, ICT", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2022-part2', 2, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'S2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'S2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 3. What do the following acronyms stand for? (5 marks)
a) DHCP
b) DNS
c) FQDN
d) WWW
e) ERP', 'a) DHCP - Dynamic Host Configuration Protocol.
b) DNS - Domain Name System (or Domain Name Server).
c) FQDN - Fully Qualified Domain Name.
d) WWW - World Wide Web.
e) ERP - Enterprise Resource Planning.', null, '[{"point": "a) DHCP - Dynamic Host Configuration Protocol (1)", "marks": 1}, {"point": "b) DNS - Domain Name System (1)", "marks": 1}, {"point": "c) FQDN - Fully Qualified Domain Name (1)", "marks": 1}, {"point": "d) WWW - World Wide Web (1)", "marks": 1}, {"point": "e) ERP - Enterprise Resource Planning (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, ICT", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2022-part2', 3, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'S3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'S3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Recently one of the offices was set up with a new management team to provide public services. The management decided to have the following features in the database system:
- Online system to be developed, where users can lodge the appointment for the service.
- Publish public information and announcements on the site by webmaster.
- System should have secure user registration and integrated with the external system for validation.
- Different level of system users with different privileges to be maintained.
Based on the above requirements, answer the following questions.

1. Design/ sketch the master template page of the website containing: logo, header, footer, menus, main content, news link, vacancy link. (10 marks)', 'Sketch (drawn as boxes): Header across the top - office logo on the left, site name, search box and Login/Register on the right. Navigation menu bar below it - Home, Services, Book an Appointment, Announcements, Downloads, About Us, Contact. Body in two columns - main content area (welcome text, service information, appointment form or the page''s content) and a side bar with ''Latest News'' links and ''Vacancies'' links (and quick links). Footer across the bottom - address, phone, email, social media links, privacy policy, copyright and ''last updated''. The same master template (header, menu, footer) is reused on every page, and the layout is responsive for mobile phones.', null, '[{"point": "Header with logo, site title and login/ register button; main navigation menu (Home, Services, Book appointment, Announcements, About, Contact)", "marks": 4}, {"point": "Main content area (welcome/ service information, appointment form or listings), side panel/ section with News and Vacancy links", "marks": 4}, {"point": "Footer (contact details, links, copyright, privacy policy); clear labelled layout, responsive", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, ICT", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2022-case1', 1, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Recently one of the offices was set up with a new management team to provide public services. The management decided to have the following features in the database system:
- Online system to be developed, where users can lodge the appointment for the service.
- Publish public information and announcements on the site by webmaster.
- System should have secure user registration and integrated with the external system for validation.
- Different level of system users with different privileges to be maintained.
Based on the above requirements, answer the following questions.

2. What are the available front end, back end tools? Which one you will use in this project as front end and back end and why? (10 marks)', 'Front-end tools (what the user sees): HTML5, CSS3 and JavaScript, with frameworks/ libraries such as React, Angular or Vue and CSS frameworks such as Bootstrap or Tailwind. Back-end tools (server logic and data): PHP (Laravel), Python (Django, Flask), JavaScript (Node.js/Express), Java (Spring Boot), C# (.NET), with databases such as MySQL, PostgreSQL, Oracle or SQL Server. Choice: front end React (or Vue) with Bootstrap - responsive pages that work on phones, reusable components for the master template, a large community. Back end Laravel (PHP) or Django (Python) with PostgreSQL/MySQL - open source (no licence cost), built-in authentication, role-based permissions for the different user levels, protection against SQL injection, CSRF and XSS, easy REST APIs to integrate with the external validation system (e.g. the national ID/ digital identity service), an admin panel for the webmaster to publish announcements, and local developers know these tools.', null, '[{"point": "Front end tools: HTML5, CSS3, JavaScript; frameworks React, Angular, Vue, Bootstrap/ Tailwind; mobile Flutter/ React Native", "marks": 3}, {"point": "Back end tools: PHP/ Laravel, Python/ Django/ Flask, Node.js/ Express, Java/ Spring, .NET; databases MySQL, PostgreSQL, Oracle, SQL Server", "marks": 3}, {"point": "A justified choice (e.g. React + Bootstrap front end; Laravel or Django with MySQL/ PostgreSQL back end): open source/ cost, security features (authentication, roles, CSRF), API integration with external validation, community, local skills, scalability", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, ICT", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2022-case1', 2, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Recently one of the offices was set up with a new management team to provide public services. The management decided to have the following features in the database system:
- Online system to be developed, where users can lodge the appointment for the service.
- Publish public information and announcements on the site by webmaster.
- System should have secure user registration and integrated with the external system for validation.
- Different level of system users with different privileges to be maintained.
Based on the above requirements, answer the following questions.

3. What is RDBMS and give 3 examples of databases that are commonly used? (5 marks)', 'An RDBMS (Relational Database Management System) is software that stores data in tables (relations) of rows and columns, links tables through primary and foreign keys, uses SQL to define and query data, enforces integrity constraints and supports ACID transactions and multi-user access control. Common examples: MySQL, PostgreSQL, Oracle Database, Microsoft SQL Server (also MariaDB, SQLite, IBM Db2).', null, '[{"point": "RDBMS: Relational Database Management System - stores data in related tables (rows and columns) linked by keys, uses SQL, enforces integrity, ACID transactions", "marks": 2}, {"point": "Examples (any 3): MySQL, PostgreSQL, Oracle Database, Microsoft SQL Server, MariaDB, SQLite, IBM Db2", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, ICT", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2022-case1', 3, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Recently one of the offices was set up with a new management team to provide public services. The management decided to have the following features in the database system:
- Online system to be developed, where users can lodge the appointment for the service.
- Publish public information and announcements on the site by webmaster.
- System should have secure user registration and integrated with the external system for validation.
- Different level of system users with different privileges to be maintained.
Based on the above requirements, answer the following questions.

4. CRUD is commonly used in system development, what is its acronym and who uses it? (5 marks)', 'CRUD stands for Create, Read, Update and Delete - the four basic operations on data in a database or application (SQL INSERT, SELECT, UPDATE, DELETE; in REST APIs POST, GET, PUT/PATCH, DELETE). It is used by software developers when designing and coding applications and APIs, by database administrators managing data, and indirectly by end users through the system''s screens - e.g. a citizen creates and views an appointment, the webmaster creates, updates and deletes announcements - with each role allowed only the operations its privileges permit.', null, '[{"point": "CRUD = Create, Read, Update, Delete - the four basic operations on stored data (SQL INSERT, SELECT, UPDATE, DELETE; HTTP POST, GET, PUT/PATCH, DELETE)", "marks": 3}, {"point": "Used by developers/ programmers, database administrators and through the application by end users and admins (e.g. webmaster publishing, users booking appointments), each according to privileges", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, ICT", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2022-case1', 4, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Recently one of the offices was set up with a new management team to provide public services. The management decided to have the following features in the database system:
- Online system to be developed, where users can lodge the appointment for the service.
- Publish public information and announcements on the site by webmaster.
- System should have secure user registration and integrated with the external system for validation.
- Different level of system users with different privileges to be maintained.
Based on the above requirements, answer the following questions.

5. Identify the required entities and attributes of the entity. Draw ERD diagrams and their relationships. (10 marks)', 'Entities (PK, FK): User (UserID PK, CID number, Name, Email, Phone, PasswordHash, RoleID FK, Verified); Role (RoleID PK, RoleName - citizen, staff, webmaster, administrator; Privileges); Service (ServiceID PK, ServiceName, Description, Department); Appointment (AppointmentID PK, UserID FK, ServiceID FK, AppointmentDate, TimeSlot, Status, CreatedOn); Announcement (AnnouncementID PK, Title, Content, Type - news/ vacancy/ notice, PublishedOn, PostedBy FK → User). ERD (drawn with boxes and crow''s-foot lines): Role 1 - M User (each user has one role); User 1 - M Appointment; Service 1 - M Appointment (so User and Service are M:N through Appointment); User (webmaster) 1 - M Announcement.', null, '[{"point": "Entities with attributes and keys, e.g. User (UserID PK, CID, Name, Email, Phone, PasswordHash, RoleID FK), Role (RoleID, RoleName, Privileges), Service (ServiceID, Name, Description), Appointment (AppointmentID, UserID FK, ServiceID FK, Date, Time, Status), Announcement (AnnouncementID, Title, Content, PublishedOn, PostedBy FK), Vacancy/ News", "marks": 5}, {"point": "ERD drawn with relationships and cardinality: Role-User 1:M, User-Appointment 1:M, Service-Appointment 1:M, User(webmaster)-Announcement 1:M", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, ICT", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2022-case1', 5, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C1Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C1Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Recently one of the offices was set up with a new management team to provide public services. The management decided to have the following features in the database system:
- Online system to be developed, where users can lodge the appointment for the service.
- Publish public information and announcements on the site by webmaster.
- System should have secure user registration and integrated with the external system for validation.
- Different level of system users with different privileges to be maintained.
Based on the above requirements, answer the following questions.

6. Answer EITHER (i) OR (ii).
(i) Write one INSERT, SELECT, DELETE and UPDATE statements for any above one entity. What is the Primary key?
OR
(ii) Write the SQL query for the following: select a record from the Employee whose EmpID is ''202201001'' (2 marks); select all records from the Employee whose firstName starts with ''John'' (2 marks); delete all records from the Employee whose EmpID is ''202101002'' (2 marks); update all lastName of the Employee to ''Dojee'' whose EmpID starts with ''2020'' (4 marks). (10 marks)', '(i) On Appointment(AppointmentID, UserID, ServiceID, AppointmentDate, TimeSlot, Status):
INSERT INTO Appointment (AppointmentID, UserID, ServiceID, AppointmentDate, TimeSlot, Status) VALUES (1001, 25, 3, ''2022-10-20'', ''10:00'', ''Booked'');
SELECT * FROM Appointment WHERE UserID = 25;
UPDATE Appointment SET Status = ''Completed'' WHERE AppointmentID = 1001;
DELETE FROM Appointment WHERE AppointmentID = 1001;
Primary key: the column (or set of columns) whose value uniquely identifies each row and cannot be NULL - here AppointmentID.
OR (ii)
SELECT * FROM Employee WHERE EmpID = ''202201001'';
SELECT * FROM Employee WHERE firstName LIKE ''John%'';
DELETE FROM Employee WHERE EmpID = ''202101002'';
UPDATE Employee SET lastName = ''Dojee'' WHERE EmpID LIKE ''2020%'';', null, '[{"point": "(i) Correct INSERT, SELECT, DELETE and UPDATE statements on one entity (2 each) and primary key defined - a column (or columns) uniquely identifying each row, not null, e.g. AppointmentID (2). OR (ii) SELECT * ... WHERE EmpID = ''202201001'' (2); SELECT * ... WHERE firstName LIKE ''John%'' (2); DELETE FROM Employee WHERE EmpID = ''202101002'' (2); UPDATE Employee SET lastName = ''Dojee'' WHERE EmpID LIKE ''2020%'' (4)", "marks": 10}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, ICT", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2022-case1', 6, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C1Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C1Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Recently, a new private company has called for a campus network design and you are being asked to lead the team in designing the campus network. The campus network is a network that has multiple LANs interconnected.
The LANs are located in multiple buildings close together and interconnected with switches and routers. So, you as the network team leader, you are required to do the planning and design of a very simple campus network that includes network design, IP subnetting, VLAN configuration, and routed network configuration.
Based on the above required information, answer the following questions.

1. Provide a physical network design connecting 4 LANs illustrating the core, distribution and access layers of the required campus network. Label the required hardware appropriately with short description of the design to address traffic congestion and redundancy. (15 marks)', 'Diagram (drawn): Internet → edge router(s) with firewall → two core multilayer switches (Core-1, Core-2) joined by an aggregated 10 Gbps link. Each building has a distribution multilayer switch (or a pair) with a fibre uplink to each core switch. Below each distribution switch, access switches serve the four LANs (e.g. LAN 1 Administration, LAN 2 Finance, LAN 3 Engineering, LAN 4 Staff/ Wi-Fi) with PCs, printers, IP phones and wireless access points on Cat6 cable. A server farm (web, email, DHCP, DNS) connects to the core/ data-centre switches. Congestion: 10 Gbps fibre uplinks, link aggregation (LACP), one VLAN/ subnet per LAN to limit broadcast domains, inter-VLAN routing at the distribution layer and QoS for voice/ critical traffic. Redundancy: two core switches, dual uplinks from every distribution and access switch, Rapid Spanning Tree to block loops, HSRP/VRRP for a redundant default gateway, redundant power supplies and two ISP links.', null, '[{"point": "Diagram: core layer (two redundant multilayer core switches), distribution switches per building, access switches for each of the 4 LANs, edge router/ firewall to the internet, server farm", "marks": 6}, {"point": "Labels for hardware and links (fibre uplinks, copper to desks, VLANs per LAN)", "marks": 3}, {"point": "Congestion: high-speed uplinks (10 Gbps fibre), link aggregation (EtherChannel/ LACP), VLANs to cut broadcasts, QoS, inter-VLAN routing at distribution; redundancy: dual core, dual uplinks from each switch, STP/ RSTP, HSRP/ VRRP gateways, redundant power/ ISPs", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, ICT", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2022-case2', 1, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Recently, a new private company has called for a campus network design and you are being asked to lead the team in designing the campus network. The campus network is a network that has multiple LANs interconnected.
The LANs are located in multiple buildings close together and interconnected with switches and routers. So, you as the network team leader, you are required to do the planning and design of a very simple campus network that includes network design, IP subnetting, VLAN configuration, and routed network configuration.
Based on the above required information, answer the following questions.

2. Prepare the IPv4 planning for 4 LANs that can support 200 users or devices. (15 marks)', '200 hosts per LAN need 8 host bits (2⁸ - 2 = 254 ≥ 200), so each LAN is a /24 (mask 255.255.255.0). Using the private block 192.168.0.0/22:
LAN 1: network 192.168.0.0/24, hosts 192.168.0.1-192.168.0.254 (gateway .1), broadcast 192.168.0.255.
LAN 2: network 192.168.1.0/24, hosts 192.168.1.1-192.168.1.254, broadcast 192.168.1.255.
LAN 3: network 192.168.2.0/24, hosts 192.168.2.1-192.168.2.254, broadcast 192.168.2.255.
LAN 4: network 192.168.3.0/24, hosts 192.168.3.1-192.168.3.254, broadcast 192.168.3.255.
Each LAN is its own VLAN (VLAN 10, 20, 30, 40) with the gateway on the distribution switch and a DHCP scope (e.g. .10-.250, reserving low addresses for printers and servers). Point-to-point links between routers/ core use /30 subnets from another block (e.g. 10.0.0.0/30, 10.0.0.4/30), plus a management VLAN (e.g. 192.168.10.0/24) and the server subnet; 54 spare addresses per LAN allow growth.', null, '[{"point": "Each LAN needs ≥ 200 hosts → 8 host bits: /24 (254 usable hosts) per LAN; e.g. from private 192.168.0.0/22 (or 10.x.x.x)", "marks": 5}, {"point": "Table for each LAN: network address, mask 255.255.255.0, usable range, gateway, broadcast - LAN1 192.168.0.0/24, LAN2 192.168.1.0/24, LAN3 192.168.2.0/24, LAN4 192.168.3.0/24", "marks": 8}, {"point": "Extra: /30 point-to-point links between routers/ core, management VLAN, DHCP scopes, room for growth", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, ICT", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2022-case2', 2, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Recently, a new private company has called for a campus network design and you are being asked to lead the team in designing the campus network. The campus network is a network that has multiple LANs interconnected.
The LANs are located in multiple buildings close together and interconnected with switches and routers. So, you as the network team leader, you are required to do the planning and design of a very simple campus network that includes network design, IP subnetting, VLAN configuration, and routed network configuration.
Based on the above required information, answer the following questions.

3. Where is the campus backbone located in the layers of the campus network that you are proposing? (2 marks)', 'The campus backbone is the core layer: the high-speed, redundant switches and fibre links that interconnect the distribution switches of all the buildings and connect to the server farm and the internet edge.', null, '[{"point": "In the core layer (high-speed backbone interconnecting the distribution blocks/ buildings)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, ICT", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2022-case2', 3, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Recently, a new private company has called for a campus network design and you are being asked to lead the team in designing the campus network. The campus network is a network that has multiple LANs interconnected.
The LANs are located in multiple buildings close together and interconnected with switches and routers. So, you as the network team leader, you are required to do the planning and design of a very simple campus network that includes network design, IP subnetting, VLAN configuration, and routed network configuration.
Based on the above required information, answer the following questions.

4. In what layer are the campus network servers (web, email, DHCP, DNS etc.) located? (2 marks)', 'Campus servers are placed in a server farm (data-centre block) attached to the core layer through its own distribution/ server switches - not in the users'' access layer - so that every LAN reaches them over the high-speed backbone and they can be protected by a firewall.', null, '[{"point": "In a server farm/ data-centre block connected to the core (distribution layer of the server block); not at the access layer of users", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, ICT", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2022-case2', 4, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Recently, a new private company has called for a campus network design and you are being asked to lead the team in designing the campus network. The campus network is a network that has multiple LANs interconnected.
The LANs are located in multiple buildings close together and interconnected with switches and routers. So, you as the network team leader, you are required to do the planning and design of a very simple campus network that includes network design, IP subnetting, VLAN configuration, and routed network configuration.
Based on the above required information, answer the following questions.

5. Considering that there are no budget constraints, what type of media (fiber-optic cable or twisted-pair cable) would you choose to interconnect networks in the campus network and why? (2 marks)', 'Fibre-optic cable: it carries far higher bandwidth (10-100 Gbps), works over the long distances between buildings (twisted pair is limited to 100 m), is immune to electromagnetic interference and to ground-potential differences/ lightning between buildings, is hard to tap, and is future-proof.', null, '[{"point": "Fibre-optic: much higher bandwidth, long distances between buildings (beyond 100 m), immune to EMI/ lightning ground loops, more secure, future-proof", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, ICT", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2022-case2', 5, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C2Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C2Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Recently, a new private company has called for a campus network design and you are being asked to lead the team in designing the campus network. The campus network is a network that has multiple LANs interconnected.
The LANs are located in multiple buildings close together and interconnected with switches and routers. So, you as the network team leader, you are required to do the planning and design of a very simple campus network that includes network design, IP subnetting, VLAN configuration, and routed network configuration.
Based on the above required information, answer the following questions.

6. What does AAA stand for in network security? (4 marks)', 'AAA stands for Authentication, Authorization and Accounting. Authentication verifies the identity of a user or device (username and password, certificates, multi-factor). Authorization decides what the authenticated user is allowed to access or do (privilege levels, permitted commands or resources). Accounting records what the user did - login times, commands, data used - for auditing and billing. AAA is usually implemented with a RADIUS or TACACS+ server.', null, '[{"point": "Authentication - verifying who the user/ device is (passwords, certificates, MFA)", "marks": 1.5}, {"point": "Authorization - what the authenticated user may access/ do", "marks": 1.5}, {"point": "Accounting - recording what users did (logs, time, data used, audit); implemented with RADIUS/ TACACS+", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, ICT", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2022-case2', 6, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C2Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C2Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Recently, a new private company has called for a campus network design and you are being asked to lead the team in designing the campus network. The campus network is a network that has multiple LANs interconnected.
The LANs are located in multiple buildings close together and interconnected with switches and routers. So, you as the network team leader, you are required to do the planning and design of a very simple campus network that includes network design, IP subnetting, VLAN configuration, and routed network configuration.
Based on the above required information, answer the following questions.

7. What is HTTPS and SSL? Which among HTTPS and SSL is safer and why? (4 marks)', 'HTTPS (Hypertext Transfer Protocol Secure) is HTTP carried over an encrypted SSL/TLS connection (port 443): it encrypts web traffic, protects its integrity and authenticates the server with a digital certificate. SSL (Secure Sockets Layer) is the cryptographic protocol that creates that encrypted channel; it has been replaced by TLS (Transport Layer Security). They are not really alternatives: HTTPS uses SSL/TLS underneath. Old SSL versions (2.0, 3.0) are broken and deprecated (e.g. the POODLE attack), so HTTPS running over modern TLS 1.2/1.3 is the safer option.', null, '[{"point": "HTTPS: HTTP over an encrypted TLS/ SSL connection (port 443) - confidentiality, integrity, server authentication with certificates", "marks": 1.5}, {"point": "SSL: Secure Sockets Layer - the cryptographic protocol (now replaced by TLS) that encrypts the connection; HTTPS uses SSL/TLS", "marks": 1.5}, {"point": "Comparison: they are not alternatives - HTTPS is as safe as the SSL/TLS version under it; SSL 2.0/3.0 are deprecated/ insecure (POODLE), so HTTPS with TLS 1.2/1.3 is the safer choice", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, ICT", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2022-case2', 7, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C2Q7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C2Q7' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'C2Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Recently, a new private company has called for a campus network design and you are being asked to lead the team in designing the campus network. The campus network is a network that has multiple LANs interconnected.
The LANs are located in multiple buildings close together and interconnected with switches and routers. So, you as the network team leader, you are required to do the planning and design of a very simple campus network that includes network design, IP subnetting, VLAN configuration, and routed network configuration.
Based on the above required information, answer the following questions.

8. What is VPN? What are some of the advantages of the VPN and list down the different types of VPN. (6 marks)', 'A VPN (Virtual Private Network) creates an encrypted tunnel across a public network such as the internet, so that a remote user or a branch office can use the private network as if directly connected. Advantages: data is encrypted and protected from eavesdropping and tampering; secure remote access for staff working from home or travelling; much cheaper than private leased lines between offices; hides the user''s IP address and improves privacy; easy to scale to new sites and users. Types: remote-access VPN (client to network), site-to-site VPN (network to network - intranet or extranet), and by technology IPsec VPN, SSL/TLS VPN, L2TP/IPsec, PPTP (old, insecure), OpenVPN and WireGuard; providers also offer MPLS VPNs.', null, '[{"point": "VPN: Virtual Private Network - an encrypted tunnel over a public network (internet) that connects users or sites to a private network securely", "marks": 2}, {"point": "Advantages: confidentiality and integrity of data, secure remote access, cheaper than leased lines, hides IP/ privacy, connects branch offices, scalable", "marks": 2}, {"point": "Types: remote-access (client) VPN, site-to-site VPN (intranet/ extranet); by protocol IPsec, SSL/TLS VPN, PPTP, L2TP/IPsec, OpenVPN, WireGuard; MPLS VPN", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6,
    648, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, ICT", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict2022-case2', 8, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C2Q8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C2Q8' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.5, 1 from me_q where key = 'C2Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.5, 2 from me_q where key = 'C2Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Bubble sort is applied (ascending) to the array [5, 1, 4, 2, 8]. What is the array after the FIRST complete pass?', null, 'Pass 1 swaps (5,1), (5,4), (5,2), then 5 < 8: [1, 4, 2, 5, 8].', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2022, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '[1, 4, 2, 5, 8]', true, 1), ('B', '[5, 1, 4, 2, 8]', false, 2), ('C', '[1, 5, 4, 2, 8]', false, 3), ('D', '[1, 2, 4, 5, 8]', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which SQL statement gives a user the right to read a table?', null, 'GRANT gives privileges; REVOKE removes them.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2022, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ALTER USER user_name;', false, 1), ('B', 'GRANT SELECT ON table_name TO user_name;', true, 2), ('C', 'REVOKE SELECT ON table_name FROM user_name;', false, 3), ('D', 'COMMIT;', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which software development model delivers the system in short cycles (sprints), each producing working software?', null, 'Agile methods such as Scrum work in short iterations, each delivering working software.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2022, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Agile (e.g. Scrum)', true, 1), ('B', 'V-model', false, 2), ('C', 'Big Bang', false, 3), ('D', 'Waterfall', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
commit;

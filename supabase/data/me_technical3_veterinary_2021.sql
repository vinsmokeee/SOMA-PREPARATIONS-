-- ME Paper III (Technical, Veterinary Science): BCSE 2021, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'veterinary-science', 'Veterinary Science' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'veterinary-science') is null then raise exception 'unknown specialisation veterinary-science'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Largest bone in a cow’s body is', null, 'The femur is the largest (longest and heaviest) bone in the bovine skeleton.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Veterinary Science", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Radius', false, 1), ('B', 'Tibia', false, 2), ('C', 'Femur', true, 3), ('D', 'Humerus', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Baculum is a term that refers to', null, 'The baculum (os penis) is the bone in the penis of dogs and some other mammals.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Veterinary Science", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Os phreni', false, 1), ('B', 'Os cordis', false, 2), ('C', 'Os rostri', false, 3), ('D', 'Os penis', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The hormone usually given at the time of artificial insemination or natural service to increase conception rate through induction of ovulation is', null, 'Buserelin is a GnRH analogue: given at AI/ service it triggers the LH surge and ovulation.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Veterinary Science", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Estrogen', false, 1), ('B', 'Buserelin acetate (Receptal)', true, 2), ('C', 'Oxytocin', false, 3), ('D', 'Prostaglandin (PGF2α)', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In animal reproduction, a strategy that is commonly applied to bring group of cows in heat and induce pregnancy together so that calving occurs at same time. This strategy is usually practised for the convenience of management. What is that strategy?', null, 'Oestrus synchronisation brings a group of cows into heat (and calving) together.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Veterinary Science", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Progeny testing', false, 1), ('B', 'Cloning', false, 2), ('C', 'Oestrus synchronization', true, 3), ('D', 'Use of sorted semen', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The chemical formula CH4 stands for', null, 'CH4 is methane.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Veterinary Science", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Methane', true, 1), ('B', 'Benzene', false, 2), ('C', 'Hexane', false, 3), ('D', 'Formaldehyde', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Chemical formula of ethanol is', null, 'Ethanol is C2H5OH (CH3OH is methanol, CH3COOH acetic acid).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Veterinary Science", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'COOH', false, 1), ('B', 'CH3COOH', false, 2), ('C', 'CH3OH', false, 3), ('D', 'C2H5OH', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is a Gram-negative organism?', null, 'Escherichia coli is Gram-negative; the others are Gram-positive.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Veterinary Science", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Escherichia coli', true, 1), ('B', 'Streptococcus', false, 2), ('C', 'Bacillus anthracis', false, 3), ('D', 'Staphylococcus aureus', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following animal is known to get infected by SARS-CoV2 (COVID-19)?', null, 'Farmed mink were infected with SARS-CoV-2 (Denmark, Netherlands 2020); cattle, pigs and horses are not readily infected.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Veterinary Science", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Horse', false, 1), ('B', 'Pig', false, 2), ('C', 'Mink', true, 3), ('D', 'Cow', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Rabies is caused by which of the following virus of genus?', null, 'Rabies virus is a Lyssavirus (family Rhabdoviridae).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Veterinary Science", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Morbillivirus', false, 1), ('B', 'Aphthovirus', false, 2), ('C', 'Orbivirus', false, 3), ('D', 'Lyssavirus', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the expanded form of ADPM and RCP?', null, 'Bhutan''s Nationwide Accelerated Dog Population Management and Rabies Control Programme (NADPM & RCP, 2021).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Veterinary Science", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Accelerated Dog Population Management and Rabies Control Program', true, 1), ('B', 'Annual Dog Population Management and Rabies Control Program', false, 2), ('C', 'Activated Dog Population Management and Rabies Control Program', false, 3), ('D', 'Advanced Dog Population Management and Rabies Control Program', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Pan-hysterectomy is the term for', null, 'Pan-hysterectomy = ovariohysterectomy: removal of both ovaries and the uterus.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Veterinary Science", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Surgical removal of ovary', false, 1), ('B', 'Surgical removal of vulva', false, 2), ('C', 'Surgical removal of uterus', false, 3), ('D', 'Surgical removal of ovary and uterus', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A high producing cow with the history of recent calving is reported to be in recumbent position and head resting on flank. What is the probable condition?', null, 'Recumbency with the head turned into the flank soon after calving in a high yielder is typical of milk fever (hypocalcaemia).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Veterinary Science", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Tetanus', false, 1), ('B', 'Milk fever', true, 2), ('C', 'Mastitis', false, 3), ('D', 'Bloat', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Average gestation period of a cow is', null, 'Average bovine gestation is about 283 days (about 9 months 10 days).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Veterinary Science", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '300 days', false, 1), ('B', '310 days', false, 2), ('C', '283 days', true, 3), ('D', '250 days', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the total percentage of Jersey blood in a progeny born out of a cow with 75% Jersey and a bull with 87.5% Jersey?', null, 'Progeny gets half from each parent: (75 + 87.5)/2 = 81.25% Jersey.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Veterinary Science", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '81.25%', true, 1), ('B', '87.5%', false, 2), ('C', '75%', false, 3), ('D', '62.5%', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Histopathological samples are preserved in', null, 'Tissues for histopathology are fixed in 10% (neutral buffered) formalin.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Veterinary Science", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '15% formalin', false, 1), ('B', '5% formalin', false, 2), ('C', '10% formalin', true, 3), ('D', '20% formalin', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A young and healthy calf died suddenly with swelling on thigh muscle. On palpation there in crepitating sound. What is the suspected disease?', null, 'Sudden death of a young, well-fed calf with crepitant (gas-filled) thigh swelling is blackleg (Clostridium chauvoei).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Veterinary Science", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Pasteurellosis', false, 1), ('B', 'Blackleg/Black quarter', true, 2), ('C', 'Enterotoxaemia', false, 3), ('D', 'Tetanus', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The disease caused by Ehrlichia ruminantium in cattle is', null, 'Ehrlichia (formerly Cowdria) ruminantium causes heartwater, transmitted by Amblyomma ticks.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Veterinary Science", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Ephemeral fever', false, 1), ('B', 'Pasteurellosis', false, 2), ('C', 'Ascitis', false, 3), ('D', 'Heartwater', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The field diagnostic test for mastitis that is based on the detection of leucocytosis in milk is termed as:', null, 'The California Mastitis Test detects raised somatic (leucocyte) cell counts in milk.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Veterinary Science", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'AGID', false, 1), ('B', 'CMT', true, 2), ('C', 'Milk ring test', false, 3), ('D', 'Udder test', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A poultry farmer calls you to investigate chicken mortality at his farm. He reports that his 6-week-old layer chickens died in large numbers after a brief illness. You visited the farm, investigated and found the following:
- The sick birds showed droopiness, ruffled feathers, whitish diarrhoea (soiled vents) and were off-feed.
- On post-mortem examination you found haemorrhages on skeletal muscle (breast and thigh) and a swollen (oedematous) and haemorrhagic bursa of Fabricius.
- White coloured kidney parenchyma (urate diathesis).

a) What is your tentative diagnosis? (1 mark)', 'a) Infectious bursal disease (IBD, Gumboro disease), caused by a birnavirus: young birds (3-6 weeks), sudden high mortality, whitish diarrhoea, haemorrhages in thigh and breast muscles, swollen oedematous and haemorrhagic bursa and nephrosis with urates.', null, '[{"point": "Infectious bursal disease (IBD, Gumboro disease) - birnavirus", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["c) The IBD schedule expected in Bhutan (days of vaccination used by NCAH/ hatcheries) should be checked by an expert."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Veterinary Science", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-vet2021-s1', 1, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'S1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'S1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A poultry farmer calls you to investigate chicken mortality at his farm. He reports that his 6-week-old layer chickens died in large numbers after a brief illness. You visited the farm, investigated and found the following:
- The sick birds showed droopiness, ruffled feathers, whitish diarrhoea (soiled vents) and were off-feed.
- On post-mortem examination you found haemorrhages on skeletal muscle (breast and thigh) and a swollen (oedematous) and haemorrhagic bursa of Fabricius.
- White coloured kidney parenchyma (urate diathesis).

b) What advice would you give the farmer to prevent the spread of the disease and further mortality? (2.5 marks)', 'b) Report the outbreak to the Dzongkhag veterinary office. Isolate the affected shed and stop movement of birds, eggs, trays, equipment and people; restrict visitors and use footbaths and separate boots and clothing. Remove dead birds at least daily and dispose of them safely by deep burial or incineration. There is no specific treatment: give electrolytes and vitamins in fresh water, palatable feed and warmth, reduce stress and treat secondary bacterial infections. When the flock is removed, follow all-in all-out: remove litter, clean and disinfect thoroughly (the virus survives months; use iodophors, formalin or other effective disinfectants), and rest the shed before restocking. In future buy chicks from vaccinated breeder flocks and vaccinate on schedule.', null, '[{"point": "Report to the veterinary office; isolate/ quarantine the shed, stop movement of birds, eggs, equipment and people; remove dead birds daily and dispose safely (deep burial/ incineration); supportive care - electrolytes, vitamins, fresh water, reduce stress, treat secondary infections; strict biosecurity (footbaths, restricted visitors); after the flock, all-in all-out, thorough cleaning and disinfection (iodophors/ formalin - virus is very resistant), rest period; buy chicks from vaccinated breeders", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["c) The IBD schedule expected in Bhutan (days of vaccination used by NCAH/ hatcheries) should be checked by an expert."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Veterinary Science", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-vet2021-s1', 2, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'S1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'S1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A poultry farmer calls you to investigate chicken mortality at his farm. He reports that his 6-week-old layer chickens died in large numbers after a brief illness. You visited the farm, investigated and found the following:
- The sick birds showed droopiness, ruffled feathers, whitish diarrhoea (soiled vents) and were off-feed.
- On post-mortem examination you found haemorrhages on skeletal muscle (breast and thigh) and a swollen (oedematous) and haemorrhagic bursa of Fabricius.
- White coloured kidney parenchyma (urate diathesis).

c) Write the vaccination schedule for this disease. (2.5 marks)', 'c) Parent (breeder) flocks: live vaccine during rearing followed by an inactivated oil-emulsion vaccine at about 16-20 weeks, so chicks receive high, uniform maternal antibody. Commercial layer chicks: live intermediate IBD vaccine (intermediate-plus where very virulent IBD occurs) in drinking water at about 10-14 days of age and a booster at about 21-28 days; the best day is calculated from maternal antibody titres (Deventer formula). Keep the vaccine cold, use clean chlorine-free water (with skim milk powder), thirst the birds for 1-2 hours so the vaccine water is drunk within about 2 hours.', null, '[{"point": "Breeders: live priming then inactivated oil vaccine at about 16-20 weeks (high maternal antibody for chicks); chicks/ layers: live intermediate (or intermediate-plus in vvIBD areas) vaccine in drinking water at about 10-14 days, booster at about 21-28 days; timing set by maternal antibody level (Deventer formula); cold chain, chlorine-free water, birds thirsted 1-2 h", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["c) The IBD schedule expected in Bhutan (days of vaccination used by NCAH/ hatcheries) should be checked by an expert."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Veterinary Science", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-vet2021-s1', 3, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'S1c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'S1c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'You are a practising veterinarian at the National Veterinary Hospital, Thimphu. Thimphu Thromde reported that a number of stray dogs were sick and some had died in the town area. You visited a few locations in the town and found the following:
- Sick dogs were off-feed and had mucopurulent oculo-nasal discharges.
- On closer examination, some young dogs had pustules on the inner parts of the abdomen.
- Some dogs had hardened foot pads.
- Some dogs showed fits and twitching of muscles.

a) What is your tentative diagnosis (1 mark)? Outline the line of treatment for such cases, including the drug(s) and their dosage (3 marks). (4 marks)', 'a) Canine distemper (canine distemper virus, a Morbillivirus): mucopurulent oculo-nasal discharge, pustular dermatitis on the abdomen in pups, hyperkeratosis of the foot pads (''hard pad'') and nervous signs (fits, myoclonus/ muscle twitching).
Line of treatment - there is no specific antiviral, so treatment is supportive: isolate the dog; correct dehydration with IV fluids (Ringer''s lactate or normal saline); broad-spectrum antibiotics against secondary bacterial pneumonia and enteritis, e.g. amoxicillin-clavulanate 12.5-25 mg/kg orally twice daily or doxycycline 5 mg/kg twice daily (10 mg/kg once daily) for 7-10 days; control fits with diazepam 0.5-1 mg/kg IV (or rectally) and maintenance phenobarbital 2-3 mg/kg orally twice daily; clean eye and nose discharges, nebulisation/ steam for the airways; antiemetics and antidiarrhoeals as needed; vitamin B complex and good nutrition. Dogs with severe, progressive neurological signs have a hopeless prognosis and are humanely euthanised.', null, '[{"point": "Canine distemper (morbillivirus) - 1 mark; treatment (3): no specific antiviral, supportive - isolate, IV fluids (Ringer''s lactate), broad-spectrum antibiotics for secondary infection (e.g. amoxicillin-clavulanate 12.5-25 mg/kg twice daily, or doxycycline 5-10 mg/kg), anticonvulsant (diazepam 0.5-1 mg/kg IV for fits, phenobarbital 2-3 mg/kg twice daily), clean discharges, nebulisation, antiemetic/ antidiarrhoeal, B vitamins, nutrition; humane euthanasia of hopeless neurological cases", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["a) Drug doses are standard textbook doses: an expert should check them against Bhutan''s formulary."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Veterinary Science", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-vet2021-s2', 1, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'S2a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'S2a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'S2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'You are a practising veterinarian at the National Veterinary Hospital, Thimphu. Thimphu Thromde reported that a number of stray dogs were sick and some had died in the town area. You visited a few locations in the town and found the following:
- Sick dogs were off-feed and had mucopurulent oculo-nasal discharges.
- On closer examination, some young dogs had pustules on the inner parts of the abdomen.
- Some dogs had hardened foot pads.
- Some dogs showed fits and twitching of muscles.

b) How would you ensure that the disease does not spread to other dogs (including pets) in the town area? (1 mark)', 'b) Remove and isolate sick dogs (humane euthanasia of hopeless cases), dispose of carcasses safely, clean and disinfect the places where they stayed (the virus is fragile and killed by common disinfectants), vaccinate all stray and pet dogs in the area, keep pet dogs confined and away from strays, and make owners aware.', null, '[{"point": "Isolate/ remove sick dogs, humane euthanasia of severe neurological cases, safe carcass disposal, disinfect sites (virus fragile - common disinfectants), mass vaccination of stray and pet dogs in the area, keep pets confined, awareness to owners", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["a) Drug doses are standard textbook doses: an expert should check them against Bhutan''s formulary."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Veterinary Science", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-vet2021-s2', 2, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'S2b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'S2b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'You are a practising veterinarian at the National Veterinary Hospital, Thimphu. Thimphu Thromde reported that a number of stray dogs were sick and some had died in the town area. You visited a few locations in the town and found the following:
- Sick dogs were off-feed and had mucopurulent oculo-nasal discharges.
- On closer examination, some young dogs had pustules on the inner parts of the abdomen.
- Some dogs had hardened foot pads.
- Some dogs showed fits and twitching of muscles.

c) Name the vaccine usually given to pet dogs to prevent this disease. (1 mark)', 'c) A combination vaccine containing canine distemper virus, such as DHPPi or DHLPP (distemper, hepatitis/ adenovirus, parvovirus, parainfluenza and leptospirosis).', null, '[{"point": "Combination vaccine containing canine distemper virus - DHPPi/ DHLPP (distemper, hepatitis/ adenovirus, parvovirus, parainfluenza, leptospirosis)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["a) Drug doses are standard textbook doses: an expert should check them against Bhutan''s formulary."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Veterinary Science", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-vet2021-s2', 3, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'S2c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'S2c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The animal health authority in Sarpang informed the National Centre for Animal Health (NCAH), Serbithang about an unusual disease outbreak in cattle. The field veterinarian reported the following:
- Affected animals had numerous nodules on the skin, mainly on the neck and shoulder region.
- Some nodules broke open and left ulcerative wounds.
- Some cows had nodular lesions on the udder.

a) What is your diagnosis? (1 mark)', 'a) Lumpy skin disease (LSD).', null, '[{"point": "Lumpy skin disease (LSD)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["d) and e) were rewritten: the paper asked which confirmatory test is available at NCAH Serbithang and whether an LSD vaccine was in Bhutan''s national vaccination programme (2021) - facts that could not be confirmed."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Veterinary Science", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-vet2021-s4', 1, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'S4a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'S4a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The animal health authority in Sarpang informed the National Centre for Animal Health (NCAH), Serbithang about an unusual disease outbreak in cattle. The field veterinarian reported the following:
- Affected animals had numerous nodules on the skin, mainly on the neck and shoulder region.
- Some nodules broke open and left ulcerative wounds.
- Some cows had nodular lesions on the udder.

b) What is the causative agent? (1 mark)', 'b) Lumpy skin disease virus, a Capripoxvirus of the family Poxviridae, spread mainly by biting insects (mosquitoes, stable flies, ticks).', null, '[{"point": "Lumpy skin disease virus - Capripoxvirus, family Poxviridae", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["d) and e) were rewritten: the paper asked which confirmatory test is available at NCAH Serbithang and whether an LSD vaccine was in Bhutan''s national vaccination programme (2021) - facts that could not be confirmed."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Veterinary Science", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-vet2021-s4', 2, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'S4b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'S4b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The animal health authority in Sarpang informed the National Centre for Animal Health (NCAH), Serbithang about an unusual disease outbreak in cattle. The field veterinarian reported the following:
- Affected animals had numerous nodules on the skin, mainly on the neck and shoulder region.
- Some nodules broke open and left ulcerative wounds.
- Some cows had nodular lesions on the udder.

c) What are the control measures to prevent further spread? (2 marks)', 'c) Report it at once (LSD is a notifiable, transboundary disease); quarantine affected villages and ban cattle movement, markets and gatherings; isolate sick animals and give supportive treatment (wound care, fly repellents, antibiotics for secondary infection, NSAIDs); control vectors with insecticides or repellents on cattle and by removing breeding sites; vaccinate cattle in and around the affected area (ring vaccination) and the wider at-risk population; dispose of carcasses safely and disinfect premises; tighten border checks and make farmers aware.', null, '[{"point": "Report (notifiable), quarantine and movement ban of cattle, isolate and treat sick animals (wound care, antibiotics for secondary infection), vector control (insecticides/ repellents on cattle, remove breeding sites), ring/ mass vaccination, safe carcass disposal, disinfection, awareness, border checks", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["d) and e) were rewritten: the paper asked which confirmatory test is available at NCAH Serbithang and whether an LSD vaccine was in Bhutan''s national vaccination programme (2021) - facts that could not be confirmed."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Veterinary Science", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-vet2021-s4', 3, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'S4c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'S4c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S4c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S4c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The animal health authority in Sarpang informed the National Centre for Animal Health (NCAH), Serbithang about an unusual disease outbreak in cattle. The field veterinarian reported the following:
- Affected animals had numerous nodules on the skin, mainly on the neck and shoulder region.
- Some nodules broke open and left ulcerative wounds.
- Some cows had nodular lesions on the udder.

d) What laboratory test confirms the disease, and which samples would you send? (1 mark)', 'd) PCR (real-time PCR) on skin nodule biopsies or scabs (and EDTA blood in the viraemic stage) confirms the disease; virus isolation, histopathology (intracytoplasmic inclusion bodies) and serology support it.', null, '[{"point": "PCR (real-time PCR) on skin nodule biopsies/ scabs (and EDTA blood) - confirmatory; also virus isolation, histopathology, serology", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["d) and e) were rewritten: the paper asked which confirmatory test is available at NCAH Serbithang and whether an LSD vaccine was in Bhutan''s national vaccination programme (2021) - facts that could not be confirmed."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Veterinary Science", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-vet2021-s4', 4, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'S4d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'S4d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The animal health authority in Sarpang informed the National Centre for Animal Health (NCAH), Serbithang about an unusual disease outbreak in cattle. The field veterinarian reported the following:
- Affected animals had numerous nodules on the skin, mainly on the neck and shoulder region.
- Some nodules broke open and left ulcerative wounds.
- Some cows had nodular lesions on the udder.

e) Which vaccines are used against this disease? (1 mark)', 'e) Live attenuated homologous LSD vaccines (Neethling strain) give the best protection; heterologous capripox vaccines (sheep pox or goat pox strains) are also used in several countries.', null, '[{"point": "Live attenuated homologous LSD vaccine (Neethling strain); heterologous sheep pox/ goat pox vaccines (capripox)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["d) and e) were rewritten: the paper asked which confirmatory test is available at NCAH Serbithang and whether an LSD vaccine was in Bhutan''s national vaccination programme (2021) - facts that could not be confirmed."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Veterinary Science", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-vet2021-s4', 5, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'S4e', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'S4e' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 1: Catch, neuter, vaccinate and release (CNVR) of stray dogs (field clinic, catching, preparation and anaesthesia)
Sterilisation of dogs is the scientifically and socially accepted method to control a growing dog population. In line with this, the protocol currently applied to control the dog population in Bhutan is called catch, neuter, vaccinate and release (CNVR). As a veterinary surgeon, you have the responsibility to play an active role in the sterilisation campaign to bring down the numbers and control the dog population. With this background, answer the following questions in the context of sterilising stray dogs.

1. List the general considerations in setting up a field clinic. (4 marks)', 'Choose the site with the local government and community: safe, clean, dry and sheltered, with good light, clean water and electricity (or a generator), close to where dogs are caught, with vehicle access and space. Plan a one-way layout with separate areas for receiving and holding caught dogs, preparation, surgery, recovery and cleaning/ sterilisation. Arrange enough cages or kennels, surgical tables, instrument sets and an autoclave or other sterilisation, drugs, vaccines (cold chain) and consumables. Organise a trained team (catchers, surgeons, para-vets, recovery staff) with rabies pre-exposure vaccination and PPE; safe disposal of sharps, tissues and other waste; record forms and dog identification; and biosecurity and noise/ welfare measures for the animals.', null, '[{"point": "Site: permission from local authorities/ community, safe, clean, dry, sheltered, good light, water and electricity, near the catching area, vehicle access", "marks": 2}, {"point": "Layout and resources: separate receiving/ holding, preparation, surgery, recovery and cleaning areas; cages/ kennels, sterilisation (autoclave), drugs and consumables, trained team, waste disposal, records, biosecurity and staff safety (rabies pre-exposure vaccination)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Veterinary Science", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-vet2021-case1', 1, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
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
  values ('ME', 'passage', 'Question 1: Catch, neuter, vaccinate and release (CNVR) of stray dogs (field clinic, catching, preparation and anaesthesia)
Sterilisation of dogs is the scientifically and socially accepted method to control a growing dog population. In line with this, the protocol currently applied to control the dog population in Bhutan is called catch, neuter, vaccinate and release (CNVR). As a veterinary surgeon, you have the responsibility to play an active role in the sterilisation campaign to bring down the numbers and control the dog population. With this background, answer the following questions in the context of sterilising stray dogs.

2. List and describe the methods of catching dogs practised in Bhutan. (8 marks)', '(i) Hand catching: trained catchers approach the dog calmly, often luring it with food, and hold it by the scruff and the loose skin of the back, lifting it into a cage; a muzzle or tape is used if needed. Suited to friendly and community-fed dogs.
(ii) Net catching: a large, soft, long-handled ''butterfly'' net is placed or thrown over the dog, which is then lifted and transferred into a cage. It is humane and useful for dogs that cannot be approached by hand.
(iii) Trap cages and food luring: baited cages with a drop door, or luring with food by people who feed the dogs, for shy dogs; the community helps identify and bring dogs.
(iv) Chemical immobilisation: a blowpipe or dart gun delivers a sedative (e.g. xylazine-ketamine) to aggressive or hard-to-catch dogs, which are then picked up and monitored.
Catch-poles and wire snares are avoided or used only as a last resort because they can injure and choke dogs. In all methods: minimum force and stress, catchers vaccinated against rabies, dogs transported in cages, and the location noted so each dog is released where it was caught.', null, '[{"point": "Hand catching: trained catchers approach calmly, lure with food, grab by the scruff/ loose skin and lift, muzzle if needed; suited to friendly dogs", "marks": 2}, {"point": "Net catching: large soft ''butterfly'' net thrown or brought over the dog, then transferred to a cage; humane, for less friendly dogs", "marks": 2}, {"point": "Trap cages/ food luring: baited drop or trap cages for shy dogs and feeders'' dogs; community helps", "marks": 2}, {"point": "Chemical immobilisation: blowpipe/ dart with sedative (e.g. xylazine-ketamine) for aggressive or hard-to-catch dogs; catch-poles/ snares only as a last resort, as they can injure - humane handling, minimise stress", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Which catching methods are used in Bhutan''s CNVR programme (hand, net, trap cage, dart) should be checked by an expert."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Veterinary Science", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-vet2021-case1', 2, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 1: Catch, neuter, vaccinate and release (CNVR) of stray dogs (field clinic, catching, preparation and anaesthesia)
Sterilisation of dogs is the scientifically and socially accepted method to control a growing dog population. In line with this, the protocol currently applied to control the dog population in Bhutan is called catch, neuter, vaccinate and release (CNVR). As a veterinary surgeon, you have the responsibility to play an active role in the sterilisation campaign to bring down the numbers and control the dog population. With this background, answer the following questions in the context of sterilising stray dogs.

3. List and describe the process before the dog is prepared for surgery. (4 marks)', 'On arrival each dog is given an identification (cage card), and the place where it was caught, sex, approximate age, body condition and weight are recorded. A clinical examination is done: sick, very young, very weak or injured dogs are treated or excluded, and dogs already ear-notched (sterilised) are not operated again. Dogs are rested in clean cages with water and fasted from food for about 8-12 hours (water withdrawn about 2 hours before). Then premedication and anaesthesia are given, the surgical site is clipped and given an initial scrub away from the theatre, the bladder is expressed, eye lubricant applied, and the dog is positioned on the table for the final aseptic preparation.', null, '[{"point": "Receive and record: identification/ cage card, location caught, sex, approximate age, weight; clinical examination - exclude sick, very young or debilitated dogs; already notched/ sterilised dogs released", "marks": 2}, {"point": "Rest and fasting (food about 8-12 h, water until about 2 h before), check pregnancy/ lactation per protocol, premedication, clipping and initial scrub, bladder expression, positioning", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Veterinary Science", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-vet2021-case1', 3, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 1: Catch, neuter, vaccinate and release (CNVR) of stray dogs (field clinic, catching, preparation and anaesthesia)
Sterilisation of dogs is the scientifically and socially accepted method to control a growing dog population. In line with this, the protocol currently applied to control the dog population in Bhutan is called catch, neuter, vaccinate and release (CNVR). As a veterinary surgeon, you have the responsibility to play an active role in the sterilisation campaign to bring down the numbers and control the dog population. With this background, answer the following questions in the context of sterilising stray dogs.

4. Describe the process of administering anaesthesia. (4 marks)', 'Weigh the dog (or estimate weight) and calculate doses. Premedicate with atropine (about 0.04 mg/kg SC or IM) to reduce salivation and bradycardia, and a sedative such as xylazine (about 1 mg/kg IM). After about 10 minutes induce anaesthesia with ketamine (about 5-10 mg/kg IM, or IV slowly to effect) - xylazine-ketamine or diazepam-ketamine combinations are commonly used in field programmes; place an IV catheter and give top-up doses as needed (propofol or isoflurane by endotracheal tube where available). Check the depth of anaesthesia (loss of pedal reflex, jaw tone, eye position), and monitor breathing, heart rate, mucous membrane colour and temperature throughout; apply eye lubricant and keep the dog warm. At the end, reverse xylazine with yohimbine or atipamezole if needed and monitor until the dog is fully recovered.', null, '[{"point": "Weigh/ estimate weight, calculate doses; premedication atropine (about 0.04 mg/kg SC/IM) and xylazine (about 1 mg/kg IM) or other sedative", "marks": 1.5}, {"point": "Induction: ketamine (about 5-10 mg/kg IM, or IV to effect) - commonly xylazine-ketamine or diazepam-ketamine; maintain with IV top-ups (or propofol/ isoflurane where available)", "marks": 1.5}, {"point": "Monitoring: reflexes, depth, breathing, heart rate, mucous membranes, temperature; eye lubricant, keep warm; reversal (yohimbine/ atipamezole) and recovery", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Veterinary Science", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-vet2021-case1', 4, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 2: Catch, neuter, vaccinate and release (CNVR) of stray dogs (surgery, ear notching and disinfection)
Sterilisation of dogs is the scientifically and socially accepted method to control a growing dog population. In line with this, the protocol currently applied to control the dog population in Bhutan is called catch, neuter, vaccinate and release (CNVR). As a veterinary surgeon, you have the responsibility to play an active role in the sterilisation campaign to bring down the numbers and control the dog population. With this background, answer the following questions in the context of sterilising stray dogs.

1. Describe the process of performing surgery (ovariohysterectomy) in a female dog, including post-operative care. (12 marks)', 'Preparation: place the anaesthetised dog in dorsal recumbency, clip and aseptically prepare the ventral abdomen and drape it; the surgeon scrubs, gowns and gloves and uses a sterile instrument pack.
Approach: make a ventral midline skin incision just caudal to the umbilicus (about 3-6 cm, longer in large or pregnant dogs; a flank approach is an alternative in some programmes); incise the linea alba. Locate the left uterine horn with a spay hook (or finger), follow it to the ovary, and stretch or break the suspensory ligament to exteriorise the ovary.
Ligation: make a window in the broad ligament and place three clamps on the ovarian pedicle (three-clamp technique); ligate below the lowest clamp with absorbable suture (e.g. polyglactin 910 or chromic catgut 2-0) - an encircling and a transfixing ligature - cut between the clamps and check the stump for bleeding before returning it. Repeat on the right side. Clamp and ligate the uterine body with the uterine vessels just cranial to the cervix, transect and check the stump for bleeding, and remove the uterus with both ovaries.
Closure: close the linea alba with absorbable suture (simple interrupted or continuous), then the subcutaneous tissue, and the skin with an intradermal (buried) absorbable pattern in field CNVR so no sutures need removing.
Post-operative care: give an analgesic (e.g. meloxicam 0.2 mg/kg first dose, then 0.1 mg/kg) and an antibiotic if the protocol requires; vaccinate against rabies and ear-notch while still anaesthetised; recover the dog in a clean, warm, dry cage on bedding, monitored until it is fully awake and can stand; check the wound and gums for bleeding; give water and then food once fully recovered; keep females about 24-72 hours (males shorter) to check for complications, and release them at the place where they were caught.', null, '[{"point": "Preparation: dorsal recumbency, clip and aseptic prep of ventral abdomen, drape; surgeon scrub, gown, gloves; sterile instruments", "marks": 2}, {"point": "Approach: ventral midline incision just caudal to umbilicus (or flank approach); incise linea alba; locate uterine horn with spay hook; break/ stretch suspensory ligament; exteriorise ovary", "marks": 2.5}, {"point": "Ligation: three-clamp technique on ovarian pedicle, transfixing/ encircling ligatures (absorbable, e.g. polyglactin/ catgut), check bleeding; repeat other side; ligate uterine body and vessels cranial to cervix, transect, check stumps", "marks": 3}, {"point": "Closure: linea alba (absorbable, simple interrupted/ continuous), subcutaneous, skin (intradermal absorbable in field CNVR)", "marks": 2}, {"point": "Post-operative: analgesic (meloxicam), antibiotic as protocol, warm clean recovery cage, monitor until fully awake, wound check, food/ water after recovery, rabies vaccination and ID, hold about 24-72 h, release at catching site", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Veterinary Science", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-vet2021-case2', 1, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 7.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 2: Catch, neuter, vaccinate and release (CNVR) of stray dogs (surgery, ear notching and disinfection)
Sterilisation of dogs is the scientifically and socially accepted method to control a growing dog population. In line with this, the protocol currently applied to control the dog population in Bhutan is called catch, neuter, vaccinate and release (CNVR). As a veterinary surgeon, you have the responsibility to play an active role in the sterilisation campaign to bring down the numbers and control the dog population. With this background, answer the following questions in the context of sterilising stray dogs.

2. List and describe the process of ear notching. (4 marks)', 'Ear notching gives a permanent mark, visible from a distance, that a dog has been sterilised and vaccinated, so it is not caught and operated again. It is done under the same anaesthesia, after surgery: the ear tip is cleaned with antiseptic; a pair of artery forceps or a clamp is placed across the pinna for a few seconds to crush the vessels; a V-shaped notch (or the tip) of about 1 cm is cut with sterile sharp scissors on the ear set by the programme''s protocol; bleeding is stopped with pressure, cautery or haemostatic powder; antiseptic and fly repellent are applied; and the notch is recorded in the register with the dog''s details.', null, '[{"point": "Purpose: permanent visible mark that the dog is sterilised and vaccinated - avoids re-catching", "marks": 1}, {"point": "Done under the same anaesthesia, aseptic: clip/ clean ear tip, apply clamp/ artery forceps, cut a V-shaped notch (or tip) of about 1 cm on the ear set by the protocol with sterile scissors", "marks": 2}, {"point": "Haemostasis (forceps, pressure, cautery/ haemostatic powder), antiseptic and fly repellent, record in register", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["The ear (left/ right) and notch shape used in Bhutan''s CNVR protocol could not be confirmed: an expert should check."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Veterinary Science", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-vet2021-case2', 2, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 2: Catch, neuter, vaccinate and release (CNVR) of stray dogs (surgery, ear notching and disinfection)
Sterilisation of dogs is the scientifically and socially accepted method to control a growing dog population. In line with this, the protocol currently applied to control the dog population in Bhutan is called catch, neuter, vaccinate and release (CNVR). As a veterinary surgeon, you have the responsibility to play an active role in the sterilisation campaign to bring down the numbers and control the dog population. With this background, answer the following questions in the context of sterilising stray dogs.

3. List and describe the cleaning and disinfection process after surgery. (4 marks)', 'Instruments: rinse off blood immediately in cold water, soak in detergent or enzymatic solution, scrub (including hinges and serrations), rinse, dry and inspect, then pack and sterilise them (autoclave, or chemical sterilisation if no autoclave). Theatre, tables, cages and floors: remove all organic matter, wash with detergent and water, then apply a disinfectant (e.g. 0.5-1% sodium hypochlorite, a quaternary ammonium compound or Virkon) for the recommended contact time and let dry; wash drapes, gowns and towels. Waste: put needles and blades in sharps containers; dispose of removed tissues and contaminated swabs by incineration or deep burial; separate general waste. Staff wear PPE (gloves, aprons, boots) and wash hands; the cleaning is recorded.', null, '[{"point": "Instruments: rinse off blood, soak in detergent/ enzymatic solution, scrub, rinse, dry, inspect, pack, sterilise (autoclave)", "marks": 1.5}, {"point": "Surfaces, tables, cages, floors: remove organic matter, wash with detergent, apply disinfectant (e.g. sodium hypochlorite, quaternary ammonium, Virkon) with contact time, dry; linen washed", "marks": 1.5}, {"point": "Waste: segregate sharps (sharps container), anatomical/ infectious waste (incineration/ deep burial), general waste; PPE and hand washing; records", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Veterinary Science", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-vet2021-case2', 3, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 3: Pet dog identification (microchipping)
There are large numbers of Bhutanese keeping dogs as pets. Some are responsible and ensure animal welfare, but some are irresponsible, letting their pets roam freely, allowing them to breed indiscriminately and not complying with the provisions of the livestock legislation. Such free-roaming pet dogs are one of the sources of the growth of the stray dog population in Bhutan. Under the livestock legislation, all pet owners must register, identify and vaccinate their dogs against diseases such as rabies and others with potential risk to humans. The Department of Livestock has started registration and digital identification of pet dogs using microchips. With this background, answer the following questions.

1. What is a microchip? What are the benefits of microchipping a pet dog? (4 marks)', 'A microchip is a tiny passive radio-frequency identification (RFID) transponder, about the size of a grain of rice (about 12 x 2 mm), sealed in biocompatible glass and injected under the skin. It has no battery; when a scanner is passed over it, it transmits a unique 15-digit number (ISO 11784/11785 standard), which is linked to the dog''s and owner''s details in the registration database. Benefits: permanent identification that cannot be lost or altered like a collar or tag; lost or stolen dogs can be returned to their owners; it proves ownership and registration; it links the dog to its vaccination and sterilisation records; it helps enforce responsible ownership, because abandoned dogs can be traced to owners; and it supports disease control and the movement or travel of pets.', null, '[{"point": "Microchip: tiny (rice-grain, about 12 x 2 mm) passive RFID transponder in biocompatible glass, injected under the skin; carries a unique 15-digit number (ISO 11784/11785) read by a scanner, linked to the owner record in a database", "marks": 2}, {"point": "Benefits: permanent, tamper-proof identification; returns lost dogs to owners; proof of ownership/ registration; links to vaccination and sterilisation records; enforcement of responsible ownership (abandonment traced); disease control, travel/ movement", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Veterinary Science", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-vet2021-case3', 1, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'C3Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C3Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'C3Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C3Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C3Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 3: Pet dog identification (microchipping)
There are large numbers of Bhutanese keeping dogs as pets. Some are responsible and ensure animal welfare, but some are irresponsible, letting their pets roam freely, allowing them to breed indiscriminately and not complying with the provisions of the livestock legislation. Such free-roaming pet dogs are one of the sources of the growth of the stray dog population in Bhutan. Under the livestock legislation, all pet owners must register, identify and vaccinate their dogs against diseases such as rabies and others with potential risk to humans. The Department of Livestock has started registration and digital identification of pet dogs using microchips. With this background, answer the following questions.

2. Describe the process of implanting a microchip (microchipping) in a dog. (12 marks)', '1. Explain the procedure to the owner and complete the registration form with the owner''s and dog''s details.
2. Scan the whole dog (neck, shoulders, sides) to check that it has no microchip already.
3. Check the sterile microchip pack: scan it through the packaging to confirm the chip works and its number matches the barcode labels.
4. Restrain the dog gently, standing or sitting, with an assistant (muzzle if needed).
5. Prepare the site: the standard site is subcutaneous on the dorsal midline between the shoulder blades (some programmes use the left side of the neck); part the hair and wipe with an antiseptic or alcohol and let dry.
6. Remove the needle cap without touching the needle; lift a fold of loose skin, insert the needle under the skin (subcutaneously, not into muscle) at about 30-45 degrees, bevel up, to its full length, depress the plunger to deposit the chip, and withdraw the needle while pressing the skin at the insertion point.
7. Apply gentle pressure for a few seconds; check for bleeding and that the chip has not come out.
8. Scan the dog again to confirm the chip reads correctly and the number matches.
9. Record the microchip number on the registration form and in the database, stick the barcode labels on the form and on the pet''s record or registration card, and give the owner the card.
10. Dispose of the applicator safely in a sharps container.', null, '[{"point": "Before: owner consent/ details, check the dog for an existing chip by scanning the whole body, scan the new chip in its sterile pack to confirm the number matches the label", "marks": 3}, {"point": "Restraint and site: restrain dog standing or sitting; standard site - subcutaneous, dorsal midline between the shoulder blades (or left side of neck per national protocol); clean/ disinfect site", "marks": 3}, {"point": "Implant: remove needle cap, lift a fold of loose skin, insert needle subcutaneously at about 30-45 degrees, depress plunger to deposit chip, withdraw, apply pressure and massage gently", "marks": 3}, {"point": "After: scan to confirm chip reads, record number on registration form/ card and database with owner details, put barcode sticker on records, dispose of applicator in sharps", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["The implant site used in Bhutan (dorsal midline between the shoulder blades or left side of neck) should be checked by an expert."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Veterinary Science", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-vet2021-case3', 2, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'C3Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C3Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 7.0, 1 from me_q where key = 'C3Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C3Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C3Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 3: Pet dog identification (microchipping)
There are large numbers of Bhutanese keeping dogs as pets. Some are responsible and ensure animal welfare, but some are irresponsible, letting their pets roam freely, allowing them to breed indiscriminately and not complying with the provisions of the livestock legislation. Such free-roaming pet dogs are one of the sources of the growth of the stray dog population in Bhutan. Under the livestock legislation, all pet owners must register, identify and vaccinate their dogs against diseases such as rabies and others with potential risk to humans. The Department of Livestock has started registration and digital identification of pet dogs using microchips. With this background, answer the following questions.

3. What precautions do you need to take after microchipping a pet dog? (4 marks)', 'Re-scan the dog to confirm that the chip reads and the number is correct, and check the site for bleeding, swelling or the chip coming out. Advise the owner not to rub, press, bathe or groom the site for a day or two, to keep the dog from scratching it, and to watch for swelling, pain, infection or an abscess and report it. The chip should be scanned at later veterinary visits to check that it still reads and has not migrated. Make sure the number is entered correctly and linked to the owner in the database; the owner keeps the registration card safe and updates any change of details.', null, '[{"point": "Scan again to confirm the chip reads; check site for bleeding, swelling or chip loss", "marks": 1.5}, {"point": "Advise owner: avoid rubbing, bathing or pressing the site for 1-2 days, watch for swelling, infection or abscess, report problems; re-scan at later visits (migration)", "marks": 1.5}, {"point": "Records: number correctly entered and linked to owner; owner keeps card and updates details", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Veterinary Science", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-vet2021-case3', 3, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'C3Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C3Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'C3Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C3Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C3Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 4: Pet dog registration
There are large numbers of Bhutanese keeping dogs as pets. Some are responsible and ensure animal welfare, but some are irresponsible, letting their pets roam freely, allowing them to breed indiscriminately and not complying with the provisions of the livestock legislation. Such free-roaming pet dogs are one of the sources of the growth of the stray dog population in Bhutan. Under the livestock legislation, all pet owners must register, identify and vaccinate their dogs against diseases such as rabies and others with potential risk to humans. The Department of Livestock has started registration and digital identification of pet dogs using microchips. With this background, answer the following questions.

1. After the pet dog is microchipped, which records is the pet owner required to keep up to date with the relevant authority? (5 marks)', 'The owner must inform the authority of: (1) any change of address, telephone number or other contact details; (2) a change of ownership - sale, gift or transfer - with the new owner''s details; (3) the death of the dog, or if the dog is lost, stolen or found; (4) vaccinations, especially the annual rabies booster and other vaccines; and (5) sterilisation, movement of the dog to another place or out of the country, and renewal of registration when due.', null, '[{"point": "Change of owner''s address, phone or contact details", "marks": 1}, {"point": "Change of ownership (sale, gift, transfer) with the new owner''s details", "marks": 1}, {"point": "Death of the dog, or the dog lost/ stolen/ found", "marks": 1}, {"point": "Vaccination records - rabies (and other) boosters", "marks": 1}, {"point": "Sterilisation status, movement/ relocation to another dzongkhag or export, renewal of registration", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Veterinary Science", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-vet2021-case4', 1, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'C4Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C4Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C4Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C4Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C4Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 4: Pet dog registration
There are large numbers of Bhutanese keeping dogs as pets. Some are responsible and ensure animal welfare, but some are irresponsible, letting their pets roam freely, allowing them to breed indiscriminately and not complying with the provisions of the livestock legislation. Such free-roaming pet dogs are one of the sources of the growth of the stray dog population in Bhutan. Under the livestock legislation, all pet owners must register, identify and vaccinate their dogs against diseases such as rabies and others with potential risk to humans. The Department of Livestock has started registration and digital identification of pet dogs using microchips. With this background, answer the following questions.

2. Describe the process of pet dog registration, with the different types of details you would collect about the pet and the pet owner. (12 marks)', 'Process: the owner applies to the nearest veterinary hospital or livestock office (or through the online system where available) and brings the dog. The veterinarian examines the dog and scans it for an existing microchip; if there is none, the dog is microchipped. The dog is vaccinated against rabies (and other diseases) if not up to date, and sterilisation is advised and recorded. All details are entered in the register or database, a registration number and card are issued to the owner, and the owner is told about renewal, updating records and their responsibilities.
Owner details: full name, citizenship identity card (or work permit) number, telephone number and e-mail, permanent and present address (dzongkhag, gewog or thromde, village or house number), and the number of dogs owned.
Pet details: name, species, breed, sex, age or date of birth, colour and distinctive markings, a photograph, microchip number, sterilisation status (date and place), vaccination history (vaccine, date, batch number and next due date), health status and any other identification.', null, '[{"point": "Process: owner applies at the veterinary hospital/ livestock office (or online), brings the dog; clinical examination; scan for an existing chip; microchip and vaccinate (rabies) if not done; sterilisation advised/ recorded", "marks": 4}, {"point": "Owner details: name, citizenship ID/ work permit number, contact number, email, address (dzongkhag, gewog/ thromde, village/ house), number of dogs owned", "marks": 3}, {"point": "Pet details: name, species, breed, sex, age/ date of birth, colour and markings, photo, microchip number, sterilisation status, vaccination history (date, vaccine, batch), health status", "marks": 3}, {"point": "Record entered in the register/ database, registration number and card issued to the owner, renewal and updates explained, fee if any", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["The registration details and process used by Bhutan''s livestock offices should be checked by an expert."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Veterinary Science", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-vet2021-case4', 2, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'C4Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C4Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 7.0, 1 from me_q where key = 'C4Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C4Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C4Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'African swine fever is caused by a large DNA virus of the family', null, 'ASF virus is the only member of Asfarviridae; classical swine fever is a pestivirus (Flaviviridae), FMD a picornavirus, Newcastle disease a paramyxovirus.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Paramyxoviridae', false, 1), ('B', 'Asfarviridae', true, 2), ('C', 'Picornaviridae', false, 3), ('D', 'Flaviviridae', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The antidote of choice for organophosphate poisoning in cattle is', null, 'Atropine blocks the muscarinic effects of acetylcholine excess (with pralidoxime where available); vitamin K1 is for anticoagulant rodenticides, sodium thiosulphate for cyanide.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Atropine sulphate', true, 1), ('B', 'Sodium thiosulphate', false, 2), ('C', 'Vitamin K1', false, 3), ('D', 'Calcium borogluconate', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A farmer reports that one of his cows died suddenly overnight. Dark, unclotted blood is oozing from the nose, mouth and anus, and the carcass is bloated with no rigor mortis.

a) What disease do you suspect, and what is its causative agent? (2 marks)', 'a) Anthrax, caused by Bacillus anthracis, a Gram-positive, spore-forming, capsulated rod: sudden death with dark unclotted blood from the natural openings, rapid bloating and absence of rigor mortis.', null, '[{"point": "Anthrax; Bacillus anthracis (Gram-positive, spore-forming, capsulated rod)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-vet2021-s5', 1, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'S5a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S5a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S5a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S5a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A farmer reports that one of his cows died suddenly overnight. Dark, unclotted blood is oozing from the nose, mouth and anus, and the carcass is bloated with no rigor mortis.

b) Why must the carcass not be opened, and how would you confirm the diagnosis? (2 marks)', 'b) The vegetative bacilli in an unopened carcass are destroyed by putrefaction; if the carcass is opened, they are exposed to air and form spores that survive in soil for decades and infect animals and people. Diagnosis: take blood from an ear vein (or a superficial vessel) with a syringe, make thin smears and stain with polychrome methylene blue (M''Fadyean reaction) - square-ended rods in chains with a pink capsule; send a swab or blood sample safely packed for culture and PCR.', null, '[{"point": "Opening exposes bacilli to air - they form resistant spores that contaminate soil for decades and infect people/ animals; confirm with a blood smear from an ear vein/ superficial vessel stained with polychrome methylene blue (M''Fadyean) - square-ended rods with pink capsule; PCR/ culture at the laboratory", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-vet2021-s5', 2, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'S5b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S5b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S5b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S5b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A farmer reports that one of his cows died suddenly overnight. Dark, unclotted blood is oozing from the nose, mouth and anus, and the carcass is bloated with no rigor mortis.

c) What control measures would you take? (2 marks)', 'c) Report immediately (notifiable and zoonotic). Do not open, skin or eat the carcass; burn it or bury it deep (about 2 m) on the spot with quicklime; disinfect the area and objects with formalin or 10% caustic soda; quarantine the farm and stop movement of animals and products; vaccinate in-contact and nearby animals (live spore Sterne vaccine; annually in endemic areas) and treat in-contact animals with penicillin or oxytetracycline; use protective clothing and refer exposed people to the health centre.', null, '[{"point": "Report (notifiable, zoonotic); do not open, skin or eat; bury deep (about 2 m with lime) or burn on the spot; disinfect (formalin, 10% NaOH); quarantine; ring vaccination (Sterne spore vaccine) and annual vaccination in endemic areas; treat in-contacts (penicillin/ oxytetracycline); PPE and inform health for exposed people", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-vet2021-s5', 3, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'S5c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S5c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S5c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S5c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Bovine babesiosis is a tick-borne disease of cattle.

a) Name the causative agents and the vector. (2 marks)', 'a) Babesia bigemina and Babesia bovis, protozoa that multiply inside red blood cells, transmitted by the one-host tick Rhipicephalus (Boophilus) microplus.', null, '[{"point": "Babesia bigemina and Babesia bovis (intra-erythrocytic protozoa); vector: one-host Rhipicephalus (Boophilus) microplus ticks", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-vet2021-s6', 1, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'S6a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S6a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S6a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S6a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Bovine babesiosis is a tick-borne disease of cattle.

b) Describe its main clinical signs. (2 marks)', 'b) High fever, dullness and loss of appetite, haemolytic anaemia with pale then jaundiced mucous membranes, haemoglobinuria (red or coffee-coloured urine - ''red water''), fast breathing and heart rate, drop in milk yield, abortion in pregnant cows; B. bovis can cause nervous signs (cerebral babesiosis); untreated cases may die. Diagnosis: Giemsa-stained thin blood smear shows the parasites in red cells.', null, '[{"point": "High fever, haemolytic anaemia, haemoglobinuria (red/ coffee-coloured urine), jaundice, pale mucous membranes, weakness, drop in milk yield, abortion; B. bovis cerebral signs; death", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-vet2021-s6', 2, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'S6b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S6b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S6b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S6b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Bovine babesiosis is a tick-borne disease of cattle.

c) Outline its treatment and control. (2 marks)', 'c) Treatment: diminazene aceturate (3.5 mg/kg deep IM) or imidocarb dipropionate (1.2-3 mg/kg SC); supportive care - blood transfusion in severe anaemia, fluids, haematinics and rest. Control: regular tick control by acaricide dipping, spraying or pour-ons and pasture management; quarantine, examination and tick treatment of newly bought animals; live attenuated vaccines (premunition) where available; imidocarb gives some weeks of protection in high-risk periods.', null, '[{"point": "Treatment: diminazene aceturate (3.5 mg/kg IM) or imidocarb dipropionate, blood transfusion/ fluids, haematinics; control: tick control (acaricide dipping/ spraying, pasture management), premunition/ vaccination where available, quarantine and treatment of new animals", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-vet2021-s6', 3, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'S6c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S6c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S6c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S6c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 4: Pet dog registration
There are large numbers of Bhutanese keeping dogs as pets. Some are responsible and ensure animal welfare, but some are irresponsible, letting their pets roam freely, allowing them to breed indiscriminately and not complying with the provisions of the livestock legislation. Such free-roaming pet dogs are one of the sources of the growth of the stray dog population in Bhutan. Under the livestock legislation, all pet owners must register, identify and vaccinate their dogs against diseases such as rabies and others with potential risk to humans. The Department of Livestock has started registration and digital identification of pet dogs using microchips. With this background, answer the following questions.

3. Why is it important that pet owners register, identify and vaccinate their dogs? (3 marks)', 'Vaccination protects dogs and people from rabies and other zoonoses, and registered dogs can be checked for vaccination status. Registration and identification make owners accountable - dogs that roam, breed freely or are abandoned can be traced to their owners - which reduces the growth of the stray population and allows the livestock legislation to be enforced. They also help return lost dogs and give the authority records for disease control, sterilisation and dog population planning.', null, '[{"point": "Rabies and zoonosis control - vaccinated, traceable dogs; public health", "marks": 1}, {"point": "Responsible ownership and accountability - abandoned or roaming dogs traced to owners, fewer strays, enforcement of the law", "marks": 1}, {"point": "Lost dogs returned, records for disease control, sterilisation and population planning", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-vet2021-case4', 3, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'C4Q3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C4Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C4Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C4Q3';
commit;

-- ME Paper III (Technical, Veterinary Science): BCSE 2018, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'veterinary-science', 'Veterinary Science' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'veterinary-science') is null then raise exception 'unknown specialisation veterinary-science'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In August 2018, which swine disease outbreak reported from China had potential to spread and paralyse pork industry in the region?', null, 'African swine fever was first reported in China (Liaoning) in August 2018 and then spread across Asia, devastating pig production.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Veterinary Science", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Porcine reproductive and respiratory syndrome', false, 1), ('B', 'Porcine circovirus', false, 2), ('C', 'Classical swine fever', false, 3), ('D', 'African swine fever', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'One of these diseases is globally eradicated?', null, 'Rinderpest was declared globally eradicated by OIE (WOAH) and FAO in 2011 - the second disease eradicated after smallpox.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Veterinary Science", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Marburg hemorrhagic fever', false, 1), ('B', 'Rinderpest disease', true, 2), ('C', 'Eastern equine encephalitis', false, 3), ('D', 'Crimean-Congo hemorrhagic fever', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Parasitic infection in yak involving nervous system is', null, 'Gid (coenurosis) - the larval cyst (Coenurus cerebralis) of Taenia multiceps develops in the brain, causing circling and other nervous signs.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Veterinary Science", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Gid', true, 1), ('B', 'Hypodermosis', false, 2), ('C', 'Trichinellosis', false, 3), ('D', 'Fascioliasis', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Besides dogs, many people also keep cat as pet. Cats are known to be infected with disease that can be a potential threat to pregnant women. Which is this disease?', null, 'Cats shed Toxoplasma gondii oocysts; infection in pregnant women can cause abortion or congenital toxoplasmosis.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Veterinary Science", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Feline panleucopenia', false, 1), ('B', 'Toxoplasmosis', true, 2), ('C', 'Parainfluenza', false, 3), ('D', 'Lymes disease', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A calf has a skin disease with multiple circular patches. The patches are devoid of hair and can infect humans. What is the disease?', null, 'Ringworm (dermatophytosis, mainly Trichophyton verrucosum in calves) gives circular, hairless, crusty patches and is zoonotic.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Veterinary Science", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Melanoma', false, 1), ('B', 'Alopecia', false, 2), ('C', 'Ringworm', true, 3), ('D', 'Scald', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following disease is caused by Mycobacterium avium subspecies paratuberculosis?', null, 'Mycobacterium avium subsp. paratuberculosis causes Johne''s disease (paratuberculosis), a chronic enteritis of ruminants.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Veterinary Science", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Inflammatory bowel disease', false, 1), ('B', 'Johne’s disease', true, 2), ('C', 'Gastroenteritis', false, 3), ('D', 'Crohn’s disease', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Chicks receive Marek’s disease vaccine at', null, 'Marek''s disease vaccine is given at day-old (0 day) in the hatchery, or in ovo at 18 days of incubation.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Veterinary Science", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '14 days age', false, 1), ('B', '3 days age', false, 2), ('C', '0 day age', true, 3), ('D', '7 days age', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Hormone responsible for stimulating follicular development and bringing females in heat is', null, 'Oestrogen from the growing follicles brings the female into heat (oestrus behaviour); FSH, not listed, drives follicle growth.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Veterinary Science", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Oestrogen', true, 1), ('B', 'Prolactin', false, 2), ('C', 'Oxytocin', false, 3), ('D', 'Progesterone', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the temperature and time combination of high temperature and short time (HTST) milk pasteurization?', null, 'HTST pasteurisation: 72 °C (161 °F) for 15 seconds; 63 °C for 30 minutes is the batch (LTLT) method.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Veterinary Science", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '63°C for 30 min', false, 1), ('B', '115°C for 20 min', false, 2), ('C', '138°C for 2 sec', false, 3), ('D', '72°C for 15 sec', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Breeding practice where two different breeds are bred together to generate hybrid vigour in progeny is called', null, 'Mating animals of two different breeds to obtain hybrid vigour (heterosis) is crossbreeding.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Veterinary Science", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Inbreeding', false, 1), ('B', 'Outbreeding', false, 2), ('C', 'Line breeding', false, 3), ('D', 'Cross breeding', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which is the odd animal in the following in terms of digestive system?', null, 'The pig is a monogastric (simple-stomached) animal; cow, sheep and goat are ruminants.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Veterinary Science", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Sheep', false, 1), ('B', 'Goat', false, 2), ('C', 'Pig', true, 3), ('D', 'Cow', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which term defines the accumulation of fluid in the abdominal cavity?', null, 'Ascites is accumulation of fluid in the peritoneal (abdominal) cavity; hydrothorax is in the chest.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Veterinary Science", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Ascites', true, 1), ('B', 'Hepatitis', false, 2), ('C', 'Pleuritis', false, 3), ('D', 'Hydrothorax', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A cow has a history of recurrent bloat, pulls out her tongue while walking down hill and has a recent history of feeding in city waste landfill sites.

a) What is your diagnosis? (1 mark)', 'a) Traumatic reticuloperitonitis (hardware disease), possibly progressing to traumatic reticulopericarditis. Grazing at landfill sites lets the cow swallow sharp metal objects (wire, nails), which sink into the reticulum and pierce its wall when it contracts; pain makes her reluctant to walk downhill (grunting, abnormal posture), and the damage to the vagus nerve and adhesions cause recurrent bloat.', null, '[{"point": "Traumatic reticuloperitonitis/ reticulopericarditis (hardware disease) from swallowed sharp metal (wire, nails) at a landfill", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Veterinary Science", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-vet2018-s2', 1, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'S2a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'S2a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A cow has a history of recurrent bloat, pulls out her tongue while walking down hill and has a recent history of feeding in city waste landfill sites.

b) What are the organs involved in this condition? (2.5 marks)', 'b) Organs: the reticulum (penetrated first), then the diaphragm and peritoneum (local or diffuse peritonitis), and in front of the diaphragm the pericardium and heart (traumatic pericarditis); sometimes the liver, spleen, lungs and pleura (abscesses, pleurisy). The vagus nerve may be damaged (vagal indigestion).', null, '[{"point": "Reticulum (perforated), then diaphragm, peritoneum (local peritonitis), pericardium and heart (traumatic pericarditis); sometimes liver, spleen, lungs/ pleura", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Veterinary Science", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-vet2018-s2', 2, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'S2b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'S2b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A cow has a history of recurrent bloat, pulls out her tongue while walking down hill and has a recent history of feeding in city waste landfill sites.

c) What are the diagnostic aids that you may use to diagnose this condition? (2.5 marks)', 'c) Diagnostic aids: history and clinical examination - fever, arched back, abducted elbows, grunt; pain tests (withers pinch test, pole or bar test under the xiphoid, deep pressure over the reticulum, walking the cow downhill); auscultation of the heart for muffled sounds, splashing or friction rubs, with jugular distension and brisket oedema in pericarditis; a metal detector or compass over the reticulum; radiography of the reticulum to see the foreign body; ultrasonography for reticular adhesions and pericardial fluid; haematology (neutrophilia with left shift, raised fibrinogen and total protein); abdominocentesis or pericardiocentesis; and exploratory rumenotomy, which is diagnostic and treatment.', null, '[{"point": "Pain tests: withers pinch, pole/ bar test, pressure over the xiphoid, grunt on walking down slope; auscultation (muffled heart, splashing/ friction sounds), jugular distension, brisket oedema", "marks": 1}, {"point": "Metal detector/ compass, radiography of the reticulum, ultrasonography (reticulum, pericardial fluid); haematology - neutrophilia with left shift, high fibrinogen and total protein; abdominocentesis/ pericardiocentesis; exploratory rumenotomy", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Veterinary Science", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-vet2018-s2', 3, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'S2c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'S2c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S2c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S2c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S2c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'You were informed that a dog suspected to be rabid has bitten school children. The dog was reported dead after two days.

a) What sample would you collect for laboratory confirmation of rabies? What preservative would you use for the sample collected? (2.5 marks)', 'a) Collect the whole head (or the brain) of the dead dog - the brainstem, hippocampus (Ammon''s horn), cerebellum and thalamus are needed for the fluorescent antibody test. Wear full protective clothing, gloves and eye protection (or use the less risky foramen magnum/ straw sampling method). Send it chilled at about 4 °C in a leak-proof triple package with ice packs; if it cannot reach the laboratory within a day or two, preserve it in 50% glycerol saline. Do not put it in formalin, which prevents FAT and virus isolation (formalin is only for histopathology).', null, '[{"point": "Sample: the whole head or brain (brainstem, hippocampus/ Ammon''s horn, cerebellum, thalamus), collected with full PPE (or by an approved straw/ foramen magnum method)", "marks": 1.5}, {"point": "Preservative: send chilled at 4 °C with ice packs, or in 50% glycerol saline if there will be delay (not formalin for FAT; formalin only for histopathology)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["c) Check the post-exposure schedule against Bhutan''s current national rabies prevention and control guideline (WHO 2018 schedules given)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Veterinary Science", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-vet2018-s3', 1, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'S3a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'S3a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'You were informed that a dog suspected to be rabid has bitten school children. The dog was reported dead after two days.

b) Mention one brand name of a commonly used anti-rabies vaccine. (1 mark)', 'b) Rabipur (purified chick embryo cell vaccine) for humans; other examples - Verorab, Abhayrab, Vaxirab (human), and Raksharab, Nobivac Rabies, Rabisin, Defensor (veterinary).', null, '[{"point": "Any one correct brand, e.g. Rabipur, Verorab, Abhayrab, Vaxirab (human); Raksharab, Nobivac Rabies, Rabisin, Defensor (veterinary)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["c) Check the post-exposure schedule against Bhutan''s current national rabies prevention and control guideline (WHO 2018 schedules given)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Veterinary Science", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-vet2018-s3', 2, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'S3b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'S3b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'You were informed that a dog suspected to be rabid has bitten school children. The dog was reported dead after two days.

c) Mention the post-exposure vaccination schedule for bite cases from a rabies-suspected dog. (2.5 marks)', 'c) The bites are category III exposures. First wash every wound thoroughly with soap and running water for about 15 minutes and apply an antiseptic (povidone-iodine or alcohol). Give rabies immunoglobulin (or monoclonal antibody) infiltrated into and around the wounds on day 0. Vaccine (WHO 2018): intradermal regimen - 0.1 mL at two sites on days 0, 3 and 7; or intramuscular regimen - one dose on days 0, 3, 7 and one between days 14 and 28 (the older Essen schedule 0, 3, 7, 14, 28 and the Zagreb 2-1-1 schedule are also used). Because the dog died within two days, rabies is highly likely, so the full course must be completed; also trace and vaccinate in-contact animals.', null, '[{"point": "Wash wounds with soap and running water for 15 minutes and antiseptic; category III bites: rabies immunoglobulin into and around the wounds on day 0", "marks": 1}, {"point": "Vaccine (WHO 2018): intradermal 2 sites on days 0, 3 and 7, or intramuscular 1 dose on days 0, 3, 7 and between 14 and 28 (Essen 0, 3, 7, 14, 28 or Zagreb 2-1-1 also accepted); complete the course since the dog died", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["c) Check the post-exposure schedule against Bhutan''s current national rabies prevention and control guideline (WHO 2018 schedules given)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Veterinary Science", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-vet2018-s3', 3, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'S3c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'S3c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S3c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S3c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 1: Sterilisation of a female and a male dog (instruments and castration)
You are a duty veterinarian in one of the well-established veterinary hospitals. Female and male dogs (two dogs) are presented to you for sterilisation (ovariohysterectomy and castration). You have agreed to perform these surgeries. Answer the following questions considering the above scenario.

1. List all the surgical tools and other accessories that you may use for surgery. (10 marks)', 'Surgical instruments (sterilised in packs):
- Cutting: scalpel handles No. 3 (and No. 4) with blades No. 10, 15 (and 20/ 22); Metzenbaum (fine dissecting) scissors, Mayo scissors, suture-removal/ suture scissors.
- Grasping: thumb forceps - rat-tooth and Adson (tissue) forceps, plain dressing forceps; Allis tissue forceps.
- Haemostatic: mosquito haemostats, Kelly and Crile forceps, Rochester-Carmalt forceps (for clamping the ovarian pedicle and uterine body).
- Others: Mayo-Hegar needle holder; ovariohysterectomy (Snook) spay hook; Backhaus towel clamps; retractors (Senn, Gelpi); a sterile instrument tray and bowl.
Suture materials and needles: absorbable sutures - polyglactin 910 (Vicryl), polydioxanone (PDS) or chromic catgut, sizes 2-0 to 3-0, for ligating pedicles, the uterine body and spermatic cords and for closing the linea alba and subcutaneous tissue; non-absorbable monofilament nylon 2-0/3-0 (or absorbable intradermal sutures) for skin; cutting and round-bodied needles.
Asepsis and theatre accessories: sterile drapes and fenestrated drapes, towels, gauze swabs, sterile gowns, gloves, caps and masks; clippers, surgical scrub (chlorhexidine or povidone-iodine) and spirit; autoclave or other sterilisation; theatre table, light, suction.
Anaesthesia and patient support: weighing scale, IV catheter, fluids (Ringer''s lactate, normal saline) and giving sets, syringes and needles, premedication and anaesthetic drugs (atropine, xylazine, ketamine, diazepam/ propofol), endotracheal tubes, anaesthetic machine with oxygen and isoflurane where available, monitoring equipment (stethoscope, pulse oximeter, thermometer), warming pad, emergency drugs (adrenaline, atropine, doxapram).
After surgery: antibiotics, analgesics (meloxicam), wound spray or dressing, bandages, an Elizabethan collar, and records/ consent forms.', null, '[{"point": "Cutting and grasping instruments: scalpel handles (No. 3/4) and blades (No. 10, 15, 20), Metzenbaum and Mayo scissors, suture scissors; thumb forceps (rat-tooth, Adson), Allis tissue forceps", "marks": 2.5}, {"point": "Haemostatic and holding: mosquito, Kelly, Crile and Rochester-Carmalt forceps; needle holder (Mayo-Hegar); spay (Snook) hook; towel clamps (Backhaus); retractors (Senn, Gelpi)", "marks": 2.5}, {"point": "Sutures and needles: absorbable (polyglactin 910/ Vicryl, PDS, catgut) 2-0/3-0 for ligatures and closure; non-absorbable (nylon) for skin; cutting and round-bodied needles", "marks": 2}, {"point": "Accessories: sterile drapes and towels, gauze swabs, gowns, gloves, caps, masks; instrument tray, autoclave/ sterilisation packs; clippers, scrub (chlorhexidine/ povidone-iodine), spirit", "marks": 1.5}, {"point": "Anaesthesia and support: IV catheter, fluids and giving set, syringes and needles, anaesthetic drugs and endotracheal tubes, anaesthetic machine/ oxygen, monitor, warming pad; emergency drugs; Elizabethan collar, bandages, wound spray", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Veterinary Science", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-vet2018-case1', 1, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 1: Sterilisation of a female and a male dog (instruments and castration)
You are a duty veterinarian in one of the well-established veterinary hospitals. Female and male dogs (two dogs) are presented to you for sterilisation (ovariohysterectomy and castration). You have agreed to perform these surgeries. Answer the following questions considering the above scenario.

2. Describe the surgical procedure in the male dog. (10 marks)', 'Castration (orchiectomy) by the prescrotal approach:
1. Under general anaesthesia (after premedication, induction and maintenance), place the dog in dorsal recumbency. Confirm that both testes are in the scrotum. Clip and aseptically scrub the prescrotal and caudal abdominal area (avoid clipping or scrubbing the sensitive scrotal skin), and drape.
2. Apply pressure on the scrotum to push one testis cranially into the prescrotal area. Make a 3-5 cm midline skin incision over it and incise the subcutaneous tissue.
3. Continue pressure to push the testis out through the incision. Closed technique: do not open the parietal vaginal tunic; break the fascial attachments (ligament of the tail of the epididymis) with a gauze swab to exteriorise the testis and spermatic cord. (Open technique: incise the parietal tunic over the testis, separate the ductus deferens and the vascular cord and ligate them separately and then together.)
4. Place two or three haemostatic forceps across the spermatic cord near the body wall (three-clamp technique). Remove the clamp closest to the body and place a circumferential ligature in its crush; add a transfixing or second ligature with absorbable suture (2-0 or 3-0 polyglactin). Cut the cord between the remaining clamps and the testis, then grasp the cord with thumb forceps, release the clamp and check for bleeding before allowing the cord to retract into the tunic.
5. Push the second testis into the same incision and repeat.
6. Close the subcutaneous tissue with a simple continuous absorbable suture and close the skin with intradermal or simple interrupted sutures. Clean the site. (In old dogs or those with scrotal disease, scrotal ablation may be done.) Give analgesia (e.g. meloxicam) and monitor recovery.', null, '[{"point": "Preparation: general anaesthesia, dorsal recumbency, clip and scrub the prescrotal area (not the scrotum), drape; check both testes descended", "marks": 2}, {"point": "Prescrotal incision: push one testis cranially into the prescrotal area, incise skin and subcutaneous tissue over it on the midline (about 3-5 cm)", "marks": 2}, {"point": "Exteriorise the testis; closed technique (keep parietal vaginal tunic intact) or open technique (incise the tunic); strip fascia; separate the ductus deferens and vessels", "marks": 2}, {"point": "Triple clamp (or two clamps) the spermatic cord; transfix/ circumferential ligatures with absorbable suture (2-0/3-0); transect, check for bleeding before releasing; repeat for the other testis through the same incision", "marks": 2.5}, {"point": "Close subcutaneous tissue (and intradermal/ skin sutures); clean the site; note scrotal ablation for large/ old dogs; recovery and analgesia", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Veterinary Science", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-vet2018-case1', 2, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 2: Cattle farm visit (retained placenta and babesiosis)
You made a visit to a cattle farm for regular health inspection. The farm management presented the following cases to you for your service:
- Retention of placenta (RoP) in a cow that had recently calved;
- A case of haemorrhagic septicaemia (HS);
- A case of haemoglobinuria (babesiosis).
You also collected specimens/ samples for disease screening from farm animals:
- Faecal samples;
- Blood samples (whole blood and serum).
Answer the following questions with the above background information.

1. Describe the complete process of fixing the retained placenta (RoP). (10 marks)', '1. Assessment: retained placenta (retained foetal membranes) is failure to expel the membranes within 12-24 hours of calving. Take the history (time of calving, dystocia, twins, abortion, premature birth, milk fever, nutrition - selenium/ vitamin E deficiency) and examine the cow - temperature, appetite, rumen movements, milk yield, signs of toxaemia, and a clean vaginal examination to check the membranes and the uterus.
2. Hygiene: tie the tail, wash the perineum with clean water and a mild antiseptic, wear arm-length gloves.
3. Manual removal: forceful manual removal is no longer recommended - it tears the caruncles, causes bleeding, pushes infection deeper and lowers fertility. Gentle traction is acceptable only when the membranes are already separated and come away easily; otherwise cut off the hanging part at the level of the vulva so it does not contaminate the area.
4. Medical treatment: oxytocin (about 20-40 IU IM, most useful within 24-48 hours of calving) or PGF2α to aid uterine contraction; calcium borogluconate if the cow is hypocalcaemic; if the cow has fever (over 39.5 °C) or signs of metritis, give systemic antibiotics (e.g. oxytetracycline, ceftiofur or penicillin) for 3-5 days with an NSAID (flunixin meglumine or meloxicam) and fluids if toxaemic. Intrauterine pessaries (oxytetracycline) are commonly used in practice but are not supported by good evidence; they are not routine.
5. Monitoring and follow-up: check temperature and discharge daily until the membranes are expelled (usually 5-10 days); observe milk and meat withdrawal periods; re-examine about 3-4 weeks after calving for metritis/ endometritis and uterine involution before breeding.
6. Prevention advice: balanced transition diet with adequate selenium and vitamin E, prevention of milk fever, correct body condition at calving, clean calving pens and good calving assistance, and keeping records.', null, '[{"point": "Definition/ assessment: placenta not expelled within 12-24 h of calving; history (dystocia, twins, abortion, milk fever, selenium/ vitamin E deficiency), general condition, temperature, toxaemia, vaginal examination", "marks": 2}, {"point": "Approach: avoid forceful manual removal (damages caruncles, infection, reduced fertility); gentle traction only if the membranes are already loose; trim hanging membranes; hygiene (tail tied, perineum washed)", "marks": 2.5}, {"point": "Medical: oxytocin (20-40 IU IM, soon after calving) or PGF2α; calcium borogluconate if hypocalcaemic; systemic antibiotics (oxytetracycline, ceftiofur, penicillin) if fever/ metritis; NSAID (flunixin/ meloxicam); fluids", "marks": 3}, {"point": "Intrauterine pessaries (oxytetracycline) controversial/ not routine; monitor temperature, discharge and milk; observe milk withdrawal times", "marks": 1}, {"point": "Follow up and prevention: examine for metritis, uterine involution; balanced transition diet, selenium/ vitamin E, avoid milk fever, clean calving area, records", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drug doses are standard textbook doses: an expert should check them against Bhutan''s formulary."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Veterinary Science", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-vet2018-case2', 1, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 2: Cattle farm visit (retained placenta and babesiosis)
You made a visit to a cattle farm for regular health inspection. The farm management presented the following cases to you for your service:
- Retention of placenta (RoP) in a cow that had recently calved;
- A case of haemorrhagic septicaemia (HS);
- A case of haemoglobinuria (babesiosis).
You also collected specimens/ samples for disease screening from farm animals:
- Faecal samples;
- Blood samples (whole blood and serum).
Answer the following questions with the above background information.

2. Differentiate between haemoglobinuria and haematuria. Provide the line of treatment for haemoglobinuria/ babesiosis. What are the other causes of haemoglobinuria? (10 marks)', 'Haemoglobinuria vs haematuria:
- Haemoglobinuria is free haemoglobin in urine caused by intravascular haemolysis (red cells destroyed in the blood); haematuria is intact red blood cells in urine from bleeding somewhere in the urinary tract (kidney, bladder, urethra).
- Urine: haemoglobinuria - uniformly red to dark brown/ coffee-coloured and clear, without clots; haematuria - cloudy red, may contain clots, often at the beginning or end of urination.
- Centrifuge or allow to stand: haemoglobinuria stays red (no sediment); in haematuria red cells settle and the supernatant becomes clear. Microscopy shows red cells only in haematuria.
- Blood: in haemoglobinuria the plasma is pink and the animal is anaemic and often jaundiced; in haematuria plasma is normal. Causes of haematuria include cystitis, pyelonephritis, urolithiasis, bracken fern (enzootic haematuria) and trauma.
Line of treatment of babesiosis: (1) specific - diminazene aceturate 3.5 mg/kg by deep IM injection once, or imidocarb dipropionate 1.2 mg/kg SC (also protects for some weeks); (2) supportive - blood transfusion when anaemia is severe (PCV below about 12%), IV fluids, haematinics (iron dextran, vitamin B12), antipyretics/ NSAIDs, liver protectants and good feeding and rest; avoid stressing the animal; (3) control - acaricide treatment of the herd for ticks, isolate the case, and monitor in-contact animals.
Other causes of haemoglobinuria: post-parturient haemoglobinuria (phosphorus deficiency in high-yielding cows), leptospirosis, bacillary haemoglobinuria (Clostridium haemolyticum), other blood parasites (theileriosis, anaplasmosis may cause anaemia), chronic copper poisoning in sheep, poisoning with brassica/ kale or onions, water intoxication in calves (cold water haemoglobinuria), incompatible blood transfusion, and snake bite.', null, '[{"point": "Difference: haemoglobinuria - free haemoglobin from intravascular haemolysis, uniform red/ coffee-coloured urine, no RBCs on microscopy, clear supernatant after centrifuging stays red, plasma pink; haematuria - intact RBCs from bleeding in urinary tract, cloudy red urine, clots, RBCs sediment leaving clear supernatant, plasma normal", "marks": 3.5}, {"point": "Treatment of babesiosis: diminazene aceturate 3.5 mg/kg deep IM once, or imidocarb dipropionate 1.2 mg/kg SC (3 mg/kg for prophylaxis)", "marks": 2}, {"point": "Supportive: blood transfusion in severe anaemia (PCV < 12%), fluids, haematinics (iron, B12), NSAID/ antipyretic, liver support; tick control (acaricides) and isolate", "marks": 2}, {"point": "Other causes: post-parturient haemoglobinuria (phosphorus deficiency), leptospirosis, bacillary haemoglobinuria (Clostridium haemolyticum), theileriosis/ anaplasmosis (anaemia), copper poisoning, kale/ brassica and onion poisoning, cold water haemoglobinuria in calves, incompatible blood transfusion, snake venom", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drug doses are standard textbook doses: an expert should check them against Bhutan''s formulary."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Veterinary Science", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-vet2018-case2', 2, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 3: Cattle farm visit (faecal and blood samples)
You made a visit to a cattle farm for regular health inspection. The farm management presented the following cases to you for your service:
- Retention of placenta (RoP) in a cow that had recently calved;
- A case of haemorrhagic septicaemia (HS);
- A case of haemoglobinuria (babesiosis).
You also collected specimens/ samples for disease screening from farm animals:
- Faecal samples;
- Blood samples (whole blood and serum).
Answer the following questions with the above background information.

1. While examining faecal samples, you found one cow with fascioliasis and one calf with Ascaris. Describe how an egg of Fasciola looks. Describe how an egg of Ascaris looks. Provide a line of treatment for both Fasciola in the cow and Ascaris in the calf. (10 marks)', 'Fasciola egg (F. hepatica/ F. gigantica): large (about 130-150 µm x 60-90 µm; F. gigantica even larger), oval, yellowish-brown (stained by bile), with a thin shell and an operculum (lid) at one end; the inside is filled with granular yolk cells around a single ovum. Because they are heavy, the eggs are found by the sedimentation technique, not by flotation. (They must be told apart from paramphistome eggs, which are similar in size but clear/ greyish.)
Ascaris egg - in calves Toxocara (Neoascaris) vitulorum: about 75-95 µm, subglobular to round, with a thick, brownish shell whose outer layer is finely pitted (coarsely mammillated in Ascaris suum of pigs), containing a single unsegmented cell when passed; found by flotation.
Treatment: Cow with fasciolosis - triclabendazole 12 mg/kg orally (drug of choice; kills early immature, immature and adult flukes), or alternatives such as oxyclozanide 10-15 mg/kg, closantel, nitroxynil, or albendazole 10 mg/kg (adult flukes only); repeat after 6-8 weeks in endemic areas, give supportive feeding and observe milk and meat withdrawal periods; control snails (drain or fence marshy areas, molluscicides where allowed) and strategic dosing of the herd. Calf with ascariasis (toxocariasis) - piperazine salts about 200 mg/kg orally, or fenbendazole 7.5-10 mg/kg, albendazole 7.5 mg/kg, levamisole 7.5 mg/kg or ivermectin 0.2 mg/kg; deworm calves at about 10-16 days of age (infection passes in colostrum/ milk), keep calf pens clean and dry, and treat the herd strategically.', null, '[{"point": "Fasciola egg: large (about 130-150 x 60-90 µm), oval, yellowish-brown (bile-stained), thin-shelled, operculated at one pole, granular yolk cells filling the egg; found by sedimentation", "marks": 3}, {"point": "Ascaris (Toxocara vitulorum in calves) egg: about 75-95 µm, subglobular/ round, thick shell with a pitted (coarsely mammillated) outer layer, brown/ yellow, unembryonated single cell when passed; flotation", "marks": 3}, {"point": "Treatment of fasciolosis in cow: triclabendazole 12 mg/kg orally (acts on immature and adult flukes); alternatives oxyclozanide 10-15 mg/kg, closantel, albendazole 10 mg/kg (adults only), nitroxynil; repeat; snail control, drain/ fence wet areas", "marks": 2}, {"point": "Treatment of ascariasis in calf: piperazine (200 mg/kg), fenbendazole 7.5-10 mg/kg, albendazole 7.5 mg/kg, levamisole 7.5 mg/kg or ivermectin 0.2 mg/kg; deworm calves at 10-16 days; hygiene; observe withdrawal periods", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drug doses are standard textbook doses: an expert should check them against Bhutan''s formulary."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Veterinary Science", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-vet2018-case3', 1, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'C3Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C3Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C3Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C3Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C3Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 3: Cattle farm visit (faecal and blood samples)
You made a visit to a cattle farm for regular health inspection. The farm management presented the following cases to you for your service:
- Retention of placenta (RoP) in a cow that had recently calved;
- A case of haemorrhagic septicaemia (HS);
- A case of haemoglobinuria (babesiosis).
You also collected specimens/ samples for disease screening from farm animals:
- Faecal samples;
- Blood samples (whole blood and serum).
Answer the following questions with the above background information.

2. You have used whole blood to see different blood parameters. What are the important blood parameters you would see? One serum sample was tested positive for brucellosis by the Rose Bengal Test (RBT). Briefly describe how the RBT is performed. (10 marks)', 'Blood parameters (whole blood in EDTA): haemoglobin concentration, packed cell volume (PCV/ haematocrit), total red cell count and red cell indices (MCV, MCH, MCHC) to assess anaemia; total leucocyte count and the differential leucocyte count (neutrophils, lymphocytes, monocytes, eosinophils, basophils) to detect infection, inflammation, stress or parasitism; platelet count; ESR, total plasma protein and fibrinogen; and a stained thin blood smear (Giemsa/ Leishman) to see cell morphology and blood parasites - Babesia, Theileria, Anaplasma and trypanosomes. Serum can be used for biochemistry (calcium, magnesium, phosphorus, glucose, liver and kidney tests) and serology.
Rose Bengal Test (RBT): a rapid slide (plate) agglutination screening test for brucellosis that uses Brucella abortus antigen stained with rose bengal and buffered to an acidic pH (about 3.65), which mainly detects IgG1 antibodies.
Procedure: (1) bring the test sera, the RBT antigen and the positive and negative control sera to room temperature (about 22 °C) and shake the antigen gently; (2) place about 25-30 µL of serum on a clean white tile or glass plate; (3) add an equal volume of antigen next to it; (4) mix serum and antigen thoroughly with a clean stick or applicator to form a zone of about 2 cm diameter; (5) rock the plate gently by hand or on a shaker for 4 minutes; (6) read at once in good light.
Interpretation: any visible agglutination (pink granular clumps) is positive; a smooth pink suspension with no clumping is negative; the controls must give the expected results. Because RBT can give false positives (e.g. vaccinated animals, cross-reactions), positive samples are confirmed by CFT or ELISA; a confirmed reactor is reported, isolated and managed according to the national brucellosis control programme, with precautions for people handling the animal, its milk and birth products.', null, '[{"point": "Haematology (EDTA whole blood): Hb, PCV/ haematocrit, RBC count, RBC indices (MCV, MCH, MCHC), total leucocyte count, differential leucocyte count (neutrophils, lymphocytes, eosinophils, monocytes, basophils), platelets", "marks": 3}, {"point": "Also: blood smear for blood parasites (Babesia, Theileria, Anaplasma, trypanosomes) and cell morphology; ESR/ plasma protein, fibrinogen; with serum - biochemistry if needed", "marks": 2}, {"point": "RBT principle: rapid slide agglutination test; buffered acidified (pH 3.6-3.7) Brucella abortus antigen stained with rose bengal detects mainly IgG1 antibodies; screening test", "marks": 1.5}, {"point": "Procedure: bring serum and antigen to room temperature; place about 25-30 µL serum on a white tile/ glass plate, add equal volume of antigen, mix with a stick to a circle about 2 cm, rock gently for 4 minutes; read with positive and negative controls", "marks": 2.5}, {"point": "Reading: any visible agglutination (pink clumps) = positive; no agglutination = negative; confirm positives by CFT or ELISA; report and follow-up (isolate/ cull, zoonosis precautions)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Veterinary Science", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-vet2018-case3', 2, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'C3Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C3Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C3Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C3Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C3Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The drug of choice for treating bovine anaplasmosis (Anaplasma marginale) is', null, 'Tetracyclines (oxytetracycline, long-acting 20 mg/kg IM) treat anaplasmosis, a rickettsial disease; the others are anthelmintics/ antiparasitics.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Oxytetracycline', true, 1), ('B', 'Levamisole', false, 2), ('C', 'Ivermectin', false, 3), ('D', 'Praziquantel', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Bovine tuberculosis is a chronic zoonotic disease of cattle.

a) Name the causative agent and how humans can become infected. (2 marks)', 'a) Bovine tuberculosis is caused by Mycobacterium bovis, an acid-fast bacillus of the M. tuberculosis complex. Humans become infected mainly by drinking raw (unpasteurised) milk or milk products, and also by inhaling aerosols from infected cattle (farmers, herders, abattoir workers) or handling infected carcasses.', null, '[{"point": "Mycobacterium bovis (M. tuberculosis complex); humans infected by drinking raw (unpasteurised) milk, by inhaling aerosols from infected cattle, or handling carcasses", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["c) An expert should add Bhutan''s current bovine TB control practice if needed."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-vet2018-s5', 1, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'S5a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S5a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S5a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S5a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Bovine tuberculosis is a chronic zoonotic disease of cattle.

b) Describe the main clinical signs and the typical lesions at post-mortem. (2 marks)', 'b) Signs are slow and chronic: progressive emaciation, intermittent fever, a chronic moist cough and laboured breathing, enlarged superficial lymph nodes, falling milk yield, sometimes tuberculous mastitis. At post-mortem there are tubercles - yellowish, caseous (cheese-like), often calcified granulomas - in the lungs and the bronchial, mediastinal and retropharyngeal lymph nodes, and sometimes in the liver, udder and serous membranes (pearl disease).', null, '[{"point": "Chronic: progressive weight loss, intermittent fever, chronic moist cough, dyspnoea, enlarged lymph nodes, low milk yield; PM: tubercles - yellowish caseous, calcified granulomas in lungs and lymph nodes (bronchial, mediastinal, retropharyngeal)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["c) An expert should add Bhutan''s current bovine TB control practice if needed."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-vet2018-s5', 2, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'S5b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S5b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S5b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S5b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Bovine tuberculosis is a chronic zoonotic disease of cattle.

c) How is it diagnosed in live cattle, and how is it controlled? (2 marks)', 'c) Diagnosis in live cattle: the tuberculin skin test - the single intradermal comparative cervical test with bovine and avian PPD read after 72 hours (or the caudal fold test) - and the interferon-gamma blood assay; confirmation by Ziehl-Neelsen staining, culture or PCR of lesions. Control: regular testing and removal (slaughter or segregation) of reactors, quarantine and testing of new animals, movement control, boiling or pasteurising milk, meat inspection at slaughter, cleaning and disinfection, and public awareness; treating cattle is not recommended.', null, '[{"point": "Diagnosis: tuberculin skin test (single intradermal comparative cervical test, bovine and avian PPD, read at 72 h), interferon-gamma assay, ZN stain/ culture/ PCR; control: test and slaughter/ segregation, movement control, pasteurisation/ boiling of milk, meat inspection, hygiene; treatment not recommended", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["c) An expert should add Bhutan''s current bovine TB control practice if needed."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-vet2018-s5', 3, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'S5c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S5c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S5c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S5c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A lactating cow grazing lush, heavily fertilised spring pasture in cold, wet weather suddenly shows nervousness, muscle twitching, staggering and then falls with paddling convulsions.

a) What is the condition, and what are its predisposing factors? (2 marks)', 'a) Hypomagnesaemic tetany (grass tetany, lactation tetany), caused by a low concentration of magnesium in the blood and cerebrospinal fluid. Cattle have no usable store of magnesium, so they depend on daily intake. Predisposing factors: lush, rapidly growing spring or autumn grass that is low in magnesium and high in potassium and nitrogen (heavy potash or nitrogen fertiliser), which reduce magnesium absorption; cold, wet, windy weather and stress; early lactation and high milk yield; older cows; and low dietary sodium or fasting during transport.', null, '[{"point": "Hypomagnesaemic tetany (grass tetany/ lactation tetany): low blood magnesium; cattle cannot store Mg; lush grass low in Mg and high in potassium and nitrogen (fertiliser), cold wet weather, stress, early lactation, older cows", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-vet2018-s6', 1, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'S6a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S6a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S6a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S6a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A lactating cow grazing lush, heavily fertilised spring pasture in cold, wet weather suddenly shows nervousness, muscle twitching, staggering and then falls with paddling convulsions.

b) How would you confirm the diagnosis? (2 marks)', 'b) Diagnosis: history (season, pasture, lactation) and nervous signs; serum or plasma magnesium below about 0.6-0.7 mmol/L (tetany usually below 0.5 mmol/L), often with low calcium; in dead animals, low magnesium in the vitreous humour or cerebrospinal fluid within 24-48 hours of death; a rapid response to magnesium treatment supports the diagnosis.', null, '[{"point": "History and signs; low serum/ plasma Mg (below about 0.6-0.7 mmol/L, tetany usually below 0.5); often low calcium too; post-mortem: low Mg in vitreous humour/ CSF; response to treatment", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-vet2018-s6', 2, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'S6b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S6b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S6b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S6b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A lactating cow grazing lush, heavily fertilised spring pasture in cold, wet weather suddenly shows nervousness, muscle twitching, staggering and then falls with paddling convulsions.

c) Outline the treatment and prevention. (2 marks)', 'c) Treatment (emergency): slow intravenous injection of calcium borogluconate with magnesium (for example 400 mL of 25% calcium borogluconate with 5% magnesium hypophosphite), followed by about 200-400 mL of 25% magnesium sulphate under the skin; keep the cow quiet and calm, and give oral magnesium for some days to prevent relapse. Prevention: supplement magnesium in the risk period - magnesium oxide in concentrates or licks, magnesium in drinking water, intra-ruminal boluses or dusting pasture with calcined magnesite; feed hay or straw before turning cows on to lush pasture; avoid heavy potash fertiliser on grazing; give shelter in bad weather.', null, '[{"point": "Treatment: slow IV calcium borogluconate with magnesium (e.g. 400 mL of 25% calcium borogluconate + 5% Mg hypophosphite), plus 200-400 mL of 25% magnesium sulphate SC; handle quietly; prevention: Mg supplements (MgO in feed/ licks, water, boluses, pasture dusting), feed hay before lush grass, limit potash fertiliser, shelter", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-vet2018-s6', 3, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'S6c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S6c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S6c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S6c';
commit;

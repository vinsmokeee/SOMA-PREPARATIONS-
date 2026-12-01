-- ME Paper III (Technical, Veterinary Science): BCSE 2020, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'veterinary-science', 'Veterinary Science' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'veterinary-science') is null then raise exception 'unknown specialisation veterinary-science'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which one of the following is the common viral disease that affects goat?', null, 'Peste des petits ruminants (a morbillivirus) is a major viral disease of goats and sheep; Newcastle disease affects birds, distemper dogs, IBR cattle.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Veterinary Science", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Distemper', false, 1), ('B', 'Infectious bovine rhinotracheitis', false, 2), ('C', 'Peste des petits ruminants', true, 3), ('D', 'Newcastle disease', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Humane and internationally accepted process of making animal unconscious to reduce pain during slaughter is by using', null, 'Stunning (captive-bolt ''stun gun'', or electrical stunning) makes the animal unconscious before bleeding - the humane, internationally accepted (WOAH) method.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Veterinary Science", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Hanging', false, 1), ('B', 'Axing', false, 2), ('C', 'Bullets from gunshot', false, 3), ('D', 'Stun gun', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'An adult cow behaves like a bull, shows enhanced sexual behaviour, mounts on other cows and comes back into heat time and again. What is the condition called?', null, 'Bull-like behaviour, nymphomania and frequent or persistent heat in a cow are typical of cystic ovarian (follicular) cysts.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Veterinary Science", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Silent heat', false, 1), ('B', 'Anoestrus', false, 2), ('C', 'Follicular cyst', true, 3), ('D', 'Pica', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What does AMR stand for in terms of an antimicrobial not able to treat an infection that was treatable earlier with the same antimicrobial?', null, 'AMR = antimicrobial resistance: a microbe no longer responds to a drug that used to treat it.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Veterinary Science", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Antimicrobial residue', false, 1), ('B', 'Antimicrobial resistance', true, 2), ('C', 'Amplified residue', false, 3), ('D', 'Anamnestic records', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The process of spreading malignant tumour cells across different organs and systems in the body is called', null, 'Metastasis is the spread of malignant tumour cells from the primary site to other organs.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Veterinary Science", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Benignation', false, 1), ('B', 'Metastasis', true, 2), ('C', 'Haemoptysis', false, 3), ('D', 'Transmigration', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'For diagnosis of rabies in a cow, brain sample should be preserved in', null, 'For rabies diagnosis (FAT) brain tissue is sent chilled or in 50% glycerol saline, which keeps the virus/ antigen; formalin fixes it (histopathology only).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Veterinary Science", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'absolute alcohol', false, 1), ('B', '2% Citric Acid', false, 2), ('C', '10% Formalin', false, 3), ('D', '50% glycerol phosphate buffered saline', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The apex body for animal health related matters in Bhutan is', null, 'The National Centre for Animal Health, Serbithang is Bhutan''s apex (national referral) body for animal health.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Veterinary Science", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'National Centre for Animal Health, Serbithang', true, 1), ('B', 'National Animal Hospital, Chubachu', false, 2), ('C', 'Regional Livestock Development Centre, Tsimasham', false, 3), ('D', 'National Dairy Development Centre, Yusepang', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A bacterial infection in horse characterized by swelling of submandibular lymph node, mucopurulent discharge from nose and difficulty in swallowing of feed is called', null, 'Strangles (Streptococcus equi subsp. equi): submandibular lymph node abscesses, mucopurulent nasal discharge and difficulty in swallowing.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Veterinary Science", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'locked jaw', false, 1), ('B', 'glanders', false, 2), ('C', 'pink eye', false, 3), ('D', 'strangles', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Rabies endemic areas in Bhutan are', null, 'Rabies is endemic in the southern dzongkhags along the border with India; outbreaks elsewhere arise from introductions.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Veterinary Science", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'northern border with China.', false, 1), ('B', 'southern border with India.', true, 2), ('C', 'north-western border with India.', false, 3), ('D', 'central part of Bhutan.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The major fungal toxin found in poorly manufactured and stored animal feed is', null, 'Aflatoxins from Aspergillus flavus/ parasiticus are the main mycotoxins in badly made or stored feed.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Veterinary Science", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Neurotoxin', false, 1), ('B', 'Hepatotoxin', false, 2), ('C', 'Aflatoxin', true, 3), ('D', 'Haemotoxin', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following leucocytes is seen in increased numbers in allergic or parasitic infections?', null, 'Eosinophilia is typical of allergic reactions and parasitic (especially helminth) infections.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Veterinary Science", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Eosinophil', true, 1), ('B', 'Neutrophil', false, 2), ('C', 'Monocyte', false, 3), ('D', 'Lymphocyte', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following diseases is transmitted by ticks?', null, 'Crimean-Congo haemorrhagic fever virus is transmitted mainly by Hyalomma ticks.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Veterinary Science", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Crimean-Congo Haemorrhagic Fever', true, 1), ('B', 'Pasteurella', false, 2), ('C', 'Salmonella', false, 3), ('D', 'Trichinella', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following parasitic diseases spread to humans is associated with free-roaming dogs and contaminated vegetables?', null, 'Echinococcus granulosus eggs from dog faeces contaminate vegetables and hands; humans develop hydatid cysts.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Veterinary Science", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Raillietina', false, 1), ('B', 'Taenia multiceps', false, 2), ('C', 'Echinococcus', true, 3), ('D', 'Taenia taeniaeformis', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Traumatic reticulopericarditis (TRP) in cattle involves which of the following organs?', null, 'In TRP a swallowed sharp metal object pierces the reticulum, then the diaphragm and the pericardium/ heart.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Veterinary Science", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Reticulum-diaphragm-heart', true, 1), ('B', 'Rumen-reticulum-omasum-abomasum', false, 2), ('C', 'Rumen-reticulum-omasum-diaphragm', false, 3), ('D', 'Diaphragm and heart', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A recent spread of a cattle disease in India and also reported for the first time in Bhutan, that affects integumentary system is', null, 'Lumpy skin disease spread through India from 2019 and was first reported in Bhutan in 2020; it causes skin nodules.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Veterinary Science", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Ringworm', false, 1), ('B', 'Lumpy skin disease', true, 2), ('C', 'Mange', false, 3), ('D', 'Warble', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Write the full form of the abbreviation in each question:

a) If RNA is ribonucleic acid and DNA is deoxyribonucleic acid, what is TNA? (1.2 marks)', 'a) TNA = total nucleic acid - DNA and RNA extracted together from a sample (used when testing for both DNA and RNA pathogens).', null, '[{"point": "Total nucleic acid (DNA + RNA extracted together)", "marks": 1.2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.2,
    129, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Veterinary Science", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-vet2020-s1', 1, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'S1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 0.7, 1 from me_q where key = 'S1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Write the full form of the abbreviation in each question:

b) If PCR is polymerase chain reaction, what is RT-PCR? (1.2 marks)', 'b) RT-PCR = reverse transcription polymerase chain reaction - viral RNA is first copied into complementary DNA by reverse transcriptase and then amplified by PCR (used for RNA viruses such as rabies, Newcastle disease, avian influenza, FMD); in real time it is written rRT-PCR or RT-qPCR.', null, '[{"point": "Reverse transcription polymerase chain reaction (RNA copied to cDNA, then amplified)", "marks": 1.2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.2,
    129, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Veterinary Science", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-vet2020-s1', 2, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'S1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 0.7, 1 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Write the full form of the abbreviation in each question:

c) If AMR is antimicrobial resistance, what is AST? (1.2 marks)', 'c) AST = antimicrobial susceptibility testing - tests (disc diffusion, MIC) showing which antimicrobials inhibit a bacterial isolate.', null, '[{"point": "Antimicrobial susceptibility testing (antibiotic sensitivity test)", "marks": 1.2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.2,
    129, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Veterinary Science", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-vet2020-s1', 3, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'S1c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S1c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 0.7, 1 from me_q where key = 'S1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Write the full form of the abbreviation in each question:

d) If RDT is rapid diagnostic test, what is LFA? (1.2 marks)', 'd) LFA = lateral flow assay - an immunochromatographic strip test, the usual format of rapid diagnostic tests.', null, '[{"point": "Lateral flow assay (immunochromatographic strip test)", "marks": 1.2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.2,
    129, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Veterinary Science", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-vet2020-s1', 4, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'S1d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S1d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 0.7, 1 from me_q where key = 'S1d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Write the full form of the abbreviation in each question:

e) If SBA is sheep blood agar, what is SDA? (1.2 marks)', 'e) SDA = Sabouraud dextrose agar - an acidic, high-glucose medium selective for fungi (dermatophytes, yeasts and moulds).', null, '[{"point": "Sabouraud dextrose agar (selective medium for fungi)", "marks": 1.2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.2,
    129, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Veterinary Science", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-vet2020-s1', 5, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'S1e', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S1e' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 0.7, 1 from me_q where key = 'S1e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Macrolides class of antibiotics are commonly used in upper respiratory infection.

a) Name two commonly used macrolides class of antibiotics. (1.5 marks)', 'a) Erythromycin and tylosin (others: tilmicosin, azithromycin, clarithromycin, spiramycin, tulathromycin, tylvalosin).', null, '[{"point": "Any two: erythromycin, tylosin, tilmicosin, azithromycin, clarithromycin, spiramycin, tulathromycin, tylvalosin", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Veterinary Science", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-vet2020-s4', 1, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'S4a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S4a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S4a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Macrolides class of antibiotics are commonly used in upper respiratory infection.

b) Describe the mode of action of macrolides. (3 marks)', 'b) Macrolides bind reversibly to the 23S rRNA of the 50S ribosomal subunit, near the peptidyl transferase centre in the polypeptide exit tunnel. This blocks translocation and elongation of the growing peptide chain, so bacterial protein synthesis stops. Because mammalian ribosomes (80S) differ, toxicity is selective. They are mainly bacteriostatic (bactericidal at high concentrations against very sensitive organisms), with a spectrum covering Gram-positive bacteria, Mycoplasma and some Gram-negatives (Pasteurella, Mannheimia, Campylobacter); they concentrate in lung tissue and phagocytes, which suits respiratory infections. Resistance arises by methylation of the ribosomal target (erm genes), efflux pumps or drug inactivation.', null, '[{"point": "Bind reversibly to the 50S ribosomal subunit (23S rRNA) at the polypeptide exit tunnel", "marks": 1}, {"point": "Block translocation/ elongation of the peptide chain - inhibit bacterial protein synthesis", "marks": 1}, {"point": "Mainly bacteriostatic (cidal at high concentration); active against Gram-positives, Mycoplasma, some Gram-negatives (Pasteurella, Mannheimia); concentrate in tissues and phagocytes", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Veterinary Science", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-vet2020-s4', 2, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'S4b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S4b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S4b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Macrolides class of antibiotics are commonly used in upper respiratory infection.

c) Name two bacterial infections for which macrolides are indicated. (1.5 marks)', 'c) Mycoplasma infections (chronic respiratory disease in poultry - tylosin; contagious caprine pleuropneumonia) and bovine respiratory disease caused by Mannheimia haemolytica/ Pasteurella multocida (tilmicosin, tulathromycin). Others: swine enzootic pneumonia, Lawsonia ileitis in pigs, Campylobacter enteritis, Rhodococcus equi pneumonia in foals.', null, '[{"point": "Any two: Mycoplasma infections (CRD in poultry, contagious caprine/ bovine pleuropneumonia), bovine respiratory disease (Mannheimia/ Pasteurella), swine enzootic pneumonia, Lawsonia ileitis, Campylobacter, Rhodococcus equi in foals, staphylococcal/ streptococcal infections in penicillin-allergic patients", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Veterinary Science", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-vet2020-s4', 3, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'S4c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S4c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S4c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 1: Newcastle disease outbreak (clinical and epidemiological investigation)
In an established commercial poultry farm, about 20% of the layer birds died due to infectious disease outbreak. The outbreak was reported to the veterinary authority and investigation found the involvement of Newcastle disease. Answer the following questions in the investigation process.

1. Describe the details of clinical investigation. The clinical investigation should include description on clinical signs and symptoms of sick birds, post-mortem findings from dead birds and any other clinical information. (10 marks)', 'Clinical examination of sick birds (by pen/ house, with numbers sick and dead each day): respiratory signs - gasping, coughing, sneezing, rales, nasal and ocular discharge, swelling (oedema) of the head, wattles and around the eyes; nervous signs - tremors, torticollis (twisted neck), circling, incoordination and paralysis of legs or wings, often in birds that survive the acute phase; general signs - depression, ruffled feathers, loss of appetite, increased thirst, greenish or whitish watery diarrhoea; production - a sudden sharp drop in egg production, with thin- or soft-shelled, misshapen and discoloured eggs with watery albumen; sudden high mortality (here about 20%).
Post-mortem findings in freshly dead or euthanised birds: pinpoint haemorrhages at the tips of the proventricular glands; haemorrhages and necrotic, button-like ulcers in the intestine over lymphoid tissue (Peyer''s patches, caecal tonsils); congestion and haemorrhage of the trachea and lungs; haemorrhagic, flaccid or ruptured ovarian follicles and egg yolk peritonitis; oedema of the neck tissues.
Other clinical information: age and breed of birds, date of onset and course, feed and water consumption, egg production records, treatments already given, and a list of differential diagnoses (highly pathogenic avian influenza, fowl cholera, infectious bronchitis, infectious laryngotracheitis) to be ruled out in the laboratory.', null, '[{"point": "Clinical signs - respiratory: gasping, coughing, sneezing, rales, nasal discharge; oedema of the head, wattles and around the eyes", "marks": 2}, {"point": "Nervous signs: tremors, torticollis (twisted neck), circling, paralysis of legs/ wings; depression, ruffled feathers, off feed, thirst", "marks": 2}, {"point": "Digestive and production: greenish/ white watery diarrhoea; sharp drop in egg production, thin/ soft-shelled, misshapen eggs with watery albumen; sudden high mortality", "marks": 2}, {"point": "Post-mortem: pinpoint haemorrhages at the tips of the proventricular glands; haemorrhagic/ necrotic ulcers in intestine (Peyer''s patches, caecal tonsils); tracheal congestion/ haemorrhage; haemorrhagic, ruptured ovarian follicles, egg yolk peritonitis", "marks": 3}, {"point": "Other: number of birds examined, age, course of disease, feed/ water intake, records; differential diagnoses - avian influenza, fowl cholera, IB, ILT", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Veterinary Science", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-vet2020-case1', 1, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 1: Newcastle disease outbreak (clinical and epidemiological investigation)
In an established commercial poultry farm, about 20% of the layer birds died due to infectious disease outbreak. The outbreak was reported to the veterinary authority and investigation found the involvement of Newcastle disease. Answer the following questions in the investigation process.

2. Describe the details of epidemiological investigation. The epidemiological investigation should include description on: (i) farm location, residential population around the affected farm, records of other farms around the affected farm, number of birds in affected farm, numbers died, numbers at risk and source of stock; (ii) history of similar outbreak in the past, history of vaccination and any other epidemiological information. (10 marks)', '(i) Record the farm''s location (GPS coordinates, village, gewog and dzongkhag) and map it; the human population around the farm; other commercial farms and backyard flocks within the surveillance zones (for example 1 km and 10 km), with their bird numbers and contacts. Record the total number of birds in the affected farm by shed, age and production stage, the number sick and dead each day and the numbers still at risk; calculate the attack rate, mortality rate and case fatality rate and draw an epidemic curve. Record the source of the stock: hatchery or supplier, date of arrival and any recent introductions, and all movements onto and off the farm (birds, eggs, trays, feed, manure, vehicles, traders and visitors) in the previous three weeks.
(ii) Record any history of similar outbreaks on the farm or in the area; the vaccination history - vaccines (strain, e.g. LaSota, R2B, inactivated), dates, route, batch numbers, storage and cold chain, who vaccinated, and serological (HI) titres if available. Other information: biosecurity practices (fencing, footbaths, visitors, all-in all-out), contact with wild birds or village poultry, sale of birds and eggs, how dead birds were disposed of, weather and stress. From these data form a hypothesis on the source of infection and the routes of spread, and trace contacts backward and forward.', null, '[{"point": "(i) Location (GPS, village/ gewog), human population and other poultry farms/ backyard flocks within the risk zone (e.g. 1 km and 10 km)", "marks": 2}, {"point": "(i) Flock data: total birds, sheds/ ages, number sick and dead per day, numbers at risk; attack rate, mortality and case fatality rates; epidemic curve", "marks": 3}, {"point": "(i) Source of stock: hatchery/ supplier, date of arrival, recent introductions, movements of birds, eggs, feed, vehicles, people", "marks": 1.5}, {"point": "(ii) Past outbreaks on the farm/ area; vaccination history - vaccine, strain, dates, route, cold chain, batch, flock immunity (serology)", "marks": 2}, {"point": "(ii) Other: biosecurity status, wild birds/ backyard poultry contact, markets, traders, disposal of dead birds, weather; likely source and spread; tracing forward and backward", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Veterinary Science", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-vet2020-case1', 2, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 2: Newcastle disease outbreak (laboratory investigation and control)
In an established commercial poultry farm, about 20% of the layer birds died due to infectious disease outbreak. The outbreak was reported to the veterinary authority and investigation found the involvement of Newcastle disease. Answer the following questions in the investigation process.

1. Describe the details of laboratory investigation. The laboratory investigation should include descriptions on: (i) sample collection - various samples; (ii) sample packing; (iii) sample transport; (iv) sample testing at laboratory - various tests; (v) test diagnosis and interpretation. (10 marks)', '(i) Sample collection (with PPE and aseptic technique): oropharyngeal/ tracheal and cloacal swabs from several live sick birds, placed in virus transport medium with antibiotics; fresh carcasses or organs from freshly dead birds - brain, trachea, lungs, spleen, proventriculus, intestine and caecal tonsils (pooled by bird, kept separate by organ type); blood for serum from sick and in-contact birds (paired samples 2-3 weeks apart); formalin-fixed tissues for histopathology.
(ii) Packing: triple packaging - leak-proof, labelled primary tubes or bags; absorbent material and a sealed, leak-proof secondary container; a rigid outer box with cold packs, biohazard label and the address; the submission form with history, clinical and post-mortem findings in a separate plastic sleeve.
(iii) Transport: keep samples chilled at about 4 °C with ice packs and deliver them to the laboratory (the national reference laboratory, NCAH) as fast as possible, within 24-48 hours; freeze at -70 °C if longer delay is unavoidable; follow biosafety and courier regulations and inform the laboratory in advance.
(iv) Laboratory tests: real-time RT-PCR for the matrix (M) gene to detect avian paramyxovirus-1, then fusion (F) gene RT-PCR/ sequencing of the cleavage site to tell virulent from lentogenic (vaccine) strains; virus isolation in 9-11-day-old embryonated SPF eggs, with haemagglutination (HA) of the allantoic fluid and haemagglutination inhibition (HI) with specific antiserum to identify the virus; pathotyping (intracerebral pathogenicity index); serology by HI or ELISA; tests to rule out avian influenza.
(v) Interpretation: detection of APMV-1 with a virulent F-protein cleavage site (multiple basic amino acids) or ICPI of 0.7 or more confirms Newcastle disease (notifiable to WOAH); high HI titres in unvaccinated birds or a rising titre in paired sera support recent infection, but titres in vaccinated flocks must be read against the vaccination history; negative AI results exclude the main differential. Results are reported to the authorities and the farmer.', null, '[{"point": "(i) Samples: tracheal/ oropharyngeal and cloacal swabs from live sick birds (in virus transport medium); fresh carcasses or organs - brain, trachea, lungs, spleen, proventriculus, intestine, caecal tonsils; serum (paired) from birds; aseptic, PPE", "marks": 2}, {"point": "(ii) Packing: leak-proof primary tube/ bag, absorbent, sealed secondary container, rigid outer box (triple packaging), labelled; submission form with history", "marks": 2}, {"point": "(iii) Transport: chilled at 4 °C with ice packs (frozen -70 °C if delayed), reach the laboratory (e.g. NCAH) within 24-48 h, biosafety and courier rules", "marks": 2}, {"point": "(iv) Tests: rRT-PCR (M gene, then F gene for virulence); virus isolation in 9-11 day embryonated SPF eggs with HA and HI identification; pathotyping (ICPI, F-protein cleavage site sequencing); serology HI/ ELISA", "marks": 2}, {"point": "(v) Interpretation: virus/ RNA detected + virulent cleavage site or ICPI ≥ 0.7 confirms ND; HI titres in unvaccinated or rising titres in paired sera; rule out AI etc.; report results", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Veterinary Science", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-vet2020-case2', 1, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 2: Newcastle disease outbreak (laboratory investigation and control)
In an established commercial poultry farm, about 20% of the layer birds died due to infectious disease outbreak. The outbreak was reported to the veterinary authority and investigation found the involvement of Newcastle disease. Answer the following questions in the investigation process.

2. Describe in detail the different control measures to control such an outbreak, including vaccination and farm biosecurity. (10 marks)', 'Immediate measures: report the outbreak (Newcastle disease is notifiable); quarantine the farm and impose a movement ban on birds, eggs, trays, manure, feed and equipment; set up an infected zone and a surveillance zone around the farm, with active surveillance of commercial and backyard flocks.
Elimination: depopulate the infected flock humanely (stamping out, with compensation according to government policy); dispose of carcasses, eggs, litter and feed by deep burial with lime or burning on site; clean and disinfect sheds, equipment and vehicles (remove organic matter, then disinfectants such as phenolics, iodophors, sodium hypochlorite or formalin fumigation); keep the farm empty for at least 21 days and use sentinel birds before restocking.
Vaccination: emergency ring vaccination of flocks in the surrounding area, and a routine programme for all flocks - for example live lentogenic vaccine (F, B1 or LaSota) by eye/ nasal drop at 5-7 days, LaSota booster in drinking water at about 3-4 weeks, then a mesogenic (R2B) or inactivated oil-emulsion vaccine at about 8-10 weeks and before the start of lay, with periodic boosters (and HI monitoring of flock titres) during lay. Keep the cold chain, use chlorine-free water and vaccinate all birds in a shed at the same time.
Farm biosecurity: perimeter fence and a single controlled gate; footbaths and vehicle dips; dedicated boots and clothing; restricted, recorded visitors; all-in all-out by shed; bird-proof netting to keep out wild birds; no contact with backyard poultry or live bird markets; clean feed and water; rodent control; daily removal and safe disposal of dead birds; manure management; buying chicks only from approved hatcheries; and good records.', null, '[{"point": "Immediate: report (notifiable), quarantine farm, movement ban on birds, eggs, manure, equipment; infected and surveillance zones", "marks": 2}, {"point": "Stamping out/ culling of affected flock (with compensation where policy), safe disposal (deep burial/ burning), cleaning and disinfection, rest before restocking (sentinel birds)", "marks": 2}, {"point": "Vaccination: ring/ emergency vaccination of surrounding flocks; routine schedule - live lentogenic (B1/ LaSota) by eye drop/ water in chicks, boosters, inactivated oil vaccine or mesogenic (R2B) before lay; cold chain", "marks": 3}, {"point": "Biosecurity: fence and gate, footbaths, dedicated clothing, restricted visitors and vehicles, all-in all-out, bird-proofing against wild birds, clean water/ feed, rodent control, proper disposal of dead birds and manure, records", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["The Newcastle disease vaccination schedule given is a common one: an expert should check the schedule and vaccines used in Bhutan."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Veterinary Science", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-vet2020-case2', 2, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 3: Ovariohysterectomy in a female dog (appointment, preparation and anaesthesia)
A female dog is brought to you for surgery - ovariohysterectomy. With a team at Veterinary Hospital, you have completed the surgery. Describe the process starting with pre-surgery consultation to post surgery advice.

1. Describe the process of taking appointment and the advice you provide to the owner to prepare the dog for surgery. (5 marks)', 'Appointment: at the first consultation take the history (age, vaccination and deworming status, previous illness, oestrous cycle, pregnancy or recent whelping, medications) and examine the dog (weight, temperature, heart, lungs, mucous membranes) to confirm she is fit for anaesthesia; blood tests (haematology, biochemistry) for older or unwell dogs. Explain the operation, its benefits, risks and cost, fix a date (ideally not during heat, pregnancy or lactation) and obtain the owner''s written informed consent.
Advice to the owner: withhold food for about 8-12 hours before surgery but give water until about 2 hours before; make sure vaccinations are up to date and deworm/ treat ticks and fleas beforehand; bathe the dog a day before because she cannot be bathed for about 10-14 days afterwards; let her empty her bladder and bowels before coming; bring her on a lead at the set time; tell the clinic about any illness or medicines; and prepare to collect her and to provide a clean, warm, quiet place at home, with an Elizabethan collar to prevent licking.', null, '[{"point": "Appointment: book date/ time, history, examination (healthy, vaccinated, age, weight, not in heat/ pregnant or lactating ideally), pre-operative blood tests if needed, explain procedure, risks and costs, informed written consent", "marks": 2.5}, {"point": "Advice: no food for 8-12 h before surgery, water until about 2 h before; deworm and treat ticks/ fleas beforehand; bathe a day before; exercise/ toilet before coming; bring on a lead; arrange to collect the dog and a quiet recovery space at home (cone/ e-collar)", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Veterinary Science", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-vet2020-case3', 1, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'C3Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C3Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C3Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C3Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C3Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 3: Ovariohysterectomy in a female dog (appointment, preparation and anaesthesia)
A female dog is brought to you for surgery - ovariohysterectomy. With a team at Veterinary Hospital, you have completed the surgery. Describe the process starting with pre-surgery consultation to post surgery advice.

2. Describe the process of pre-anaesthesia and anaesthesia, including anaesthetic drug and dose. (15 marks)', 'Pre-anaesthesia: confirm that the dog has been fasted, weigh her accurately, examine her again and grade her anaesthetic risk (ASA status); place an IV catheter (cephalic vein) and start IV fluids (Ringer''s lactate about 5-10 mL/kg/h). Premedication (about 15-20 minutes before induction): an anticholinergic, atropine 0.02-0.04 mg/kg SC or IM (or glycopyrrolate 0.01 mg/kg), to reduce salivation and bradycardia; a sedative, xylazine 0.5-1 mg/kg IM or acepromazine 0.02-0.05 mg/kg IM; an opioid for analgesia, e.g. butorphanol 0.2-0.4 mg/kg or buprenorphine 0.01-0.02 mg/kg IM; and an NSAID such as meloxicam 0.2 mg/kg SC (if the dog is well hydrated).
Induction: ketamine 5-10 mg/kg (IV slowly, or IM) combined with diazepam 0.25-0.5 mg/kg IV (or after xylazine premedication); or propofol 4-6 mg/kg IV given slowly to effect; or thiopentone sodium 2.5% at about 10-15 mg/kg IV to effect where available. Intubate with a cuffed endotracheal tube.
Maintenance: isoflurane 1.5-2.5% in oxygen through an anaesthetic machine (or halothane where used), or in the field top-up doses of ketamine (about half the induction dose) or propofol to effect. Apply eye lubricant, keep the dog warm, position her in dorsal recumbency and prepare the surgical site.
Monitoring: depth of anaesthesia (pedal and palpebral reflexes, eye position, jaw tone), heart rate and rhythm, respiratory rate and depth, mucous membrane colour and capillary refill time, pulse oximetry, temperature, with records every 5 minutes. At the end, stop the anaesthetic, give oxygen, extubate when the swallowing reflex returns, reverse xylazine with yohimbine or atipamezole if used, and monitor recovery in a warm, quiet cage.', null, '[{"point": "Pre-anaesthetic assessment: confirm fasting, weigh, clinical exam, ASA status, IV catheter, fluids (about 5-10 mL/kg/h)", "marks": 3}, {"point": "Premedication: atropine 0.02-0.04 mg/kg SC/IM (or glycopyrrolate); sedative xylazine 0.5-1 mg/kg IM or acepromazine 0.02-0.05 mg/kg; opioid analgesia (butorphanol 0.2-0.4 mg/kg, buprenorphine 0.01-0.02 mg/kg); NSAID meloxicam 0.2 mg/kg", "marks": 4}, {"point": "Induction: ketamine 5-10 mg/kg IV/IM with diazepam 0.25-0.5 mg/kg IV (or with xylazine), or propofol 4-6 mg/kg IV to effect, or thiopentone 10-15 mg/kg IV (2.5%)", "marks": 3}, {"point": "Maintenance: endotracheal intubation and isoflurane 1.5-2.5% in oxygen, or ketamine top-ups/ propofol infusion; eye lubricant, warming", "marks": 2.5}, {"point": "Monitoring: depth (reflexes, eye position, jaw tone), heart and respiratory rate, mucous membranes/ CRT, SpO₂, temperature; recovery, extubation and reversal (atipamezole/ yohimbine)", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drug doses are standard textbook doses: an expert should check them against Bhutan''s formulary."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Veterinary Science", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-vet2020-case3', 2, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'C3Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C3Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C3Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C3Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C3Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The drug of choice for treating bovine tropical theileriosis (Theileria annulata) is', null, 'Buparvaquone (2.5 mg/kg IM) is the specific theilericidal drug; praziquantel is for tapeworms, ivermectin for nematodes and ectoparasites, oxyclozanide for flukes.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Buparvaquone', true, 1), ('B', 'Oxyclozanide', false, 2), ('C', 'Ivermectin', false, 3), ('D', 'Praziquantel', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Codex Alimentarius Commission, which sets international food safety standards, is run jointly by', null, 'The Codex Alimentarius Commission is the joint FAO/WHO food standards body; WOAH sets animal health standards, which the WTO SPS Agreement recognises.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'FAO and UNICEF', false, 1), ('B', 'WOAH and WTO', false, 2), ('C', 'UNEP and WHO', false, 3), ('D', 'FAO and WHO', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A high-yielding dairy cow, three weeks after calving, has a poor appetite (refuses concentrates), a fall in milk yield and loss of body condition. Her breath has a sweet, fruity smell.

a) What is the condition, and why does it occur at this stage of lactation? (2 marks)', 'a) Ketosis (acetonaemia). In early lactation (2-6 weeks after calving) the energy needed for rising milk production is greater than the energy the cow can eat, so she is in negative energy balance. Blood glucose falls, body fat is mobilised and the liver cannot oxidise all the fatty acids, so ketone bodies (acetone, acetoacetate and beta-hydroxybutyrate) build up; fat cows and cows with poor appetite after calving are most at risk.', null, '[{"point": "Ketosis (acetonaemia); negative energy balance in early lactation - energy demand for milk exceeds intake, fat mobilised, excess ketone bodies (acetone, acetoacetate, beta-hydroxybutyrate), hypoglycaemia", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-vet2020-s5', 1, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'S5a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S5a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S5a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S5a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A high-yielding dairy cow, three weeks after calving, has a poor appetite (refuses concentrates), a fall in milk yield and loss of body condition. Her breath has a sweet, fruity smell.

b) How would you confirm the diagnosis? (2 marks)', 'b) Confirm with the history and signs (inappetence, especially for concentrates, drop in milk, weight loss, acetone smell, sometimes nervous signs) and tests for ketones: Rothera''s test or ketone dipsticks on milk or urine, and blood beta-hydroxybutyrate above about 1.2-1.4 mmol/L with a cow-side meter; blood glucose is low. Rule out primary diseases that cause secondary ketosis, such as displaced abomasum, metritis or traumatic reticulitis.', null, '[{"point": "History and signs; ketone bodies in milk or urine (Rothera''s test/ dipsticks), blood BHB > 1.2-1.4 mmol/L (cow-side meter), low blood glucose; rule out other causes (displaced abomasum, metritis)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-vet2020-s5', 2, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'S5b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S5b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S5b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S5b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A high-yielding dairy cow, three weeks after calving, has a poor appetite (refuses concentrates), a fall in milk yield and loss of body condition. Her breath has a sweet, fruity smell.

c) Outline the treatment and prevention. (2 marks)', 'c) Treatment: 50% dextrose IV (about 500 mL), followed by oral propylene glycol (about 300 mL twice daily for 3-5 days) as a glucose precursor; a glucocorticoid (e.g. dexamethasone) to raise blood glucose where not contraindicated; vitamin B12/ cobalt; treat any primary disease and offer palatable feed. Prevention: avoid over-fat cows at calving (body condition about 3-3.5), feed a good transition ration and raise concentrates gradually after calving, give good-quality forage, give propylene glycol or monensin to high-risk cows, and monitor blood BHB in early lactation.', null, '[{"point": "Treatment: 50% dextrose IV (about 500 mL), oral propylene glycol (300 mL twice daily for 3-5 days), glucocorticoid (dexamethasone) if no contraindication, vitamin B12/ cobalt; prevention: proper body condition at calving (not over-fat), good transition feeding, gradual increase of concentrates, quality forage, propylene glycol/ monensin in at-risk cows, monitor BHB", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-vet2020-s5', 3, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'S5c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S5c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S5c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S5c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A broiler farmer reports that his 4-week-old birds are dull, huddled, with ruffled feathers, poor feed intake and bloody droppings, and some have died. The litter is wet.

a) What disease do you suspect, and what is its cause and mode of spread? (2 marks)', 'a) Coccidiosis - bloody droppings point to caecal coccidiosis caused by Eimeria tenella (E. necatrix and other species affect the small intestine). Birds become infected by swallowing sporulated oocysts in litter, feed or water contaminated with droppings; wet, warm litter and overcrowding favour sporulation and heavy infection. It is common at 3-6 weeks of age.', null, '[{"point": "Caecal coccidiosis (Eimeria tenella; other Eimeria species in the intestine); spread by ingestion of sporulated oocysts from faeces-contaminated litter, feed and water - wet, warm litter favours sporulation", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-vet2020-s6', 1, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'S6a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S6a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S6a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S6a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A broiler farmer reports that his 4-week-old birds are dull, huddled, with ruffled feathers, poor feed intake and bloody droppings, and some have died. The litter is wet.

b) What lesions would you expect at post-mortem examination, and how would you confirm the diagnosis? (2 marks)', 'b) Post-mortem: caeca swollen and filled with blood or cheesy, blood-stained cores, with thickened, haemorrhagic walls (E. tenella); ballooning and petechiae of the mid small intestine with E. necatrix. Confirm by examining mucosal scrapings and droppings under the microscope (oocysts, schizonts and gametocytes; faecal flotation for oocyst counts) and by lesion scoring.', null, '[{"point": "PM: caeca distended with blood and clotted blood/ cores, thickened haemorrhagic caecal walls (E. tenella); intestinal lesions for other species; confirm by mucosal scrapings/ faecal flotation showing oocysts, schizonts and gametocytes; lesion scoring", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-vet2020-s6', 2, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'S6b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S6b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S6b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S6b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A broiler farmer reports that his 4-week-old birds are dull, huddled, with ruffled feathers, poor feed intake and bloody droppings, and some have died. The litter is wet.

c) Outline the treatment and control. (2 marks)', 'c) Treatment: give an anticoccidial in drinking water to the whole flock - amprolium, toltrazuril or a sulphonamide (sulphaquinoxaline, sulphadimidine) - with vitamins A and K to support recovery and clotting. Control: anticoccidial feed additives (ionophores such as monensin or salinomycin, in rotation or shuttle programmes) or live coccidiosis vaccines; keep litter dry (repair leaking drinkers, good ventilation, add fresh litter); avoid overcrowding; all-in all-out with removal of litter, cleaning and disinfection between batches.', null, '[{"point": "Treatment: anticoccidials in drinking water - amprolium, toltrazuril, sulphonamides (sulphaquinoxaline/ sulphadimidine), with vitamins A and K; control: anticoccidial feed additives (ionophores) or vaccination, dry litter (fix drinkers, ventilation), avoid overcrowding, clean and disinfect between batches, all-in all-out", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-vet2020-s6', 3, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'S6c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S6c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S6c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S6c';
commit;

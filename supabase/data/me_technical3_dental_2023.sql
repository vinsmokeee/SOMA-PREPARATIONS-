-- ME Paper III (Technical, Dental Surgery): BCSE 2023, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'dental-surgery', 'Dental Surgery' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'dental-surgery') is null then raise exception 'unknown specialisation dental-surgery'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The x- ray of choice for detection of a dental abscess is', null, 'An intra-oral periapical radiograph (IOPAR) shows the periapical area.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Dentistry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Occlusal x-ray', false, 1), ('B', 'IOPAR', true, 2), ('C', 'None of the above', false, 3), ('D', 'Bitewing x-ray', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'If DMFT stands for decayed, missing, filled tooth, what does ‘ADA’stand for', null, 'American Dental Association.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Dentistry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Australian Dental Association', false, 1), ('B', 'Asian Dental Association', false, 2), ('C', 'American Dental Association', true, 3), ('D', 'Austrian Dental Association', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'One of the following drug is NOT the choice of drug for the management of anaphylaxis', null, 'Acetaminophen (paracetamol) has no role in anaphylaxis; adrenaline is first line, with antihistamine and hydrocortisone.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Dentistry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Hydrocortisone', false, 1), ('B', 'Promethazine', false, 2), ('C', 'Adrenaline', false, 3), ('D', 'Acetaminophen', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Medicine prescribed to a patient allergic to penicillin for dental infection is:', null, 'Macrolides (e.g. azithromycin, clarithromycin) or clindamycin are used in penicillin allergy.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Dentistry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Amoxicillin', false, 1), ('B', 'Aminoglycosides', false, 2), ('C', 'Metronidazole', false, 3), ('D', 'Macrolides', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'An effective medicine in treating Oral Fungal infection is', null, 'Miconazole oral gel treats oral candidiasis.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Dentistry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Miconazole oral gel 2%', true, 1), ('B', 'Griseofulvin', false, 2), ('C', 'Amoxicillin', false, 3), ('D', 'Acyclovir', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following drug is SAFE to give during pregnancy:', null, 'Amoxicillin is safe in pregnancy.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Dentistry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Carbamazepine', false, 1), ('B', 'Metronidazole', false, 2), ('C', 'Ibuprofen', false, 3), ('D', 'Amoxicillin', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In patients with acute infections, the associated lymph nodes are', null, 'Nodes in acute infection are enlarged and tender.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Dentistry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Enlarged and fixed', false, 1), ('B', 'Enlarged and matted', false, 2), ('C', 'Enlarged and rubbery', false, 3), ('D', 'Enlarged and tender', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The most common cyst of dental origin in the oral cavity is', null, 'The periapical (radicular) cyst is the most common odontogenic cyst.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Dentistry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Lateral periodontal cyst', false, 1), ('B', 'Dentigerous cyst', false, 2), ('C', 'Periapical cyst', true, 3), ('D', 'Odontogenic keratocyst', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Tooth tissue loss due to acid foods is properly termed as', null, 'Chemical (acid) loss of tooth tissue is erosion.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Dentistry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Attrition', false, 1), ('B', 'Erosion', true, 2), ('C', 'Caries', false, 3), ('D', 'Abrasion', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Clinically the earliest evidence of caries is:', null, 'A chalky white spot is the earliest clinical sign of caries.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Dentistry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Chalky white appearance on the tooth', true, 1), ('B', 'Roughness on the surface of tooth', false, 2), ('C', 'Brown area on tooth surface', false, 3), ('D', 'Sensitivity to sweets', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A person who has undergone radiotherapy is more likely to have:', null, 'Radiation caries typically affects the cervical areas.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Dentistry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Cervical caries', true, 1), ('B', 'Decrease in dental caries', false, 2), ('C', 'Enamel caries', false, 3), ('D', 'Cemental caries', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The treatment of choice in fluoride toxicity is:', null, 'Calcium gluconate (calcium binds fluoride).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Dentistry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'All of the above.', false, 1), ('B', 'Calcium Oxalate', false, 2), ('C', 'Calcium gluconate', true, 3), ('D', 'Calcium carbonate', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The thinnest epithelium of the oral cavity is found on the', null, 'The floor of the mouth has the thinnest epithelium.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Dentistry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Oral surface of the lip', false, 1), ('B', 'Buccal mucosa', false, 2), ('C', 'Floor of the mouth', true, 3), ('D', 'Soft palate', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A 5 year old boy has minute white specks on the buccal mucosa opposite to first molars. A bluish red ring surrounds these spots. There is a blotchy reddish rash behind his ears and on his face. This child is suffering from', null, 'Koplik''s spots with a rash behind the ears: measles.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Dentistry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Mumps', false, 1), ('B', 'Measles', true, 2), ('C', 'Scarlet fever', false, 3), ('D', 'Herpangina', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Trigeminal neuralgia is characterized by', null, 'Brief, unilateral, sharp, shock-like pain.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Dentistry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Unilateral pain with twitching of the face on the affected side', false, 1), ('B', 'Sharp excruciating pain unilaterally for short durations.', true, 2), ('C', 'Paralysis of face on the affected side', false, 3), ('D', 'Extended episodes of excruciating sharp pain', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The duct of the submandibular salivary gland is:', null, 'Wharton''s duct drains the submandibular gland.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Dentistry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Ducts of Rivinus', false, 1), ('B', 'Bartholin''s duct', false, 2), ('C', 'Wharton''s duct', true, 3), ('D', 'Stenson''s duct', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Denture stomatitis is seen in:', null, 'Denture stomatitis occurs with poor denture hygiene in all these groups.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Dentistry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Anemic patients', false, 1), ('B', 'Immune-compromised people.', false, 2), ('C', 'Old people', false, 3), ('D', 'All of the above', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The most common benign tumor of dental origin in the mandible is:', null, 'Ameloblastoma is the most common odontogenic tumour of the mandible.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Dentistry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Ameloblastoma', true, 1), ('B', 'Adenocarcinoma', false, 2), ('C', 'Mucocele', false, 3), ('D', 'Osteomyelitis', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A fluctuant swelling on the inner buccal mucosa that is yellowish in color and does not often change its size may be likely:', null, 'A soft, yellowish, stable swelling suggests lipoma.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Dentistry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Ranula', false, 1), ('B', 'Lipoma', true, 2), ('C', 'Mucocele', false, 3), ('D', 'Fibroma', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Non carious wedge shaped tooth tissue loss along the buccal surface(s) of a tooth/teeth is scientifically termed as:', null, 'Wedge-shaped cervical lesions from flexural stress are abfraction.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Dentistry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Abrasion', false, 1), ('B', 'Erosion', false, 2), ('C', 'Attrition', false, 3), ('D', 'Abfraction', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Severe form of allergic reaction (Steven Johnson Syndrome (SJS)) to a drug (most common) involving oral mucosa and skin may be due to:', null, 'Carbamazepine is a classic cause of SJS.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Dentistry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Amoxicillin', false, 1), ('B', 'Carbamazepine', true, 2), ('C', 'Paracetamol', false, 3), ('D', 'Ibuprofen', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following dental cement component accelerates the formation of reparative dentin?', null, 'Calcium hydroxide stimulates reparative (tertiary) dentine.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Dentistry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Calcium hydroxide', true, 1), ('B', 'Silica', false, 2), ('C', 'Zinc Oxide', false, 3), ('D', 'Eugenol', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '1 cartridge of 2% lignocaine that we generally use contains:', null, 'A 1.8 ml cartridge of 2% lignocaine contains 36 mg.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Dentistry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1.8 ml and 36 mg of lignocaine', true, 1), ('B', '1.5 ml and 30 mg of lignocaine', false, 2), ('C', '1 ml and 20 mg of lignocaine', false, 3), ('D', '2 ml and 40 mg of lignocaine', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'a) What do you understand by "Frictional Keratosis"? (1 mark)', 'a) Frictional keratosis is a benign white, rough patch of the oral mucosa caused by thickening of the keratin layer in response to chronic friction or rubbing; it fades when the cause is removed.', null, '[{"point": "White, rough, hyperkeratotic patch from chronic mechanical friction/ irritation; reactive, benign, resolves when cause removed", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Dentistry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2023-s1', 1, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'S1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'S1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'b) State the etiologies. (2 marks)', 'b) Causes: chronic cheek, lip or tongue biting (habit or stress), sharp or broken teeth and restorations, ill-fitting dentures or appliances, chewing on edentulous ridges, and over-vigorous toothbrushing.', null, '[{"point": "Cheek/ lip/ tongue biting (habit), sharp teeth/ restorations, ill-fitting dentures, toothbrush trauma, edentulous ridge chewing", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Dentistry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2023-s1', 2, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'S1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'S1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'c) Explain the sequelae of untreated morsicatio buccarum. (2 marks)', 'c) Untreated morsicatio buccarum (chronic cheek biting) leads to persistent shaggy white patches along the occlusal line, recurrent ulceration and pain, secondary infection, traumatic fibroma formation, and confusion with leukoplakia or other white lesions (biopsy needed if doubtful); the habit may continue and reflect stress or anxiety, though malignant change is very rare.', null, '[{"point": "Persistent shaggy white patches, ulceration and pain, secondary infection, traumatic fibroma, psychological habit persists; diagnostic confusion with leukoplakia (biopsy if doubt); very low malignant risk", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Dentistry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2023-s1', 3, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'S1c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'S1c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'a) What is tooth avulsion? (2 marks)', 'a) Tooth avulsion is the complete displacement of a tooth out of its socket after trauma, most often an upper central incisor in children and young adults.', null, '[{"point": "Complete displacement of a tooth out of its socket due to trauma; most often maxillary central incisors in children/ young people", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Dentistry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2023-s2', 1, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'S2a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'S2a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'b) Can it be managed in dental OPD, how do you manage it? (3 marks)', 'b) Yes, it can be managed in the dental OPD as an emergency. Advise the patient to hold the tooth by the crown, rinse gently and replant at once, or keep it in milk, saline or saliva. In the clinic: rinse the root with saline without scrubbing, irrigate the socket, replant with gentle pressure, check the bite, apply a flexible splint for about 2 weeks, check tetanus status, give systemic antibiotics and chlorhexidine rinse, and advise a soft diet. For a mature tooth, start root canal treatment in 7-10 days; follow up clinically and radiographically for resorption. Avulsed primary teeth are not replanted.', null, '[{"point": "Yes - emergency: handle by crown, rinse, replant as soon as possible (within 60 min dry time ideal) or store in milk/ saline/ saliva; splint flexible 2 weeks; tetanus, antibiotics (doxycycline/ amoxicillin), chlorhexidine; RCT in 7-10 days for closed apex; follow-up radiographs; do not replant primary teeth", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Dentistry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2023-s2', 2, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'S2b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'S2b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'a) What is removable orthodontics? (2 marks)', 'a) Removable orthodontics uses appliances that the patient can take out, made of an acrylic base plate with clasps and active parts (springs, screws, bows) to tip teeth, or functional appliances to guide jaw growth.', null, '[{"point": "Orthodontic treatment with appliances the patient can remove, using springs, screws, bows to give simple tipping tooth movements, or functional appliances to modify growth", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Dentistry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2023-s3', 1, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'S3a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'S3a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'b) Can it be practiced at our settings, if so how? (1 mark)', 'b) Yes, in Bhutan''s dental units it can be used for simple cases - anterior crossbite, mild spacing, oral habits and retention after treatment - with careful case selection and referral of complex cases to the orthodontist.', null, '[{"point": "Yes - for simple cases (crossbite, spacing, habits, retention) after proper case selection, with impressions and a lab or trained technician, referral of complex cases", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Dentistry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2023-s3', 2, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'S3b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'S3b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'c) What are the basic requirements? (1 mark)', 'c) Requirements: proper diagnosis and records, alginate impressions and study models, orthodontic wire and pliers, cold-cure acrylic, a laboratory or trained technician, a cooperative patient and regular reviews.', null, '[{"point": "Diagnosis and records, impressions/ models, orthodontic wire, acrylic, pliers, lab technician, patient cooperation and regular review", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Dentistry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2023-s3', 3, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'S3c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'S3c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'd) Name some removable orthodontic appliances. (1 mark)', 'd) Hawley retainer, plates with Adams clasps and Z-springs or finger springs, expansion (screw) plates, habit-breaking appliances (tongue crib), functional appliances such as the twin block or activator, and vacuum-formed (Essix) retainers.', null, '[{"point": "Hawley retainer, Adams clasp plate with springs (Z-spring, finger spring), expansion screw plate, habit-breaking appliance, twin block/ activator, Essix retainer", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Dentistry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2023-s3', 4, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'S3d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'S3d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'a) What is fluoride? (1 mark)', 'a) Fluoride is the ion of the element fluorine; it occurs naturally in water, soil, rocks and some foods.', null, '[{"point": "Ionic form of the element fluorine, found naturally in water, soil, foods", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Dentistry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2023-s4', 1, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'S4a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'S4a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'b) Does it have any role in caries prevention? (2 marks)', 'b) Yes. Fluoride prevents caries mainly by its topical action: it enhances remineralisation of early lesions, forms fluorapatite that resists acid, and reduces acid production by plaque bacteria.', null, '[{"point": "Yes - promotes remineralisation, forms fluorapatite (less acid soluble), inhibits bacterial enzymes/ acid production; topical effect most important", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Dentistry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2023-s4', 2, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'S4b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'S4b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S4b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'c) What are the sources of fluoride in Bhutan? (2 marks)', 'c) In Bhutan the main sources are fluoridated toothpaste, professionally applied fluoride varnish and gels (including school oral health programmes), natural fluoride in drinking water (generally low), and tea and some foods.', null, '[{"point": "Fluoridated toothpaste, topical fluoride varnish/ gel in dental clinics and school programmes, drinking water (natural, generally low), tea (suja/ black tea), some foods/ salt", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Dentistry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2023-s4', 3, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'S4c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'S4c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S4c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S4c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
A 70-year-old man comes to your clinic with following mouth (lip) conditions that started some 1 year ago but flared up in last 3 months after using some topical cream prescribed by his treating doctor. He states that it started as blisters on the lower lips only with pain and burning sensation. No intact blisters were found in the mouth/lip as it had already ruptured leaving behind only ulceration and crusting. He feels that he has oral cancer and he will not be able to live a normal life again. He does not have any significant medical history. He is a former army personnel with history of chewing tobacco and smoking occasionally. He is allergic to penicillin. Look at the image carefully and answer the questions that follow.

1. What is this lesion/disease? Give a detailed history relevant to this disease. (3, 7) (10 marks)', 'The picture shows extensive erosions with blood-stained crusting of the lower lip after ruptured blisters in an elderly man - most consistent with an autoimmune vesiculobullous disease, probably pemphigus vulgaris, while erosive actinic cheilitis and squamous cell carcinoma must be ruled out because of his age, tobacco use and sun exposure (army service). History: when and where it began, how blisters formed and burst, whether lesions occur elsewhere in the mouth, skin, eyes or genitals; pain, burning, bleeding, difficulty eating; triggers - new drugs, sun exposure; what the topical cream was (e.g. steroid or antibiotic) and how the lesion changed; tobacco chewing, smoking and alcohol details; weight loss, fever, lymph nodes; medical and drug history (penicillin allergy), autoimmune disease in the family, previous biopsy or treatment, and his anxiety about cancer.', null, '[{"point": "Probable immunobullous disease - pemphigus vulgaris (erosions/ crusting after ruptured blisters on lower lip); actinic cheilitis/ SCC to exclude", "marks": 3}, {"point": "History: onset, first site, blisters vs ulcers, other oral/ skin/ eye/ genital lesions, pain, bleeding, triggers (drugs, sun), the topical cream used, tobacco/ alcohol, weight loss, systemic disease, medications, allergies, family history of autoimmunity, previous biopsies/ treatment", "marks": 7}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Dentistry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2023-case1', 1, null, null, (select id from public.specialisations where code = 'dental-surgery'), '/papers/me/tech3-dent-2023-lip.jpg')
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
A 70-year-old man comes to your clinic with following mouth (lip) conditions that started some 1 year ago but flared up in last 3 months after using some topical cream prescribed by his treating doctor. He states that it started as blisters on the lower lips only with pain and burning sensation. No intact blisters were found in the mouth/lip as it had already ruptured leaving behind only ulceration and crusting. He feels that he has oral cancer and he will not be able to live a normal life again. He does not have any significant medical history. He is a former army personnel with history of chewing tobacco and smoking occasionally. He is allergic to penicillin. Look at the image carefully and answer the questions that follow.

2. What are your differential diagnosis? Justify. (5, 5) (10 marks)', 'Pemphigus vulgaris - fragile intraepithelial blisters that rupture quickly leaving painful erosions, usually middle-aged to elderly, chronic. Mucous membrane or bullous pemphigoid - subepithelial, more tense blisters in the elderly. Erythema multiforme - haemorrhagic crusting of lips, often drug- or herpes-triggered, but usually acute. Actinic cheilitis or squamous cell carcinoma of the lip - elderly man, tobacco and sun exposure, chronic ulceration of the lower lip. Recurrent herpes labialis - vesicles and crusting, but self-limiting within 1-2 weeks. Contact allergy or drug reaction - flare after the topical cream. Erosive lichen planus - chronic erosions, usually with white striae elsewhere.', null, '[{"point": "Differentials: pemphigus vulgaris, mucous membrane/ bullous pemphigoid, erythema multiforme, actinic cheilitis/ SCC, herpes labialis (recurrent), drug reaction/ contact allergy (cream), erosive lichen planus", "marks": 5}, {"point": "Justification for each from features: age, blisters rupturing, crusting, lip only, chronicity, tobacco/ sun, flare after cream", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Dentistry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2023-case1', 2, null, null, (select id from public.specialisations where code = 'dental-surgery'), '/papers/me/tech3-dent-2023-lip.jpg')
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
A 70-year-old man comes to your clinic with following mouth (lip) conditions that started some 1 year ago but flared up in last 3 months after using some topical cream prescribed by his treating doctor. He states that it started as blisters on the lower lips only with pain and burning sensation. No intact blisters were found in the mouth/lip as it had already ruptured leaving behind only ulceration and crusting. He feels that he has oral cancer and he will not be able to live a normal life again. He does not have any significant medical history. He is a former army personnel with history of chewing tobacco and smoking occasionally. He is allergic to penicillin. Look at the image carefully and answer the questions that follow.

3. What investigations and diagnostic tests will you do for this patient? Justify your answers. (5, 5) (10 marks)', 'Incisional biopsy from the edge of a lesion with perilesional tissue for routine histopathology - shows suprabasal acantholysis and Tzanck cells in pemphigus and excludes dysplasia or carcinoma. A second perilesional biopsy in Michel''s medium for direct immunofluorescence - the key test. Serum indirect immunofluorescence or ELISA for anti-desmoglein 3 and 1 antibodies - confirms diagnosis and monitors activity. Nikolsky sign and a Tzanck smear at chairside. Swab for bacterial/fungal culture or HSV PCR to exclude infection. Baseline blood tests before systemic steroids or immunosuppressants: full blood count, blood glucose, kidney and liver function, blood pressure, and bone health.', null, '[{"point": "Incisional biopsy of perilesional tissue for histopathology (acantholysis, Tzanck cells; dysplasia/ SCC); perilesional biopsy in Michel''s medium for DIF; serum IIF/ ELISA for desmoglein 1 and 3 antibodies", "marks": 5}, {"point": "Others: Tzanck smear, Nikolsky sign, swab for culture/ HSV PCR, CBC, blood sugar (before steroids), LFT/ RFT, chest X-ray/ bone health, HIV/ hepatitis as baseline; justification", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Dentistry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2023-case1', 3, null, null, (select id from public.specialisations where code = 'dental-surgery'), '/papers/me/tech3-dent-2023-lip.jpg')
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
A 70-year-old man comes to your clinic with following mouth (lip) conditions that started some 1 year ago but flared up in last 3 months after using some topical cream prescribed by his treating doctor. He states that it started as blisters on the lower lips only with pain and burning sensation. No intact blisters were found in the mouth/lip as it had already ruptured leaving behind only ulceration and crusting. He feels that he has oral cancer and he will not be able to live a normal life again. He does not have any significant medical history. He is a former army personnel with history of chewing tobacco and smoking occasionally. He is allergic to penicillin. Look at the image carefully and answer the questions that follow.

4. What is Nikolsky''s sign? How do you do it? What is the Gold standard investigation to establish proper diagnosis in such a case? Have you heard of immunofluorescent studies, what can you see in this study? How is DIF done? (2,2,2,2,2) (10 marks)', '(i) Nikolsky''s sign is the separation of the surface epithelium, or formation of a new blister, when firm sliding pressure is applied to apparently normal mucosa or skin; it shows weak intercellular adhesion, as in pemphigus (also SJS/TEN). (ii) It is done by pressing and rubbing a finger or blunt instrument sideways on normal-looking tissue next to a lesion and watching for the epithelium to slide or peel. (iii) The gold standard is a perilesional biopsy for direct immunofluorescence together with routine histopathology. (iv) Immunofluorescence shows antibodies bound in the tissue: in pemphigus, IgG and C3 between epithelial cells in a ''fishnet'' (intercellular) pattern; in pemphigoid, a linear band along the basement membrane. (v) DIF: take a perilesional biopsy, place it in Michel''s transport medium or freeze it, cut cryostat sections, apply fluorescein-labelled antibodies against human IgG, IgA, IgM and C3, and examine under a fluorescence microscope.', null, '[{"point": "(i) Nikolsky''s sign: separation of epithelium/ new blister on apparently normal mucosa or skin with lateral pressure - positive in pemphigus (also SJS/ TEN)", "marks": 2}, {"point": "(ii) Method: firm lateral rubbing/ sliding pressure with finger or instrument on normal-looking mucosa near lesion", "marks": 2}, {"point": "(iii) Gold standard: perilesional biopsy with direct immunofluorescence (DIF) (plus histopathology)", "marks": 2}, {"point": "(iv) IF findings: pemphigus - intercellular IgG/ C3 ''fishnet/ chicken-wire'' pattern in epithelium; pemphigoid - linear IgG/ C3 along basement membrane", "marks": 2}, {"point": "(v) DIF technique: perilesional biopsy in Michel''s medium/ fresh frozen, cryostat sections, fluorescein-labelled anti-human IgG/ IgA/ IgM/ C3 applied, viewed under fluorescence microscope", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Dentistry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2023-case1', 4, null, null, (select id from public.specialisations where code = 'dental-surgery'), '/papers/me/tech3-dent-2023-lip.jpg')
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
A 70-year-old man comes to your clinic with following mouth (lip) conditions that started some 1 year ago but flared up in last 3 months after using some topical cream prescribed by his treating doctor. He states that it started as blisters on the lower lips only with pain and burning sensation. No intact blisters were found in the mouth/lip as it had already ruptured leaving behind only ulceration and crusting. He feels that he has oral cancer and he will not be able to live a normal life again. He does not have any significant medical history. He is a former army personnel with history of chewing tobacco and smoking occasionally. He is allergic to penicillin. Look at the image carefully and answer the questions that follow.

5. How will you manage this patient? (10) (10 marks)', 'Explain the findings, reassure him that this is probably not cancer (confirmed only by biopsy) and that the condition is chronic but controllable; stop the topical cream that caused the flare; advise stopping tobacco. Manage jointly with a dermatologist or physician. Once pemphigus is confirmed: potent topical steroid (e.g. clobetasol) for the lip, systemic prednisolone (about 0.5-1 mg/kg/day) with steroid-sparing drugs such as azathioprine or mycophenolate, or rituximab in severe cases, tapered as healing occurs; chlorhexidine mouthwash, topical anaesthetic for pain, antifungal cover with steroids; treat secondary infection with non-penicillin antibiotics because of his allergy. Monitor blood sugar, blood pressure, bone health and side effects; soft, bland diet and good oral hygiene; regular follow-up and repeat biopsy if any area does not heal (to exclude carcinoma).', null, '[{"point": "Reassure and counsel (not cancer until biopsy proves; chronic but controllable), stop offending cream, tobacco cessation; referral/ team with dermatologist/ physician", "marks": 3}, {"point": "Pemphigus: topical potent steroid (clobetasol) for lip, systemic prednisolone ± steroid-sparing agents (azathioprine, mycophenolate, rituximab) by specialist; pain relief, chlorhexidine, antifungal cover", "marks": 5}, {"point": "Avoid penicillin (allergy) - use alternatives for infection; monitor steroid side effects (sugar, BP, bone), oral hygiene, soft diet, follow-up and biopsy if malignancy suspected", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Dentistry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2023-case1', 5, null, null, (select id from public.specialisations where code = 'dental-surgery'), '/papers/me/tech3-dent-2023-lip.jpg')
  returning id
)
insert into me_q select 'C1Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C1Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
A 25-year-old woman, a corporate employee visits your clinic with a severe toothache. After taking her medical and dental history, you examined her tooth condition and advised that she should extract her tooth as it might give her repeated problems. You gave a pain killer injection (Diclofenac sodium 75mg IM stat) and recalled the patient in half an hour. The patient comes back bit relieved but wants extraction of the tooth as she does not want to go through the same experience. You try to convince the patient to come back later but she insists on extracting the tooth. The tooth troubling her is 38. Now, you are prepared for extraction but somehow, after little over a minute or two of giving her the required LAN block, your patient complains of feeling dizzy and faints. How will you proceed further? Answer the questions that follow.

(i) What is this condition commonly called? (2)
(ii) What is the percentage of Lignocaine used for Dental LA and what is the maximum dose you can administer to your patient? (2)
(iii) What is the ratio of Adrenaline: Lignocaine commonly used in dental LA? (2)
(iv) What do you understand by "exodontia", explain. (2)
(v) Was history taking complete? If not what else should have been taken additionally? (2) (10 marks)', '(i) Vasovagal syncope - a simple faint. (ii) Dental LA uses 2% lignocaine; maximum dose about 4.4 mg/kg (up to 300 mg) without adrenaline, or about 7 mg/kg (up to 500 mg) with adrenaline - for a 55 kg woman about 385 mg with adrenaline (about 10 cartridges). (iii) Usually 1:80 000 adrenaline (also 1:100 000 or 1:200 000). (iv) Exodontia is the branch of dentistry concerned with the extraction of teeth - painless removal of the whole tooth or root with minimal trauma to the surrounding tissues. (v) No - it should have included her last meal (fasting), anxiety and previous fainting, possibility of pregnancy, menstrual history, allergies (including NSAIDs), cardiac, diabetic, epileptic and bleeding history, current medicines, previous reactions to LA, and recording of vital signs.', null, '[{"point": "(i) Vasovagal syncope (simple faint)", "marks": 2}, {"point": "(ii) 2% lignocaine; max 4.4 mg/kg plain (300 mg) or 7 mg/kg with adrenaline (max 500 mg)", "marks": 2}, {"point": "(iii) 1:80 000 (or 1:100 000/ 1:200 000) adrenaline", "marks": 2}, {"point": "(iv) Exodontia: the branch of dentistry dealing with extraction of teeth - painless removal of whole tooth/ root with minimal trauma", "marks": 2}, {"point": "(v) Not complete: last meal/ fasting, anxiety/ previous faints, pregnancy/ menstruation, drug allergies (NSAIDs), cardiac/ diabetes/ epilepsy, medications, bleeding disorders, previous LA reactions; vital signs", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Dentistry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2023-case2', 1, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
A 25-year-old woman, a corporate employee visits your clinic with a severe toothache. After taking her medical and dental history, you examined her tooth condition and advised that she should extract her tooth as it might give her repeated problems. You gave a pain killer injection (Diclofenac sodium 75mg IM stat) and recalled the patient in half an hour. The patient comes back bit relieved but wants extraction of the tooth as she does not want to go through the same experience. You try to convince the patient to come back later but she insists on extracting the tooth. The tooth troubling her is 38. Now, you are prepared for extraction but somehow, after little over a minute or two of giving her the required LAN block, your patient complains of feeling dizzy and faints. How will you proceed further? Answer the questions that follow.

(vi) How do you manage the above case of fainting? (5)
(vii) Will you extract the tooth? (2)
(viii) What sort of complications do you need to rule out in this patient immediately? (3) (10 marks)', '(vi) Stop the procedure and remove anything from the mouth; lay her flat with legs raised (Trendelenburg); loosen tight clothing; keep the airway open; give oxygen; monitor pulse, blood pressure and breathing; reassure her; she should recover within a minute or two. If she does not recover, call for help, check blood glucose (give glucose if low), and start basic life support if there is no pulse or breathing. (vii) Usually postpone the extraction until she has fully recovered, eaten and is calm; if she recovers completely and insists, it can be done later the same day lying supine with good reassurance and consent - patient safety comes first. (viii) Rule out other causes of collapse: local anaesthetic toxicity or intravascular injection, anaphylaxis to LA or diclofenac, hypoglycaemia, cardiac events (arrhythmia, angina), seizure, hyperventilation, and adrenaline reaction.', null, '[{"point": "(vi) Stop procedure, remove instruments, supine with legs raised, loosen clothing, airway, oxygen, monitor pulse/ BP, reassure; ammonia; if not recovering → BLS, glucose if hypoglycaemic, call help", "marks": 5}, {"point": "(vii) Not today/ postpone if anxious, unfit or recovery incomplete; proceed only when fully recovered and stable, with consent (fasting, premedication, supine position)", "marks": 2}, {"point": "(viii) Rule out: LA toxicity, intravascular injection, anaphylaxis/ allergy (diclofenac, LA), hypoglycaemia, cardiac event/ arrhythmia, seizure, hyperventilation", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Dentistry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2023-case2', 2, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
A 25-year-old woman, a corporate employee visits your clinic with a severe toothache. After taking her medical and dental history, you examined her tooth condition and advised that she should extract her tooth as it might give her repeated problems. You gave a pain killer injection (Diclofenac sodium 75mg IM stat) and recalled the patient in half an hour. The patient comes back bit relieved but wants extraction of the tooth as she does not want to go through the same experience. You try to convince the patient to come back later but she insists on extracting the tooth. The tooth troubling her is 38. Now, you are prepared for extraction but somehow, after little over a minute or two of giving her the required LAN block, your patient complains of feeling dizzy and faints. How will you proceed further? Answer the questions that follow.

(ix) What are the complications of extraction? (10) (10 marks)', 'During extraction: failure of anaesthesia; fracture of the crown or root; damage to adjacent teeth or restorations; fracture of the alveolar bone, maxillary tuberosity or (rarely) mandible; soft tissue tears; displacement of a root into the maxillary sinus or lingual/submandibular space; oro-antral communication; injury to the inferior alveolar or lingual nerve; haemorrhage; dislocation of the TMJ; swallowing or inhaling a tooth or instrument. After extraction: pain, swelling, trismus, post-operative bleeding, dry socket (alveolar osteitis), infection, paraesthesia, oro-antral fistula or sinusitis, osteomyelitis, and osteonecrosis in patients on bisphosphonates or after radiotherapy.', null, '[{"point": "Intra-operative: failure of anaesthesia, fracture of tooth/ root, adjacent tooth damage, alveolar/ tuberosity fracture, mandible fracture, soft tissue injury, displacement of root (into sinus, lingual space), oro-antral communication, nerve injury (IAN, lingual), haemorrhage, TMJ dislocation, swallowing/ aspiration", "marks": 5}, {"point": "Post-operative: pain, swelling, trismus, bleeding, dry socket, infection, paraesthesia, sinusitis/ OAF, osteomyelitis/ osteonecrosis (bisphosphonates/ radiation)", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Dentistry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2023-case2', 3, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
A 25-year-old woman, a corporate employee visits your clinic with a severe toothache. After taking her medical and dental history, you examined her tooth condition and advised that she should extract her tooth as it might give her repeated problems. You gave a pain killer injection (Diclofenac sodium 75mg IM stat) and recalled the patient in half an hour. The patient comes back bit relieved but wants extraction of the tooth as she does not want to go through the same experience. You try to convince the patient to come back later but she insists on extracting the tooth. The tooth troubling her is 38. Now, you are prepared for extraction but somehow, after little over a minute or two of giving her the required LAN block, your patient complains of feeling dizzy and faints. How will you proceed further? Answer the questions that follow.

(x) How do you go about managing a post extraction bleeding case that comes to you after about one/two hours of extraction? What prophylaxis would you give if your patient has mitral valve prosthesis? (5) (5 marks)', 'Calm and seat the patient, take a quick history (anticoagulants, aspirin, bleeding disorders, liver disease), check vital signs, clean clots and find the bleeding point. Apply firm pressure with a damp gauze pack for 15-30 minutes; if bleeding continues, give LA with adrenaline, place a haemostatic agent (oxidised cellulose, gelatin sponge) and suture the socket; tranexamic acid mouthwash or local application; check blood counts and coagulation and refer if bleeding persists; give post-operative instructions. With a prosthetic mitral valve (high risk of infective endocarditis): antibiotic prophylaxis - amoxicillin 2 g orally 30-60 minutes before the procedure (if allergic, azithromycin 500 mg or clindamycin); and check INR with the physician because such patients are usually on warfarin.', null, '[{"point": "Assess: history (drugs/ anticoagulants, bleeding disorder), vitals, clean mouth, locate source; pressure with gauze 15-30 min; LA with adrenaline, haemostatic agents (Surgicel, gelfoam), suture; tranexamic acid; investigate (CBC, coagulation) if persists, refer", "marks": 3}, {"point": "Prosthetic mitral valve: high risk - amoxicillin 2 g orally 1 h before (penicillin allergy: azithromycin 500 mg/ clindamycin), coordinate INR with physician", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Dentistry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2023-case2', 4, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
A 25-year-old woman, a corporate employee visits your clinic with a severe toothache. After taking her medical and dental history, you examined her tooth condition and advised that she should extract her tooth as it might give her repeated problems. You gave a pain killer injection (Diclofenac sodium 75mg IM stat) and recalled the patient in half an hour. The patient comes back bit relieved but wants extraction of the tooth as she does not want to go through the same experience. You try to convince the patient to come back later but she insists on extracting the tooth. The tooth troubling her is 38. Now, you are prepared for extraction but somehow, after little over a minute or two of giving her the required LAN block, your patient complains of feeling dizzy and faints. How will you proceed further? Answer the questions that follow.

(xi) Classify different types of Mandibular 3rd molar impactions. (10) (10 marks)', 'Winter''s classification (angulation of the long axis relative to the second molar): mesioangular (most common), vertical, distoangular, horizontal, buccoangular, linguoangular and inverted. Pell and Gregory: relation to the ramus - class I (enough space between ramus and second molar for the crown), class II (space less than the crown width), class III (tooth mostly within the ramus); depth - position A (occlusal surface at or above the occlusal plane of the second molar), B (between the occlusal plane and cervical line), C (below the cervical line). By tissue: soft-tissue impaction, partial bony and complete bony impaction. Difficulty can also be scored (e.g. WHARFE).', null, '[{"point": "Winter''s (angulation): mesioangular, distoangular, vertical, horizontal, buccoangular, linguoangular, inverted", "marks": 4}, {"point": "Pell and Gregory: ramus relation class I, II, III; depth position A, B, C relative to occlusal plane/ cervical line of second molar", "marks": 4}, {"point": "Others: soft tissue vs bony (partial/ complete) impaction; WHARFE assessment; difficulty", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Dentistry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2023-case2', 5, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'C2Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C2Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
A 25-year-old woman, a corporate employee visits your clinic with a severe toothache. After taking her medical and dental history, you examined her tooth condition and advised that she should extract her tooth as it might give her repeated problems. You gave a pain killer injection (Diclofenac sodium 75mg IM stat) and recalled the patient in half an hour. The patient comes back bit relieved but wants extraction of the tooth as she does not want to go through the same experience. You try to convince the patient to come back later but she insists on extracting the tooth. The tooth troubling her is 38. Now, you are prepared for extraction but somehow, after little over a minute or two of giving her the required LAN block, your patient complains of feeling dizzy and faints. How will you proceed further? Answer the questions that follow.

(xii) What is alveolar osteitis? Is it manageable at our set up? Explain how do you manage a case of post extraction dry socket. (5) (5 marks)', 'Alveolar osteitis (dry socket) is breakdown or loss of the blood clot in an extraction socket, usually 2-4 days after extraction - especially of lower molars, in smokers and women on oral contraceptives - causing severe throbbing pain radiating to the ear, exposed bone and bad taste or smell. Yes, it is manageable in our dental units: give local anaesthesia if needed, gently irrigate the socket with warm saline or chlorhexidine (no vigorous curettage), place an obtundent dressing such as zinc oxide eugenol or Alvogyl, change it every 2-3 days until pain settles, prescribe analgesics (NSAIDs), advise warm saline rinses and no smoking, and review; antibiotics only if there is infection.', null, '[{"point": "Dry socket: loss/ breakdown of blood clot (fibrinolysis) 2-4 days after extraction, severe throbbing pain radiating to ear, bare bone, foul smell; risk factors (smoking, mandibular molars, OCP, trauma)", "marks": 2}, {"point": "Yes manageable: LA, gentle saline/ chlorhexidine irrigation, no curettage, obtundent dressing (zinc oxide eugenol/ Alvogyl) changed every 2-3 days, analgesics (NSAIDs), warm saline rinses, follow-up; antibiotics only if infection", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Dentistry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2023-case2', 6, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'C2Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C2Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is NOT a non-steroidal anti-inflammatory drug (NSAID)?', null, 'Paracetamol is an analgesic-antipyretic with very weak anti-inflammatory action; it is not classed as an NSAID.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2023, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Naproxen', false, 1), ('B', 'Paracetamol', true, 2), ('C', 'Diclofenac', false, 3), ('D', 'Ibuprofen', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Before invasive dental procedures, antibiotic prophylaxis against infective endocarditis is recommended for patients with', null, 'High-risk cardiac conditions (prosthetic valves, previous endocarditis, some congenital heart disease) need prophylaxis.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2023, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'asthma', false, 1), ('B', 'a prosthetic heart valve', true, 2), ('C', 'controlled hypertension', false, 3), ('D', 'diabetes mellitus', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Chlorhexidine mouthwash is commonly used at a concentration of', null, 'Chlorhexidine gluconate mouthwash is 0.12-0.2%.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2023, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '10%', false, 1), ('B', '5%', false, 2), ('C', '0.2%', true, 3), ('D', '2%', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The main way topical fluoride prevents caries is by', null, 'Fluoride enhances remineralisation, forms less soluble fluorapatite and reduces bacterial acid production.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2023, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'increasing saliva flow', false, 1), ('B', 'dissolving plaque', false, 2), ('C', 'killing all oral bacteria', false, 3), ('D', 'promoting remineralisation and forming fluorapatite', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Normal adult haemoglobin levels are lower in women mainly because of', null, 'Menstrual iron loss and lower testosterone (which stimulates erythropoiesis) give lower haemoglobin.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2023, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'menstrual blood loss and lower androgen levels', true, 1), ('B', 'lower calcium intake', false, 2), ('C', 'higher magnesium', false, 3), ('D', 'smaller teeth', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The normal life span of a human red blood cell is about', null, 'Red cells live about 120 days before removal by the spleen.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2023, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'N6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '30 days', false, 1), ('B', '7 days', false, 2), ('C', '120 days', true, 3), ('D', '1 year', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Angular cheilitis in denture wearers is most often associated with', null, 'Moist folds at the corners from loss of vertical dimension favour Candida (often with Staphylococcus aureus).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2023, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'N7', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Candida albicans infection and reduced vertical dimension', true, 1), ('B', 'tetanus', false, 2), ('C', 'vitamin K excess', false, 3), ('D', 'measles', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N7';
commit;

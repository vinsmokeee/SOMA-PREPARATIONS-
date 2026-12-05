-- ME Paper III (Technical, Medical Laboratory Technology): BCSE 2010, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'medical-laboratory-technology', 'Medical Laboratory Technology' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'medical-laboratory-technology') is null then raise exception 'unknown specialisation medical-laboratory-technology'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which amino acid is negatively charged (at physiological pH)?', null, 'Aspartate (aspartic acid) has a side-chain carboxyl group that is ionised (COO-) at pH 7.4; arginine is positive, asparagine and alanine are neutral.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Asparagine', false, 1), ('B', 'Aspartate', true, 2), ('C', 'Alanine', false, 3), ('D', 'Arginine', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The DNA double helix is held together by which bond?', null, 'The two strands are held together by hydrogen bonds between complementary bases (A=T two, G-C three), helped by base stacking; covalent phosphodiester bonds join nucleotides within a strand.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Electrovalent bond', false, 1), ('B', 'Covalent bond', false, 2), ('C', 'Hydrogen bond', true, 3), ('D', 'All the above', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The minimum number of hours you would advise a patient to fast for a fasting blood sugar test is', null, 'Fasting blood glucose needs no calorie intake for at least 8 hours (usually 8-12 hours overnight; water allowed).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '10 hours', false, 1), ('B', '12 hours', false, 2), ('C', '8 hours', true, 3), ('D', '6 hours', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'An elevated haematocrit is seen in', null, 'Severe diarrhoea causes dehydration and loss of plasma volume, so the haematocrit rises (haemoconcentration); pregnancy, anaemia and malnutrition lower it.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Severe diarrhoea', true, 1), ('B', 'Pregnancy', false, 2), ('C', 'Malnutrition', false, 3), ('D', 'Anaemia', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the next step after tissue sectioning for histopathological examination?', null, 'After sections are cut, floated and mounted on slides, the paraffin wax is removed (de-waxing in xylene), then the section is rehydrated through alcohols to water and stained.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'De-waxing', true, 1), ('B', 'Dehydration', false, 2), ('C', 'Rehydration', false, 3), ('D', 'Staining', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following micro-organisms can be seen in stool microscopic examination?', null, 'Giardia cysts (and trophozoites) are seen by microscopy of stool; Salmonella needs culture and rotavirus antigen tests or electron microscopy.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'All above', false, 1), ('B', 'Rotavirus', false, 2), ('C', 'Giardia cyst', true, 3), ('D', 'Salmonella', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'If you perform a lipid profile test for an obese patient, which biochemical parameter will be seen elevated?', null, 'Obesity is commonly associated with raised triglycerides, total cholesterol and LDL (and low HDL).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Keyed ''all the above'': cholesterol, triglycerides and LDL are commonly raised in obesity (triglycerides most consistently). Check the key."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Low density lipoprotein (LDL)', false, 1), ('B', 'Triglyceride', false, 2), ('C', 'Cholesterol', false, 3), ('D', 'All the above', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Painful joints in a gout patient are caused by', null, 'Monosodium urate crystals deposit in joints and are phagocytosed by neutrophils, setting off acute inflammation and pain.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Crystal formation of uric acid', true, 1), ('B', 'Irritation by uric acid', false, 2), ('C', 'Excessive accumulation of uric acid', false, 3), ('D', 'Breakdown of joints by uric acid', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The profuse watery (''rice-water'') diarrhoea seen in a cholera patient is caused by', null, 'Cholera toxin activates adenylate cyclase in intestinal cells (raised cAMP), causing massive secretion of chloride and water - rice-water stools.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Vibrio cholerae by-products', false, 1), ('B', 'Vibrio cholerae toxin', true, 2), ('C', 'Vibrio cholerae', false, 3), ('D', 'All the above', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which medium would you use to carry out antibiotic susceptibility testing of Streptococcus pneumoniae?', null, 'S. pneumoniae needs blood for growth; CLSI disc diffusion uses Mueller-Hinton agar with 5% sheep blood.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Chocolate agar', false, 1), ('B', 'Blood agar', true, 2), ('C', 'Nutrient agar', false, 3), ('D', 'MacConkey agar', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the role of Gram''s iodine in the Gram staining method?', null, 'Gram''s iodine is the mordant: it forms a crystal violet-iodine complex that is retained by the thick peptidoglycan of Gram-positive cells.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'None of the above', false, 1), ('B', 'Decoloriser', false, 2), ('C', 'Mordant', true, 3), ('D', 'Washing', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Mycobacterium tuberculosis from a patient with multi-drug-resistant TB (MDR-TB) is resistant to which anti-tuberculosis drugs?', null, 'MDR-TB is defined as resistance to at least isoniazid and rifampicin, the two most powerful first-line drugs.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Rifampicin and isoniazid (INH)', true, 1), ('B', 'Streptomycin and ethambutol', false, 2), ('C', 'Isoniazid and ethambutol', false, 3), ('D', 'Streptomycin and rifampicin', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which sample would you collect from polio cases to detect wild poliovirus?', null, 'Poliovirus multiplies in the gut and is shed in stool; two stool samples 24-48 h apart within 14 days of paralysis onset are sent for virus isolation (AFP surveillance).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Blood', false, 1), ('B', 'Urine', false, 2), ('C', 'CSF', false, 3), ('D', 'Stool', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Human papillomavirus (HPV) is associated with', null, 'Persistent infection with high-risk HPV types (mainly 16 and 18) causes almost all cervical cancers.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Breast cancer', false, 1), ('B', 'Cervical cancer', true, 2), ('C', 'Ovarian cancer', false, 3), ('D', 'All the above', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'How many serotypes does dengue virus have?', null, 'There are four dengue virus serotypes (DENV-1 to DENV-4).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Four', true, 1), ('B', 'Six', false, 2), ('C', 'Eight', false, 3), ('D', 'Two', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which influenza strain caused the Hong Kong flu pandemic of 1968-1969?', null, 'The 1968 Hong Kong pandemic was caused by influenza A(H3N2); the 1957 Asian flu was H2N2 and 1918 and 2009 were H1N1.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'H1N1', false, 1), ('B', 'H3N2', true, 2), ('C', 'H1N2', false, 3), ('D', 'H2N2', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The principle of the rapid pregnancy test kit is based on', null, 'Rapid pregnancy strips are lateral-flow immunochromatographic assays detecting hCG with labelled antibodies.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Precipitation', false, 1), ('B', 'Flocculation', false, 2), ('C', 'Immunochromatography', true, 3), ('D', 'Agglutination', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What are the most common factors that affect the quality of laboratory results?', null, 'Most laboratory errors (about 60-70%) occur in the pre-analytical phase - wrong patient identification, sample collection, transport and storage.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Post-analytical factors', false, 1), ('B', 'Clinical factors', false, 2), ('C', 'Analytical factors', false, 3), ('D', 'Pre-analytical factors', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Describe the principle of the sulphosalicylic acid method to determine protein in urine.', 'Principle: sulphosalicylic acid (usually 3% or 5% SSA) is a strong acid protein precipitant. When it is added to urine it denatures any protein present (the acid neutralises the protein''s charges and disrupts its structure), and the denatured protein comes out of solution as a fine white precipitate. The degree of turbidity is proportional to the protein concentration.
Method: clear (centrifuged or filtered) urine is mixed with an equal volume of SSA (or a few drops of 20% SSA added to urine) and examined against a dark background. Results are graded: no turbidity - negative; faint turbidity - trace (about 5-20 mg/dL); then 1+ to 4+ (dense precipitate, over about 500 mg/dL). The turbidity can also be measured in a photometer against standards for a semi-quantitative result.
Significance: SSA precipitates all proteins - albumin, globulins and Bence Jones protein - whereas reagent strips detect mainly albumin, so SSA is used to confirm strip results and to detect light chains. False positives occur with X-ray contrast media and some drugs (penicillins, sulphonamides, tolbutamide) and with turbid urine; highly alkaline urine should be acidified.', null, '[{"point": "Principle: sulphosalicylic acid (3-5% SSA) is an acid protein precipitant - it denatures the proteins (lowers pH below their isoelectric point/ neutralises charges), which precipitate and make the urine turbid", "marks": 2}, {"point": "Turbidity proportional to protein concentration: graded (negative, trace, 1+ to 4+) or read by turbidimetry against standards; detects albumin, globulins and Bence Jones protein (unlike dipsticks, which detect mainly albumin)", "marks": 2}, {"point": "Procedure points: clear (centrifuged) urine mixed with equal volume of SSA; false positives - X-ray contrast media, some drugs (penicillins, sulphonamides, tolbutamide), very alkaline urine may give false negatives", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'S1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Describe the principle of the glucose oxidase method to determine glucose concentration in blood.', 'The glucose oxidase-peroxidase (GOD-POD) method is an enzymatic, specific method for glucose.
1. Glucose oxidase (GOD) catalyses the oxidation of beta-D-glucose by oxygen: glucose + O2 + H2O -> gluconic acid (via gluconolactone) + H2O2. Mutarotase may be added to convert alpha-glucose to the beta form.
2. Peroxidase (POD) then uses the hydrogen peroxide formed to oxidise a chromogen. In the Trinder reaction, 4-aminoantipyrine and phenol are coupled to form a red-pink quinoneimine dye: 2 H2O2 + 4-aminoantipyrine + phenol -> quinoneimine + 4 H2O.
3. The intensity of the colour, measured at about 505 nm after incubation (e.g. 10 minutes at 37 C), is directly proportional to the glucose concentration of the sample; the result is calculated by comparison with a glucose standard: glucose = (absorbance of test / absorbance of standard) x concentration of standard.
The method is specific for glucose (other sugars do not react). Blood is collected in fluoride-oxalate tubes (or serum separated quickly) to stop glycolysis; strong reducing substances (ascorbic acid, uric acid, bilirubin) can interfere with the peroxidase step. In some analysers the oxygen consumed is measured with an oxygen electrode instead.', null, '[{"point": "Step 1: glucose oxidase (GOD) oxidises beta-D-glucose in the presence of O2 and water to gluconic acid (gluconolactone) and hydrogen peroxide", "marks": 2}, {"point": "Step 2 (Trinder reaction): peroxidase (POD) uses the H2O2 to oxidatively couple 4-aminoantipyrine with phenol (chromogen) to give a red-pink quinoneimine dye", "marks": 2}, {"point": "Measurement: absorbance at about 505 nm (500-510) proportional to glucose concentration, compared with a standard; specific for glucose; sample in fluoride tube/ separated promptly (alternative: O2 electrode)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'S2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Describe the principle of indirect enzyme-linked immunosorbent assay (ELISA).', 'The indirect ELISA detects (and measures) specific antibodies in a patient''s serum.
1. Coating: a known antigen (e.g. HIV antigen) is adsorbed onto the wells of a polystyrene microtitre plate. The remaining binding sites are blocked with an unrelated protein (bovine serum albumin, casein/ skimmed milk) to prevent non-specific binding. The plate is washed.
2. Primary antibody: diluted patient serum is added and incubated. If it contains antibodies against the antigen, they bind to it. Unbound serum proteins are removed by washing.
3. Conjugate (secondary antibody): an enzyme-labelled anti-human immunoglobulin (for example anti-human IgG conjugated to horseradish peroxidase or alkaline phosphatase) is added; it binds to the patient''s antibodies that are attached to the antigen. Excess conjugate is washed away.
4. Substrate: a chromogenic substrate is added (TMB or OPD with hydrogen peroxide for peroxidase; p-nitrophenyl phosphate for alkaline phosphatase). The enzyme converts it to a coloured product. The reaction is stopped (e.g. with sulphuric acid) and the absorbance is read in an ELISA reader (450 nm for TMB).
5. Interpretation: the colour intensity is proportional to the amount of specific antibody in the sample; results are compared with negative and positive controls and a cut-off value. The secondary antibody amplifies the signal, because several conjugate molecules can bind each primary antibody. Indirect ELISA is used to screen for antibodies to HIV, hepatitis viruses, dengue and other infections.', null, '[{"point": "Antigen coated (adsorbed) on the wells of a microtitre plate; free sites blocked (e.g. BSA/ milk protein); washing between steps", "marks": 1.5}, {"point": "Patient serum added: specific antibody (primary) binds the antigen; unbound washed off", "marks": 1}, {"point": "Enzyme-labelled anti-human immunoglobulin (secondary antibody/ conjugate, e.g. HRP or ALP) added, binds the bound antibody; excess washed off", "marks": 1}, {"point": "Substrate (e.g. TMB/ OPD with H2O2, or pNPP) added -> colour; reaction stopped (acid); absorbance read (e.g. 450 nm); colour proportional to amount of specific antibody; used to detect antibodies (e.g. anti-HIV, HBV, dengue IgG)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'S3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY ONE
Mr James Bond (J.B.), a 28-year-old businessman, visited the emergency department of JDWNRH complaining of difficulty in breathing and chills. The patient had a history of intravenous heroin abuse, with an admission to the same hospital three years earlier because of a drug overdose. The doctor advised HIV and HBV tests, and J.B. tested positive for anti-HIV antibody by ELISA. The sample was further subjected to PCR for viral RNA load and to a CD4+ count. The viral RNA was 15,000 copies/mL and the CD4+ cell count was 800-1500/mm3. There was no evidence of opportunistic infection at that time.
The patient was then given HIV medications (two nucleoside reverse transcriptase inhibitors and one viral protease inhibitor) and became steady within a few months. The CD4+ count remained about 800/mm3 and the viral load was less than 100 copies/mL. However, over the next 5 years his CD4+ T cell count gradually declined to 300/mm3 although he had taken his medication regularly. His medication was changed to different reverse transcriptase inhibitors three times, and to a different protease inhibitor once, in an attempt to stop the decline in his CD4+ count. He felt well and worked regularly.
Six years after the initial diagnosis, J.B. began to lose weight. At a clinic visit he complained of a sore throat and had white plaque lesions in his mouth. The CD4 count was 64/mm3 and the viral load was more than 500,000 copies/mL.
He was then admitted to hospital with shallow respiration at 40 breaths per minute and high fever (39 C). He had lost 10 kg of weight since his last visit. A chest radiograph showed a diffuse pneumonia. Intravenous antibiotic was given for presumed Pneumocystis carinii pneumonia. A sputum sample was sent to the laboratory, which confirmed Pneumocystis carinii (now named Pneumocystis jirovecii). Despite intensive care, the patient''s pneumonia progressed and he died a few days later.

1. What major risk factor did this patient have for acquiring HIV infection? (10 marks)', 'The major risk factor was intravenous (injecting) drug use. J.B. injected heroin; drug users commonly share needles, syringes and other injecting equipment (spoons, filters, water). Traces of blood from an infected user remain in the needle and syringe and are injected directly into the bloodstream of the next user, a very efficient route of HIV transmission. Injecting drug users also often have other risks - unsafe sex while intoxicated, exchange of sex for drugs or money - and are at high risk of other blood-borne viruses such as hepatitis B and C, which is why the doctor also requested an HBV test.', null, '[{"point": "Intravenous (injecting) drug use - heroin - with sharing of needles/ syringes/ equipment contaminated with infected blood", "marks": 6}, {"point": "Explanation: direct inoculation of blood into the bloodstream, very efficient route; drug users also have more unsafe sex/ sex work and other blood-borne infections (HBV, HCV - hence the HBV test)", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mlt2010-case1', 1, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY ONE
Mr James Bond (J.B.), a 28-year-old businessman, visited the emergency department of JDWNRH complaining of difficulty in breathing and chills. The patient had a history of intravenous heroin abuse, with an admission to the same hospital three years earlier because of a drug overdose. The doctor advised HIV and HBV tests, and J.B. tested positive for anti-HIV antibody by ELISA. The sample was further subjected to PCR for viral RNA load and to a CD4+ count. The viral RNA was 15,000 copies/mL and the CD4+ cell count was 800-1500/mm3. There was no evidence of opportunistic infection at that time.
The patient was then given HIV medications (two nucleoside reverse transcriptase inhibitors and one viral protease inhibitor) and became steady within a few months. The CD4+ count remained about 800/mm3 and the viral load was less than 100 copies/mL. However, over the next 5 years his CD4+ T cell count gradually declined to 300/mm3 although he had taken his medication regularly. His medication was changed to different reverse transcriptase inhibitors three times, and to a different protease inhibitor once, in an attempt to stop the decline in his CD4+ count. He felt well and worked regularly.
Six years after the initial diagnosis, J.B. began to lose weight. At a clinic visit he complained of a sore throat and had white plaque lesions in his mouth. The CD4 count was 64/mm3 and the viral load was more than 500,000 copies/mL.
He was then admitted to hospital with shallow respiration at 40 breaths per minute and high fever (39 C). He had lost 10 kg of weight since his last visit. A chest radiograph showed a diffuse pneumonia. Intravenous antibiotic was given for presumed Pneumocystis carinii pneumonia. A sputum sample was sent to the laboratory, which confirmed Pneumocystis carinii (now named Pneumocystis jirovecii). Despite intensive care, the patient''s pneumonia progressed and he died a few days later.

2. What are the other risk factors for HIV infection? (10 marks)', 'Other risk factors for HIV infection:
1. Sexual transmission (the commonest route worldwide): unprotected vaginal or anal intercourse with an infected person; multiple sexual partners; commercial sex workers and their clients; men who have sex with men; having other sexually transmitted infections, especially those causing genital ulcers, which increase the risk; and partners of people with HIV whose infection is not controlled by treatment.
2. Blood and blood products: transfusion of unscreened blood or clotting factors, organ or tissue transplants from infected donors; use of unsterilised needles, syringes or instruments for injections, tattooing, ear and body piercing, or sharing razors; occupational exposure of health workers through needlestick and sharps injuries or splashes.
3. Mother-to-child (vertical) transmission: from an infected mother to her baby during pregnancy, at delivery or through breastfeeding, especially when the mother is not on antiretroviral therapy.
Social factors such as poverty, migration, lack of awareness, stigma and alcohol and drug use increase risky behaviour.', null, '[{"point": "Sexual: unprotected vaginal/ anal sex with an infected person, multiple partners, sex work and clients, men who have sex with men, presence of other STIs (ulcers)", "marks": 4}, {"point": "Blood: transfusion of unscreened blood/ products, organ/ tissue transplant, unsterile needles, injections, tattooing, piercing, shaving blades; needlestick injuries in health workers", "marks": 3}, {"point": "Mother-to-child transmission: during pregnancy, delivery and breastfeeding (without prophylaxis/ ART)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mlt2010-case1', 2, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY ONE
Mr James Bond (J.B.), a 28-year-old businessman, visited the emergency department of JDWNRH complaining of difficulty in breathing and chills. The patient had a history of intravenous heroin abuse, with an admission to the same hospital three years earlier because of a drug overdose. The doctor advised HIV and HBV tests, and J.B. tested positive for anti-HIV antibody by ELISA. The sample was further subjected to PCR for viral RNA load and to a CD4+ count. The viral RNA was 15,000 copies/mL and the CD4+ cell count was 800-1500/mm3. There was no evidence of opportunistic infection at that time.
The patient was then given HIV medications (two nucleoside reverse transcriptase inhibitors and one viral protease inhibitor) and became steady within a few months. The CD4+ count remained about 800/mm3 and the viral load was less than 100 copies/mL. However, over the next 5 years his CD4+ T cell count gradually declined to 300/mm3 although he had taken his medication regularly. His medication was changed to different reverse transcriptase inhibitors three times, and to a different protease inhibitor once, in an attempt to stop the decline in his CD4+ count. He felt well and worked regularly.
Six years after the initial diagnosis, J.B. began to lose weight. At a clinic visit he complained of a sore throat and had white plaque lesions in his mouth. The CD4 count was 64/mm3 and the viral load was more than 500,000 copies/mL.
He was then admitted to hospital with shallow respiration at 40 breaths per minute and high fever (39 C). He had lost 10 kg of weight since his last visit. A chest radiograph showed a diffuse pneumonia. Intravenous antibiotic was given for presumed Pneumocystis carinii pneumonia. A sputum sample was sent to the laboratory, which confirmed Pneumocystis carinii (now named Pneumocystis jirovecii). Despite intensive care, the patient''s pneumonia progressed and he died a few days later.

3. What caused the gradual decline in the CD4+ T cell count? (10 marks)', 'The gradual fall in CD4+ T cells, from about 800 to 300/mm3 over five years, was caused by continuing HIV activity that the treatment did not fully control:
1. Persistent and resistant virus: antiretroviral drugs suppress replication but cannot remove the virus from latent reservoirs (resting memory CD4 cells, lymph nodes, gut lymphoid tissue, brain). Low-level replication continued, and HIV''s error-prone reverse transcriptase produced mutants resistant to the drugs; resistant virus slowly gained ground (the repeated drug changes suggest the doctors suspected this). Poor absorption, drug interactions or side effects may also have lowered effective drug levels.
2. Destruction of CD4 cells: HIV infects CD4+ T cells through the CD4 receptor and CCR5/CXCR4 co-receptors and kills them directly (viral budding, cytopathic effect, syncytia, apoptosis and pyroptosis); infected cells are also destroyed by cytotoxic T cells and antibody-dependent cytotoxicity.
3. Chronic immune activation: ongoing infection keeps the immune system activated, leading to exhaustion and death of uninfected bystander CD4 cells.
4. Reduced production: damage to lymphoid tissue and the thymus reduces the renewal of CD4 cells.
When the destruction of CD4 cells exceeds their production, the count declines steadily even though the patient feels well.', null, '[{"point": "Continued (low-level) HIV replication despite therapy - virus persists in reservoirs (latently infected memory T cells, lymphoid tissue, brain) and emerging drug-resistant virus/ incomplete suppression", "marks": 4}, {"point": "Mechanisms of CD4 loss: direct killing of infected CD4 cells (cytopathic effect, apoptosis/ pyroptosis), killing by cytotoxic T cells, chronic immune activation and exhaustion, damage to lymphoid tissue and thymus reducing production", "marks": 4}, {"point": "Other factors: poor drug absorption/ interactions, toxicity; CD4 cells destroyed faster than replaced", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mlt2010-case1', 3, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY ONE
Mr James Bond (J.B.), a 28-year-old businessman, visited the emergency department of JDWNRH complaining of difficulty in breathing and chills. The patient had a history of intravenous heroin abuse, with an admission to the same hospital three years earlier because of a drug overdose. The doctor advised HIV and HBV tests, and J.B. tested positive for anti-HIV antibody by ELISA. The sample was further subjected to PCR for viral RNA load and to a CD4+ count. The viral RNA was 15,000 copies/mL and the CD4+ cell count was 800-1500/mm3. There was no evidence of opportunistic infection at that time.
The patient was then given HIV medications (two nucleoside reverse transcriptase inhibitors and one viral protease inhibitor) and became steady within a few months. The CD4+ count remained about 800/mm3 and the viral load was less than 100 copies/mL. However, over the next 5 years his CD4+ T cell count gradually declined to 300/mm3 although he had taken his medication regularly. His medication was changed to different reverse transcriptase inhibitors three times, and to a different protease inhibitor once, in an attempt to stop the decline in his CD4+ count. He felt well and worked regularly.
Six years after the initial diagnosis, J.B. began to lose weight. At a clinic visit he complained of a sore throat and had white plaque lesions in his mouth. The CD4 count was 64/mm3 and the viral load was more than 500,000 copies/mL.
He was then admitted to hospital with shallow respiration at 40 breaths per minute and high fever (39 C). He had lost 10 kg of weight since his last visit. A chest radiograph showed a diffuse pneumonia. Intravenous antibiotic was given for presumed Pneumocystis carinii pneumonia. A sputum sample was sent to the laboratory, which confirmed Pneumocystis carinii (now named Pneumocystis jirovecii). Despite intensive care, the patient''s pneumonia progressed and he died a few days later.

4. What is the likely reason that the anti-HIV drugs given to this patient became ineffective after some time? (10 marks)', 'The most likely reason is the development of drug resistance. HIV replicates very rapidly (billions of new virions a day) and its reverse transcriptase has no proofreading activity, so it makes many copying errors; every possible single mutation arises every day. When drugs do not suppress replication completely, mutant viruses with changes in the reverse transcriptase or protease genes that reduce drug binding are selected and gradually become the dominant population. Because drugs within the same class share binding sites, resistance to one often gives cross-resistance to others (multi-class or multi-drug resistance), which explains why switching to different reverse transcriptase and protease inhibitors did not help. Low drug levels from missed doses, poor absorption or drug interactions favour this process. The result was virological failure: the viral load rose to over 500,000 copies/mL and the CD4 count fell to 64/mm3, with oral candidiasis (white plaques) and weight loss - progression to AIDS. Resistance testing (genotyping) would guide the choice of a new regimen.', null, '[{"point": "Development of drug resistance: HIV reverse transcriptase is error-prone (no proofreading) and replication is rapid -> many mutations; under drug pressure, resistant mutants (RT and protease mutations) are selected and become dominant", "marks": 6}, {"point": "Cross-resistance between drugs of the same class (switching to other RT/ protease inhibitors did not help); incomplete suppression, adherence lapses or low drug levels encourage resistance; result - viral load rose (>500,000), CD4 fell to 64, AIDS", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mlt2010-case1', 4, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY ONE
Mr James Bond (J.B.), a 28-year-old businessman, visited the emergency department of JDWNRH complaining of difficulty in breathing and chills. The patient had a history of intravenous heroin abuse, with an admission to the same hospital three years earlier because of a drug overdose. The doctor advised HIV and HBV tests, and J.B. tested positive for anti-HIV antibody by ELISA. The sample was further subjected to PCR for viral RNA load and to a CD4+ count. The viral RNA was 15,000 copies/mL and the CD4+ cell count was 800-1500/mm3. There was no evidence of opportunistic infection at that time.
The patient was then given HIV medications (two nucleoside reverse transcriptase inhibitors and one viral protease inhibitor) and became steady within a few months. The CD4+ count remained about 800/mm3 and the viral load was less than 100 copies/mL. However, over the next 5 years his CD4+ T cell count gradually declined to 300/mm3 although he had taken his medication regularly. His medication was changed to different reverse transcriptase inhibitors three times, and to a different protease inhibitor once, in an attempt to stop the decline in his CD4+ count. He felt well and worked regularly.
Six years after the initial diagnosis, J.B. began to lose weight. At a clinic visit he complained of a sore throat and had white plaque lesions in his mouth. The CD4 count was 64/mm3 and the viral load was more than 500,000 copies/mL.
He was then admitted to hospital with shallow respiration at 40 breaths per minute and high fever (39 C). He had lost 10 kg of weight since his last visit. A chest radiograph showed a diffuse pneumonia. Intravenous antibiotic was given for presumed Pneumocystis carinii pneumonia. A sputum sample was sent to the laboratory, which confirmed Pneumocystis carinii (now named Pneumocystis jirovecii). Despite intensive care, the patient''s pneumonia progressed and he died a few days later.

5. Why are AIDS patients at high risk of developing opportunistic infections such as Pneumocystis pneumonia? (10 marks)', 'CD4+ T helper cells are the central coordinators of the immune system: they activate macrophages to kill the organisms they have engulfed, help cytotoxic T cells to destroy infected cells and help B cells to produce antibodies. HIV infects and destroys CD4+ cells, so in AIDS (CD4 below 200/mm3, here 64/mm3) cell-mediated immunity collapses and antibody responses are poor.
Opportunistic organisms are microbes that are normally harmless or kept latent by a healthy immune system - Pneumocystis jirovecii, Candida, Mycobacterium tuberculosis, Toxoplasma, cytomegalovirus, Cryptococcus. Pneumocystis is widespread; most people are exposed in childhood and the organism is controlled by CD4 cells and alveolar macrophages. When CD4 cells fall below about 200/mm3, the fungus multiplies in the alveoli, filling them with foamy exudate and causing a diffuse interstitial pneumonia with fever, breathlessness, rapid shallow breathing and hypoxia, as in J.B. That is why people with HIV and a CD4 count below 200/mm3 are given co-trimoxazole prophylaxis, and why early diagnosis and effective antiretroviral therapy to restore CD4 counts are essential.', null, '[{"point": "CD4+ helper T cells are the coordinators of the immune response; HIV destroys them -> loss of cell-mediated immunity (activation of macrophages, cytotoxic T cells) and of help for B-cell antibody responses", "marks": 5}, {"point": "Below about 200 CD4/mm3 the body cannot control organisms that are normally harmless or latent (Pneumocystis jirovecii, Candida, TB, Toxoplasma, CMV, Cryptococcus); P. jirovecii is common in the environment/ latent in lungs and causes PCP when CD4 < 200; prophylaxis (co-trimoxazole) recommended", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mlt2010-case1', 5, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'C1Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C1Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY TWO
Ms Deki Wangmo, a 16-year-old student, visited Dechencholing BHU complaining of fever with chest pain radiating towards the right shoulder. She had a history of high fever for the past two days. On examination her blood pressure was 120/80 mmHg, pulse 82 beats/minute and temperature 98 F. She was given two tablets of paracetamol stat and admitted to the BHU for observation. One hour later her blood pressure was 130/100 mmHg and temperature 98 F. She was then referred to JDWNRH and examined by a physician. She had high fever with myalgia and projectile vomiting. The physician suspected bacterial meningitis and decided to do a lumbar puncture (LP) for detailed laboratory investigation and confirmation, and to wait for the laboratory results before starting the correct treatment.
After 48 hours, the patient developed neck rigidity and the physician wanted to know the culture and antibiotic susceptibility test results. The culture result was reported negative, but the physician refused to believe it.

1. List four common bacterial pathogens you would expect to isolate from the CSF of this patient. (8 marks)', 'Common bacterial causes of meningitis in an adolescent:
1. Neisseria meningitidis (meningococcus) - Gram-negative diplococci.
2. Streptococcus pneumoniae (pneumococcus) - Gram-positive diplococci.
3. Haemophilus influenzae type b - small Gram-negative coccobacilli (less common now with Hib vaccination).
4. Staphylococcus aureus or Listeria monocytogenes (also accepted: group B streptococcus and Escherichia coli, mainly in newborns, and Mycobacterium tuberculosis in tuberculous meningitis).', null, '[{"point": "Any four, 2 marks each: Neisseria meningitidis; Streptococcus pneumoniae; Haemophilus influenzae (type b); Listeria monocytogenes / Streptococcus agalactiae (group B) / Escherichia coli / Staphylococcus aureus / Mycobacterium tuberculosis (TB meningitis) accepted", "marks": 8}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mlt2010-case2', 1, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY TWO
Ms Deki Wangmo, a 16-year-old student, visited Dechencholing BHU complaining of fever with chest pain radiating towards the right shoulder. She had a history of high fever for the past two days. On examination her blood pressure was 120/80 mmHg, pulse 82 beats/minute and temperature 98 F. She was given two tablets of paracetamol stat and admitted to the BHU for observation. One hour later her blood pressure was 130/100 mmHg and temperature 98 F. She was then referred to JDWNRH and examined by a physician. She had high fever with myalgia and projectile vomiting. The physician suspected bacterial meningitis and decided to do a lumbar puncture (LP) for detailed laboratory investigation and confirmation, and to wait for the laboratory results before starting the correct treatment.
After 48 hours, the patient developed neck rigidity and the physician wanted to know the culture and antibiotic susceptibility test results. The culture result was reported negative, but the physician refused to believe it.

2. Prepare a flow chart showing the activities or tests that you would undertake to identify pathogenic bacteria from the CSF sample of this patient. (12 marks)', 'Flow chart for CSF bacteriology:
1. Collection: CSF collected aseptically by lumbar puncture into 3 sterile labelled tubes (biochemistry, microbiology, cell count) -> transported to the laboratory immediately at room temperature (never refrigerated, as meningococci and Haemophilus die in the cold) -> processed as an emergency.
2. Macroscopic examination: note appearance - clear, turbid, purulent, blood-stained or xanthochromic.
3. Cell count and differential: count white cells in a counting chamber on uncentrifuged CSF; a high count with mainly neutrophils suggests bacterial meningitis.
4. Centrifuge the CSF (e.g. 3000 rpm, 10-15 min); use the supernatant for biochemistry (glucose - low, below about 40% of blood glucose; protein - raised) and antigen tests, and the deposit for microscopy and culture.
5. Microscopy of the deposit: Gram stain (Gram-negative diplococci = N. meningitidis; Gram-positive lanceolate diplococci = S. pneumoniae; Gram-negative coccobacilli = H. influenzae); ZN stain for AFB and India ink for Cryptococcus if indicated.
6. Rapid tests: latex agglutination for antigens of N. meningitidis, S. pneumoniae, H. influenzae type b and group B streptococcus; PCR where available.
7. Culture: inoculate the deposit on blood agar and chocolate agar (incubated at 35-37 C in 5-10% CO2) and MacConkey agar, plus an enrichment broth; examine at 18-24 h and 48 h.
8. Identification of colonies: colony appearance, Gram stain, catalase and oxidase tests; S. pneumoniae - alpha-haemolysis, optochin sensitivity, bile solubility; N. meningitidis - oxidase positive, glucose and maltose utilisation; H. influenzae - growth only on chocolate agar, needs X and V factors (satellitism); serogrouping by agglutination.
9. Antibiotic susceptibility testing: disc diffusion or MIC (e.g. penicillin, ceftriaxone, chloramphenicol) by CLSI/ EUCAST methods.
10. Report results to the physician at each stage (critical values immediately).', null, '[{"point": "Collection and transport: aseptic LP, 3 sterile tubes, sent immediately at room/ body temperature (never refrigerated), processed urgently; macroscopic appearance (turbid/ clear/ blood)", "marks": 2}, {"point": "Centrifuge; cell count and differential (neutrophils), biochemistry (glucose low vs blood glucose, protein high); Gram stain of deposit (and ZN/ India ink if indicated); rapid antigen tests (latex agglutination) or PCR", "marks": 4}, {"point": "Culture: blood agar and chocolate agar in 5-10% CO2 at 35-37 C, MacConkey agar (and broth); examine at 18-24 and 48 h", "marks": 3}, {"point": "Identification and AST: colony morphology, Gram stain, catalase, oxidase, optochin/ bile solubility (pneumococcus), X and V factors (Haemophilus), sugar utilisation (Neisseria), serotyping/ latex; antibiotic susceptibility (disc diffusion/ MIC); report", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mlt2010-case2', 2, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 7.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY TWO
Ms Deki Wangmo, a 16-year-old student, visited Dechencholing BHU complaining of fever with chest pain radiating towards the right shoulder. She had a history of high fever for the past two days. On examination her blood pressure was 120/80 mmHg, pulse 82 beats/minute and temperature 98 F. She was given two tablets of paracetamol stat and admitted to the BHU for observation. One hour later her blood pressure was 130/100 mmHg and temperature 98 F. She was then referred to JDWNRH and examined by a physician. She had high fever with myalgia and projectile vomiting. The physician suspected bacterial meningitis and decided to do a lumbar puncture (LP) for detailed laboratory investigation and confirmation, and to wait for the laboratory results before starting the correct treatment.
After 48 hours, the patient developed neck rigidity and the physician wanted to know the culture and antibiotic susceptibility test results. The culture result was reported negative, but the physician refused to believe it.

3. Which test results would you communicate to the physician immediately to help them decide on initial treatment, and why? (10 marks)', 'The results that should be telephoned to the physician immediately, as critical results, are:
1. The CSF appearance (turbid or purulent).
2. The white cell count and differential count (a high count with mainly neutrophils points to bacterial meningitis; lymphocytes suggest viral or tuberculous meningitis).
3. The Gram stain result (e.g. Gram-negative intracellular diplococci suggesting N. meningitidis, or Gram-positive diplococci suggesting S. pneumoniae).
4. CSF glucose (low) and protein (high) compared with blood glucose.
5. The rapid antigen (latex agglutination) or PCR result, if done.
Why: bacterial meningitis is a medical emergency; every hour of delay in starting antibiotics increases the risk of death, deafness and brain damage. Culture and susceptibility results take 24-72 hours. The early results confirm that the meningitis is bacterial and indicate the probable organism, so the physician can start appropriate empirical antibiotics at once (for example a third-generation cephalosporin such as ceftriaxone), add other drugs if needed, and adjust treatment later when culture and susceptibility results arrive. A meningococcal result also needs immediate public health action - chemoprophylaxis for close contacts and notification. (In practice the physician should not wait for laboratory results to start treatment once samples are taken.)', null, '[{"point": "Results to phone at once (critical values): CSF appearance, white cell count and differential (neutrophils), Gram stain findings, glucose (low) and protein (high), rapid antigen/ latex result", "marks": 6}, {"point": "Why: bacterial meningitis is a medical emergency - delay in antibiotics increases death and brain damage; culture takes 24-72 h; the Gram stain/ antigen result identifies the likely organism and lets the physician start the right empirical antibiotics (e.g. ceftriaxone) at once and distinguish bacterial from viral/ TB meningitis; also public health (meningococcal - contacts need prophylaxis)", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mlt2010-case2', 3, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY TWO
Ms Deki Wangmo, a 16-year-old student, visited Dechencholing BHU complaining of fever with chest pain radiating towards the right shoulder. She had a history of high fever for the past two days. On examination her blood pressure was 120/80 mmHg, pulse 82 beats/minute and temperature 98 F. She was given two tablets of paracetamol stat and admitted to the BHU for observation. One hour later her blood pressure was 130/100 mmHg and temperature 98 F. She was then referred to JDWNRH and examined by a physician. She had high fever with myalgia and projectile vomiting. The physician suspected bacterial meningitis and decided to do a lumbar puncture (LP) for detailed laboratory investigation and confirmation, and to wait for the laboratory results before starting the correct treatment.
After 48 hours, the patient developed neck rigidity and the physician wanted to know the culture and antibiotic susceptibility test results. The culture result was reported negative, but the physician refused to believe it.

4. (i) Which laboratory test results would you use to correlate with and verify the culture reported negative? (5 marks) (ii) List possible errors or causes in the laboratory procedures that could have led to a false-negative culture. (5 marks) (10 marks)', '(i) To verify the negative culture I would correlate it with: the CSF white cell count and differential (many neutrophils), the Gram stain of the deposit (bacteria seen), the CSF glucose (low) and protein (high), and the results of rapid antigen tests (latex agglutination) or PCR, which can be positive even when the organisms are dead; also a blood culture taken at the same time and the clinical findings (fever, vomiting, neck rigidity). If these show bacterial meningitis, the negative culture is a false negative.
(ii) Possible causes of a false-negative culture:
1. Antibiotics given before the lumbar puncture (partially treated meningitis).
2. Delay in transport or processing, or the CSF was refrigerated - N. meningitidis and H. influenzae are fragile and die quickly in the cold.
3. Too small a volume of CSF, or the specimen was not centrifuged before culture.
4. Wrong media or conditions: no chocolate agar (H. influenzae needs X and V factors), incubation without CO2, wrong temperature, poor-quality or expired media.
5. Plates read too early or discarded before 48 hours; colonies missed or overgrown by contaminants.
6. Clerical errors - mislabelled samples or wrong report.', null, '[{"point": "(i) Correlate with: CSF cell count and differential (raised neutrophils), Gram stain (organisms seen), glucose low/ protein high, latex antigen test or PCR, blood culture; clinical picture (neck rigidity) - if these indicate bacterial meningitis, the negative culture is likely false", "marks": 5}, {"point": "(ii) Causes: antibiotics given before LP (prior treatment); delay in transport/ processing, CSF refrigerated (fastidious N. meningitidis, H. influenzae die); too small a volume/ not centrifuged; wrong media (no chocolate agar/ X and V factors), no CO2, wrong temperature, plates read too early/ discarded early; expired or poor-quality media, contamination overgrowth; labelling/ clerical errors", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mlt2010-case2', 4, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY TWO
Ms Deki Wangmo, a 16-year-old student, visited Dechencholing BHU complaining of fever with chest pain radiating towards the right shoulder. She had a history of high fever for the past two days. On examination her blood pressure was 120/80 mmHg, pulse 82 beats/minute and temperature 98 F. She was given two tablets of paracetamol stat and admitted to the BHU for observation. One hour later her blood pressure was 130/100 mmHg and temperature 98 F. She was then referred to JDWNRH and examined by a physician. She had high fever with myalgia and projectile vomiting. The physician suspected bacterial meningitis and decided to do a lumbar puncture (LP) for detailed laboratory investigation and confirmation, and to wait for the laboratory results before starting the correct treatment.
After 48 hours, the patient developed neck rigidity and the physician wanted to know the culture and antibiotic susceptibility test results. The culture result was reported negative, but the physician refused to believe it.

5. List five viral pathogens that cause encephalitis. (10 marks)', 'Five viruses that cause encephalitis:
1. Herpes simplex virus (HSV-1; HSV-2 in newborns) - the commonest cause of sporadic severe encephalitis.
2. Japanese encephalitis virus - a mosquito-borne flavivirus important in South and South-East Asia.
3. Rabies virus.
4. Enteroviruses (enterovirus 71, coxsackieviruses, echoviruses, poliovirus).
5. Varicella-zoster virus.
(Also accepted: measles virus, mumps virus, cytomegalovirus, Epstein-Barr virus, HIV, West Nile virus, dengue virus, Nipah virus, tick-borne encephalitis virus.)', null, '[{"point": "Any five, 2 marks each: herpes simplex virus (HSV-1, HSV-2); Japanese encephalitis virus; rabies virus; enteroviruses (e.g. enterovirus 71, coxsackie, echo, poliovirus); varicella-zoster virus; measles virus (SSPE); mumps virus; cytomegalovirus; Epstein-Barr virus; HIV; West Nile virus; dengue virus; Nipah virus; tick-borne encephalitis virus", "marks": 10}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mlt2010-case2', 5, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'C2Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C2Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'According to WHO, anaemia in children aged 6-59 months is a haemoglobin concentration below', null, 'WHO cut-offs: children 6-59 months and pregnant women below 11.0 g/dL; children 5-11 years 11.5; non-pregnant women 12.0; men 13.0 g/dL.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '10.0 g/dL', false, 1), ('B', '13.0 g/dL', false, 2), ('C', '12.0 g/dL', false, 3), ('D', '11.0 g/dL', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Red blood cell casts in a urine sediment indicate bleeding from the', null, 'Casts form in the renal tubules; red cells that leak through damaged glomeruli are trapped in them, so red-cell casts point to glomerular disease. Bleeding from the bladder or urethra gives red cells without casts.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Prostate', false, 1), ('B', 'Glomeruli (e.g. glomerulonephritis)', true, 2), ('C', 'Urinary bladder', false, 3), ('D', 'Urethra', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Papanicolaou (Pap) stain is used mainly for', null, 'The Pap stain (haematoxylin with OG-6 and EA counterstains) shows nuclear detail and cytoplasmic maturation in cervical and other cytology smears.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Capsules of Cryptococcus in CSF', false, 1), ('B', 'Cytology smears, to detect abnormal and malignant cells', true, 2), ('C', 'Malaria parasites in blood films', false, 3), ('D', 'Acid-fast bacilli in sputum', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Paraffin wax used for routine embedding of tissues has a melting point of about', null, 'Routine histology paraffin melts at about 56-58 C; the wax bath is kept a few degrees above its melting point to avoid overheating the tissue.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '56-58 C', true, 1), ('B', '80-85 C', false, 2), ('C', '100 C', false, 3), ('D', '37 C', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The mean cell volume (MCV) is calculated from', null, 'MCV (fL) = haematocrit (L/L) / red cell count (x10^12/L) x 1000; Hb/RBC gives MCH and Hb/Hct gives MCHC.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Haematocrit divided by the red cell count', true, 1), ('B', 'Haemoglobin divided by the red cell count', false, 2), ('C', 'Haemoglobin divided by the haematocrit', false, 3), ('D', 'Red cell count divided by the haematocrit', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Ketone bodies in urine are detected with', null, 'Acetoacetate (and acetone) give a purple colour with sodium nitroprusside in alkali; Benedict''s detects reducing sugars, sulphosalicylic acid protein and Ehrlich''s reagent urobilinogen.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'N6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Sulphosalicylic acid', false, 1), ('B', 'Benedict''s reagent', false, 2), ('C', 'Ehrlich''s reagent', false, 3), ('D', 'Sodium nitroprusside (Rothera''s test or reagent strip)', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Fresh frozen plasma is the blood component of choice to replace', null, 'FFP contains all the plasma clotting factors and is used for bleeding with multiple factor deficiencies (e.g. liver disease, DIC, warfarin reversal when concentrates are unavailable).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'N7', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'White cells', false, 1), ('B', 'Platelets', false, 2), ('C', 'Coagulation factors', true, 3), ('D', 'Red cells', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Trophozoites of Entamoeba histolytica that contain ingested red blood cells in a fresh stool specimen indicate', null, 'Erythrophagocytic trophozoites are characteristic of invasive E. histolytica; the commensal E. dispar and E. coli do not ingest red cells.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'N8', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Bacillary dysentery', false, 1), ('B', 'Harmless carriage of a commensal amoeba', false, 2), ('C', 'Giardiasis', false, 3), ('D', 'Invasive intestinal amoebiasis (amoebic dysentery)', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Antibodies are produced by', null, 'Activated B lymphocytes differentiate into plasma cells, which secrete antibodies (immunoglobulins); T helper cells help B cells but do not make antibody.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'N9', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Neutrophils', false, 1), ('B', 'Macrophages', false, 2), ('C', 'Plasma cells derived from B lymphocytes', true, 3), ('D', 'T helper cells', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N9';
commit;

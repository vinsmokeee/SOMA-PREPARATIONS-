-- ME Paper III (Technical, Pharmacy): BCSE 2023, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'pharmacy', 'Pharmacy' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'pharmacy') is null then raise exception 'unknown specialisation pharmacy'; end if; end $$;
delete from public.paper_blueprint_sections where paper_id = (select id from public.exam_papers where code = 'me-technical-3') and subject_group_id is not distinct from null and specialisation_id is not distinct from (select id from public.specialisations where code = 'pharmacy');
insert into public.paper_blueprint_sections (paper_id, subject_group_id, specialisation_id, topic_slug, sort_order, title, question_type, question_count, marks_each, answer_any, source) values ((select id from public.exam_papers where code = 'me-technical-3'), null, (select id from public.specialisations where code = 'pharmacy'), null, 1, 'Section A Part I: Multiple choice questions', 'mcq', 30, 1, null, 'BCSE 2023 Main Examination, Technical Paper III, Pharmacy');
insert into public.paper_blueprint_sections (paper_id, subject_group_id, specialisation_id, topic_slug, sort_order, title, question_type, question_count, marks_each, answer_any, source) values ((select id from public.exam_papers where code = 'me-technical-3'), null, (select id from public.specialisations where code = 'pharmacy'), null, 2, 'Section A Part II: Short answer questions', 'short_answer', 4, 5, null, 'BCSE 2023 Main Examination, Technical Paper III, Pharmacy');
insert into public.paper_blueprint_sections (paper_id, subject_group_id, specialisation_id, topic_slug, sort_order, title, question_type, question_count, marks_each, answer_any, source) values ((select id from public.exam_papers where code = 'me-technical-3'), null, (select id from public.specialisations where code = 'pharmacy'), null, 3, 'Section B: Case study (answer either Case I or Case II)', 'passage', 2, 50, 1, 'BCSE 2023 Main Examination, Technical Paper III, Pharmacy');
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Select an antibiotic which possess activity against an anerobic pathogen from the following.', null, 'Metronidazole is active against obligate anaerobes (e.g. Bacteroides, Clostridioides) and protozoa.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Pharmacy", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Trimethoprim + sulfamethoxazole', false, 1), ('B', 'Ceftriaxone', false, 2), ('C', 'Metronidazole', true, 3), ('D', 'Phenoxymethylpenicillin', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following vitamin is considered water insoluble vitamin?', null, 'Vitamins A, D, E and K are fat-soluble (water-insoluble); B complex and C are water-soluble.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Pharmacy", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Vitamin C', false, 1), ('B', 'Vitamin B complex', false, 2), ('C', 'Vitamin E', true, 3), ('D', 'All of the above', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is considered as the universal antidote?', null, 'Activated charcoal adsorbs most ingested poisons in the gut and is traditionally called the ''universal antidote''.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Pharmacy", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'N-acetylcysteine', false, 1), ('B', 'Flumazenil', false, 2), ('C', 'Atropine', false, 3), ('D', 'Activated charcoal', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Identify the SSRI (selective serotonin reuptake inhibitor) from the following list', null, 'Fluoxetine is an SSRI; venlafaxine is an SNRI, imipramine a tricyclic and lithium a mood stabiliser.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Pharmacy", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Fluoxetine', true, 1), ('B', 'Lithium', false, 2), ('C', 'Imipramine', false, 3), ('D', 'Venlafaxtine', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following anti-parkinson agent is recommended to be used for the treatment of hyperprolactinemia?', null, 'Bromocriptine, a dopamine D2 agonist, suppresses prolactin release from the pituitary.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Pharmacy", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Levodopa', false, 1), ('B', 'Amantadine', false, 2), ('C', 'Selegeline', false, 3), ('D', 'Bromocriptine', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Clonidine is ____________, which causes reduction in HR, BP and renal vascular resistance.', null, 'Clonidine stimulates central alpha-2 receptors and lowers sympathetic outflow, heart rate and blood pressure.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Pharmacy", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Alpha 2 agonist', true, 1), ('B', 'Alpha 2 antagonist', false, 2), ('C', 'Alpha 1 antagonist', false, 3), ('D', 'Alpha 1 agonist', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following adverse effect of chlorpromazine and phenothiazine is explained by their dopaminergic action?', null, 'D2 blockade in the nigrostriatal pathway causes extrapyramidal effects; dry mouth and constipation are anticholinergic.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Pharmacy", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Eruptions', false, 1), ('B', 'Extrapyramidal syndrome', true, 2), ('C', 'Dry mouth', false, 3), ('D', 'Constipation', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Adding adrenaline to lidocaine solution for a subcutaneous administration can prolong the duration of local anesthesia by', null, 'Adrenaline constricts local vessels, slowing removal of lidocaine from the site and reducing systemic toxicity.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Pharmacy", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'causing precipitation of lidocaine.', false, 1), ('B', 'inducing local vasoconstriction.', true, 2), ('C', 'changing the pH of the solution.', false, 3), ('D', 'decreasing permeability of the vascular epithelium.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '_________________is an agent used in preventing the withdrawal symptoms and reducing the cravings without inducing euphoria and sleep.', null, 'Buprenorphine, a partial mu-opioid agonist, prevents withdrawal and reduces craving with a ceiling on euphoria and sedation.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Pharmacy", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Chlorpromazine', false, 1), ('B', 'Haloperidol', false, 2), ('C', 'Diazepam', false, 3), ('D', 'Buprenorphine', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which group of antibiotics has the nephrotoxic property in normal renal function?', null, 'Aminoglycosides accumulate in proximal tubular cells and are nephrotoxic even when renal function is normal.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Pharmacy", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Beta-lactams', false, 1), ('B', 'Quinolones', false, 2), ('C', 'Aminoglycoside', true, 3), ('D', 'Macrolides', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A diuretic agent which inhibits carbonic anhydrase enzyme in the proximal tubular epithelial cell:', null, 'Acetazolamide inhibits carbonic anhydrase in the proximal tubule, reducing bicarbonate reabsorption.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Pharmacy", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Hydrochlorothiazide', false, 1), ('B', 'Amiloride', false, 2), ('C', 'Acetazolamide', true, 3), ('D', 'Furosemide', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which antibiotic results in the formation of crystalluria?', null, 'Sulfonamides such as sulfamethoxazole are poorly soluble in acidic urine and can crystallise; good hydration prevents it.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Pharmacy", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Sulfamethoxazole', true, 1), ('B', 'Metronidazole', false, 2), ('C', 'Nitrofurantoin', false, 3), ('D', 'Ceftriaxone', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Among the following ARV (anti-retroviral) agents, select an agent which induces renal impairment.', null, 'Tenofovir disoproxil causes proximal tubular dysfunction (Fanconi-like) and reduced renal function; monitor creatinine.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Pharmacy", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Efavirenz', false, 1), ('B', 'Tenofovir', true, 2), ('C', 'Dolutegravir', false, 3), ('D', 'Zidovudine', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Identify an agent which doesn’t belong to the category of mucosal protective agents.', null, 'Domperidone is a prokinetic/ antiemetic (D2 antagonist), not a mucosal protective agent.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Pharmacy", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Sucralfate', false, 1), ('B', 'Misoprostol', false, 2), ('C', 'Bismuth subsalicylate', false, 3), ('D', 'Domperidone', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Indicate the peripheral dopa decarboxylase inhibitor from the following.', null, 'Carbidopa blocks peripheral dopa decarboxylase so more levodopa reaches the brain.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Pharmacy", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Clozapine', false, 1), ('B', 'Selegeline', false, 2), ('C', 'Carbidopa', true, 3), ('D', 'Entacapone', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Indicate an agent recommended to be used in the treatment of ADHD (attention deficit hyperactivity disorder).', null, 'Methylphenidate, a CNS stimulant, is first-line drug treatment for ADHD.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Pharmacy", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Clozapine', false, 1), ('B', 'Methylphenidate', true, 2), ('C', 'Amitriptyline', false, 3), ('D', 'Olanzapine', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following statement is INCORRECT concerning the Sod. Valproate?', null, 'Valproate is highly teratogenic (neural tube defects, developmental problems) and is not safe in pregnancy.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Pharmacy", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Considered safe during pregnancy', true, 1), ('B', 'Causes thrombocytopenia and hepatotoxicity', false, 2), ('C', 'Recommended in all forms of seizure', false, 3), ('D', 'Recommended as a prophylaxis and treatment in manic episodes in patient with bipolar disorder unresponsive to lithium', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which antibacterial agent causes “Red man syndrome” if infused rapidly?', null, 'Rapid vancomycin infusion releases histamine causing flushing of the face and upper body (''red man''/ vancomycin flushing syndrome).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Pharmacy", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Amikacin', false, 1), ('B', 'Vancomycin', true, 2), ('C', 'Clindamycin', false, 3), ('D', 'Piperacillin', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Local adverse effect of inhaled corticosteroids is', null, 'Steroid deposited in the mouth and throat causes oral candidiasis and hoarseness; rinse the mouth after use.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Pharmacy", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Cellulitis', false, 1), ('B', 'Maculopapular rash', false, 2), ('C', 'SJS (Steven Johnson syndrome)', false, 3), ('D', 'Oral candidiasis', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following anti-flatulent agent is added in antacid?', null, 'Simethicone lowers the surface tension of gas bubbles so they coalesce and are passed easily.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Pharmacy", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Alginic acid', false, 1), ('B', 'Sucralfate', false, 2), ('C', 'Simethicone', true, 3), ('D', 'Misoprostol', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The most preferred treatment option in infants with the mild diaper dermatitis is', null, 'A barrier such as zinc oxide paste protects the skin from urine and faeces in mild nappy rash.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Pharmacy", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Nystatin paste', false, 1), ('B', 'Clotrimazole ointment', false, 2), ('C', 'Acyclovir ointment', false, 3), ('D', 'Zinc oxide paste', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Alcohol is recommended to be completely avoided while taking metronidazole due to serious adverse effect known as', null, 'Metronidazole inhibits aldehyde dehydrogenase, so alcohol causes flushing, vomiting and palpitations (disulfiram-like).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Pharmacy", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Disulfiram like reaction', true, 1), ('B', 'Serotonergic syndrome', false, 2), ('C', 'Severe hypernatremia', false, 3), ('D', 'Hypertension crisis', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A patient diagnosed with TB and treated with the oral isoniazid developed muscles aches, paresthesia and unsteadiness. Indicate the vitamin recommended to reverse these symptoms.', null, 'Isoniazid causes pyridoxine (B6) deficiency and peripheral neuropathy; pyridoxine prevents and treats it.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Pharmacy", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Vitamin B6', true, 1), ('B', 'Vitamin A', false, 2), ('C', 'Vitamin B1', false, 3), ('D', 'Vitamin K', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A patient advised to take amoxycillin, clarithromycin and pantoprazole. What is the most likely condition considering the combination?', null, 'Amoxicillin + clarithromycin + a proton pump inhibitor is standard triple therapy for H. pylori.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Pharmacy", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Antibiotic associated colitis', false, 1), ('B', 'IBS (irritable bowel syndrome)', false, 2), ('C', 'NSAIDs induced gastritis', false, 3), ('D', 'H. pylori induced gastritis', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Identify the CORRECT mechanism of action of Ondansetron.', null, 'Ondansetron blocks 5-HT3 receptors in the gut and the chemoreceptor trigger zone.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Pharmacy", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'H2 receptor blocker', false, 1), ('B', '5-HT3 receptor blocker', true, 2), ('C', 'Muscarinic receptor blocker', false, 3), ('D', 'Dopamine receptor blocker', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is a proper dietary counseling for patients being treated with the warfarin?', null, 'Keep vitamin K intake steady so the INR stays stable; avoiding all vitamin K is not needed.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Pharmacy", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Avoid all foods containing vitamin K', false, 1), ('B', 'Avoid excessive alcohol intake as it decreases the effectiveness of warfarin', false, 2), ('C', 'Maintain consistent dietary vitamin K intake', true, 3), ('D', 'Maintain current dietary intake because vitamins and supplements interact with warfarin', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Methadone is considered in the treatment programs of narcotic addiction. What is the category of this medicine?', null, 'Methadone is a long-acting synthetic opioid analgesic (mu agonist) used for opioid substitution.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Pharmacy", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Opioid analgesic', true, 1), ('B', 'Benzodiazepines', false, 2), ('C', 'NSAIDs', false, 3), ('D', 'Psychotropic agent', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A 30-year-old man is brought to ER (emergency room) after ingesting a large but unknown quantity of acetaminophen. The use of NAC (N-acetylcysteine) is considered in this patient based on the goal of', null, 'NAC replenishes glutathione, which conjugates and inactivates the toxic metabolite NAPQI.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Pharmacy", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Inactivating a toxic metabolite', true, 1), ('B', 'Increasing drug elimination', false, 2), ('C', 'Decreasing target receptor binding', false, 3), ('D', 'Inhibiting drug absorption', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Explain the mechanism involved in food-drug interaction at the metabolism level. Give one example.', 'At the metabolism level, substances in food change the activity of the enzymes that break drugs down, mainly cytochrome P450 enzymes in the intestinal wall and liver, but also monoamine oxidase and aldehyde dehydrogenase. Enzyme inhibition: the food component binds to or inactivates the enzyme, so less drug is metabolised during first pass and elimination; plasma levels rise and toxicity can occur. Enzyme induction: the food increases the amount of enzyme made, so the drug is cleared faster and its effect falls. Example: grapefruit juice contains furanocoumarins (e.g. bergamottin) that irreversibly inactivate CYP3A4 in the gut wall; drugs with high first-pass metabolism by CYP3A4 such as felodipine, simvastatin or oral midazolam reach much higher blood levels (hypotension, myopathy, excess sedation), and the effect lasts about a day after one glass. Other examples: tyramine in aged cheese is normally destroyed by intestinal MAO, but in patients on MAO inhibitors it enters the blood and causes a hypertensive crisis; charcoal-broiled meat and cruciferous vegetables induce CYP1A2 and lower theophylline levels.', null, '[{"point": "Mechanism: food components inhibit or induce drug-metabolising enzymes (CYP450 in gut wall/ liver, MAO, ALDH), changing drug levels", "marks": 2}, {"point": "Inhibition raises levels/ toxicity; induction lowers levels/ efficacy", "marks": 1}, {"point": "Correct example explained, e.g. grapefruit juice (furanocoumarins) inhibits intestinal CYP3A4 → raised felodipine/ simvastatin levels; or tyramine-rich food with MAOIs; or charcoal-grilled meat inducing CYP1A2 → low theophylline", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Pharmacy", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'S1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'S1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Explain three types of mechanism with examples how bacteria develop resistance against the antibiotics.', '1. Enzymatic inactivation: bacteria produce enzymes that destroy or modify the antibiotic before it reaches its target. Beta-lactamases hydrolyse the beta-lactam ring of penicillins and cephalosporins (e.g. penicillinase of S. aureus, ESBLs in E. coli and Klebsiella, carbapenemases such as NDM and KPC); acetyl-, phospho- and adenylyl-transferases modify aminoglycosides; chloramphenicol acetyltransferase inactivates chloramphenicol. 2. Alteration of the target site: the antibiotic can no longer bind. MRSA carries mecA, which codes for PBP2a with low affinity for beta-lactams; erm genes methylate the 23S ribosomal RNA so macrolides, lincosamides and streptogramin B cannot bind; point mutations in DNA gyrase (gyrA) and topoisomerase IV (parC) cause fluoroquinolone resistance; enterococci change the cell-wall precursor D-Ala-D-Ala to D-Ala-D-Lac (vancomycin resistance). 3. Reduced permeability and active efflux: loss of outer-membrane porins (e.g. OprD in Pseudomonas aeruginosa gives imipenem resistance) keeps the drug out, and efflux pumps (Tet pumps for tetracyclines, NorA and multidrug pumps for quinolones) pump it out faster than it enters. These genes spread by mutation and selection or by horizontal transfer on plasmids, transposons and integrons.', null, '[{"point": "Enzymatic inactivation of the drug, e.g. beta-lactamases/ ESBL/ carbapenemases destroying beta-lactams; aminoglycoside-modifying enzymes", "marks": 2}, {"point": "Alteration of the target, e.g. PBP2a in MRSA (mecA), methylation of 23S rRNA (erm) against macrolides, gyrA/ parC mutations against quinolones", "marks": 1.5}, {"point": "Reduced entry or active efflux, e.g. porin loss in Pseudomonas (imipenem), tetracycline/ quinolone efflux pumps", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Pharmacy", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'S2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'S2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Enlist five objectives of NEML (National Essential Medicines List).', 'The National Essential Medicines List is the list of medicines selected to meet the priority health needs of the population, chosen on public-health relevance, evidence of efficacy and safety and comparative cost-effectiveness (based on the WHO Model List). Its objectives are: (1) to make safe, effective and good-quality essential medicines available and accessible at all times, in adequate amounts and in the right dosage forms, at every level of health facility; (2) to promote rational use of medicines by prescribers, dispensers and patients, working together with standard treatment guidelines; (3) to guide quantification, procurement, storage and distribution, so that the limited health budget is spent on priority medicines and stock management is simpler; (4) to ensure cost-effective, affordable treatment by choosing the best-value medicines; (5) to provide a basis for training of health workers, drug information, quality assurance and regulatory work, and for equitable access across the country (in Bhutan, medicines on the list are supplied free through public health facilities as per national policy).', null, '[{"point": "Ensure availability and access to safe, effective, quality medicines for the priority health needs of the population at all levels of care", "marks": 1}, {"point": "Promote rational prescribing, dispensing and use (guide prescribers; linked with standard treatment guidelines)", "marks": 1}, {"point": "Guide quantification, procurement, supply and stock management of medicines (efficient use of limited funds)", "marks": 1}, {"point": "Ensure cost-effectiveness/ affordability - medicines chosen on evidence of efficacy, safety and cost", "marks": 1}, {"point": "Serve as a basis for training, drug information, quality assurance/ regulation, and equity (each level of facility has its list)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "flag", "issues": ["Uncertain: a fact in this answer could not be confirmed from a reliable source; the subject expert must check it before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Pharmacy", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'S3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'S3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Describe any three methods used in the quality testing of tablets.', '1. Uniformity of weight (weight variation): 20 tablets are weighed individually and their average found; not more than two tablets may deviate from the average by more than the pharmacopoeial percentage (e.g. 10% for tablets of 80 mg or less, 7.5% for 80-250 mg, 5% above 250 mg in the IP/BP) and none by twice that. It checks uniform die filling and so uniform dose. 2. Disintegration test: six tablets are placed in the tubes of the basket-rack assembly, moved up and down in water or the specified medium at 37 ± 2 °C; all must disintegrate within the time limit (usually 15 minutes for uncoated and 30 minutes for film-coated tablets; enteric-coated tablets must resist acid for 2 hours then disintegrate in buffer). 3. Friability test: a sample of tablets (about 6.5 g, or 10 tablets) is dedusted, weighed and rotated 100 times in a Roche friabilator (25 rpm for 4 minutes), then dedusted and reweighed; weight loss must not exceed 1%, showing the tablets can withstand handling, packing and transport. Other tests: hardness (crushing strength, usually 4-10 kg with a Monsanto or Pfizer tester), dissolution (USP apparatus 1 basket or 2 paddle; e.g. not less than 75-80% (Q) released in the stated time), content uniformity and assay of the active ingredient.', null, '[{"point": "Method 1 described with purpose, procedure and limit (e.g. weight variation/ uniformity of weight: 20 tablets weighed, deviation limits by tablet weight)", "marks": 2}, {"point": "Method 2 described (e.g. disintegration: 6 tablets in basket-rack at 37 °C; uncoated within 15 min, film-coated 30 min)", "marks": 1.5}, {"point": "Method 3 described (e.g. friability: Roche friabilator 100 rotations, loss ≤1%; or hardness, dissolution, content uniformity/ assay)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Pharmacy", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'S4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'S4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
A 54-year-old woman previously diagnosed with the T2DM (Type-2 Diabetes Mellitus) returns to the diabetic clinic for her scheduled follow up with a chronically elevated blood glucose. At her last visit 3 months ago, her HbA1C was 7.6%, where it had been for several visits. She was recommended to begin treatment with insulin. She was advised to administer insulin soluble 0.4 units/kg/day SC divided q8hr. She was then advised to increase her dose of oral glipizide from 5 mg to 10 mg once a day and advised her to more strictly follow her diet and exercise regimen, which she claims to be doing. Since the last visit, her home fingerstick glucose levels have ranged from 119 mg/dL to 263 mg/dL (6.6 to 14.6 mmol/L) and her weight on her home scale is unchanged at about 98 kg. She describes increased thirst and urination but denies blurry vision, nonhealing ulcers, or lethargy.
At the diabetic clinic, a fingerstick glucose test on arrival today shows glucose level of 221mg/dL (12.27 mmol/L) and hemoglobin A1C 8.1%; urine dipstick is normal.
• General: Increased thirst and is drinking more water. Appetite is normal and her weight at home has been unchanged for several months. She denies lethargy, fever, chills, or night sweats.
• Skin: No rash, pruritus, or lesions
• Pulmonary: No cough, shortness of breath, wheezing
• Cardiovascular: No chest pain, pressure, or discomfort; no orthopnea, dyspnea on exertion, or paroxysmal nocturnal dyspnea.
• Gastrointestinal: No abdominal pain, nausea, vomiting, diarrhea
• Genitourinary: Increased urinary frequency without urgency, dysuria, or blood in urine. No vaginal discharge or itching.
• Musculoskeletal: No joint or muscle pain, no sores or lesions on feet.
• Neurologic: Has numbness and tingling in both feet that comes and goes throughout the day. No headache, tremor, change in gait.
• Psychiatric: No mood swings, depression, or anxiety.
• Medical history: Hypertension, type 2 diabetes mellitus, hyperlipidemia, and obesity
• Surgical history: Cholecystectomy 5 years prior
• Medications: Metformin 1000 mgpoq12hourly, atorvastatin 80 mgpoq24hourly, glipizide 5mgpoq24hourly, Enalapril 10 mgpoq24 hourly, Aspirin 75mg poq24 hourly, Clopidogrel 75mg poq24hourly, all of which she claims to be adhering 100%.
• Allergies: Penicillin, which causes maculopapular rash.
• Family history: Father died from myocardial infarction at age 89 years, mother age 88 years has type 2 diabetes mellitus, hypertension, and hyperlipidemia.
• Social history: Patient works as a social worker, has never smoked cigarettes, denies any illicit drug use, drinks 1 to 2 glasses of wine with dinner every night. She rides a stationary bike about 1 to 2 days per week for 20 minutes, which she has been able to do without difficulty.
• Vital signs: Temperature: 37° C; Pulse: 82 min; BP: 159/88 mmHg; Respirations: 12/min
• Skin: There is velvety smooth hyperpigmentation in neck folds and under arms; no other lesions or rash.
• Cardiovascular: Regular rate and rhythm; no murmurs, gallops, or rubs. Jugular venous distention normal.
• Gastrointestinal: Obese abdomen, soft, non-distended, normal bowel sounds, no rebound or guarding
• Genitourinary: No signs of yeast infection or other lesions. No tenderness to flank percussion.
• Musculoskeletal: No peripheral edema, swelling or tenderness. Joints full range of motion and nontender.
• Neurologic: Decreased sensation to light touch in feet bilaterally. Cranial nerves II to VIII grossly intact, normal gait, strength 5/5 throughout.
• Mental status: Alert and oriented x3

1. The above patient claimed that her adherence is 100%. Do you agree or disagree and why? (2)
2. Explain the mechanism of action of insulin (3).
3. Provide the following patient education/counselling on the use of insulin soluble; (i) Storage condition (2) (ii) Administration time with respect to meal and why (2 + 2) (iii) Two common side effects of insulin (2) (13 marks)', '1. I disagree. Despite the claimed 100% adherence her HbA1c has risen from 7.6% to 8.1%, home glucose reaches 263 mg/dL and she has osmotic symptoms (thirst, polyuria). Her current medication list still shows glipizide 5 mg daily, not the advised 10 mg, and insulin does not appear at all, so the last plan was not carried out; she also drinks wine nightly and exercises only 1-2 days a week. Self-reported adherence is often overestimated. 2. Insulin binds the alpha subunits of the insulin receptor, activating the tyrosine kinase of the beta subunits; this phosphorylates insulin receptor substrates and switches on the PI3K-Akt pathway. Results: GLUT4 transporters move to the membrane of muscle and fat cells, increasing glucose uptake; the liver stores glucose as glycogen and stops gluconeogenesis and glycogenolysis; lipolysis is inhibited and fat storage increased; protein synthesis and potassium uptake into cells are increased. 3(i) Store unopened insulin in the refrigerator at 2-8 °C (not in the freezer compartment, never frozen); the vial or pen in use can be kept at room temperature below about 25-30 °C for up to 28 days, protected from sunlight and heat; do not use if frozen or if soluble insulin looks cloudy. (ii) Inject soluble (regular) insulin subcutaneously about 30 minutes before each main meal, because its onset is 30-60 minutes and its peak 2-4 hours; giving it before the meal matches its action to the rise in blood glucose after eating, while injecting after or without a meal risks hypoglycaemia. (iii) Hypoglycaemia (sweating, tremor, hunger, confusion - take 15-20 g fast sugar) and weight gain; also lipohypertrophy at repeated injection sites (rotate sites) and local reactions.', null, '[{"point": "1. Disagree: HbA1c rose 7.6% → 8.1% and glucose high; her list still shows glipizide 5 mg (not 10 mg) and no insulin, so the advice was not followed; nightly wine, little exercise", "marks": 2}, {"point": "2. Insulin binds the insulin receptor (tyrosine kinase) → IRS/ PI3K signalling → GLUT4 translocation (muscle, fat glucose uptake), glycogen synthesis, inhibits gluconeogenesis/ glycogenolysis, lipolysis; promotes protein synthesis", "marks": 3}, {"point": "3(i) Unopened: refrigerate 2-8 °C, never freeze; in-use vial/ pen at room temperature (below about 25-30 °C) for up to 28 days, away from heat and sunlight", "marks": 2}, {"point": "3(ii) Inject about 30 minutes before meals (2); because soluble insulin starts acting in 30-60 min and peaks at 2-4 h, matching the post-meal glucose rise and avoiding later hypoglycaemia (2)", "marks": 4}, {"point": "3(iii) Hypoglycaemia; weight gain; also injection-site lipohypertrophy/ reactions", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 13,
    1404, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Pharmacy", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2023-case1', 1, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 8.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
A 54-year-old woman previously diagnosed with the T2DM (Type-2 Diabetes Mellitus) returns to the diabetic clinic for her scheduled follow up with a chronically elevated blood glucose. At her last visit 3 months ago, her HbA1C was 7.6%, where it had been for several visits. She was recommended to begin treatment with insulin. She was advised to administer insulin soluble 0.4 units/kg/day SC divided q8hr. She was then advised to increase her dose of oral glipizide from 5 mg to 10 mg once a day and advised her to more strictly follow her diet and exercise regimen, which she claims to be doing. Since the last visit, her home fingerstick glucose levels have ranged from 119 mg/dL to 263 mg/dL (6.6 to 14.6 mmol/L) and her weight on her home scale is unchanged at about 98 kg. She describes increased thirst and urination but denies blurry vision, nonhealing ulcers, or lethargy.
At the diabetic clinic, a fingerstick glucose test on arrival today shows glucose level of 221mg/dL (12.27 mmol/L) and hemoglobin A1C 8.1%; urine dipstick is normal.
• General: Increased thirst and is drinking more water. Appetite is normal and her weight at home has been unchanged for several months. She denies lethargy, fever, chills, or night sweats.
• Skin: No rash, pruritus, or lesions
• Pulmonary: No cough, shortness of breath, wheezing
• Cardiovascular: No chest pain, pressure, or discomfort; no orthopnea, dyspnea on exertion, or paroxysmal nocturnal dyspnea.
• Gastrointestinal: No abdominal pain, nausea, vomiting, diarrhea
• Genitourinary: Increased urinary frequency without urgency, dysuria, or blood in urine. No vaginal discharge or itching.
• Musculoskeletal: No joint or muscle pain, no sores or lesions on feet.
• Neurologic: Has numbness and tingling in both feet that comes and goes throughout the day. No headache, tremor, change in gait.
• Psychiatric: No mood swings, depression, or anxiety.
• Medical history: Hypertension, type 2 diabetes mellitus, hyperlipidemia, and obesity
• Surgical history: Cholecystectomy 5 years prior
• Medications: Metformin 1000 mgpoq12hourly, atorvastatin 80 mgpoq24hourly, glipizide 5mgpoq24hourly, Enalapril 10 mgpoq24 hourly, Aspirin 75mg poq24 hourly, Clopidogrel 75mg poq24hourly, all of which she claims to be adhering 100%.
• Allergies: Penicillin, which causes maculopapular rash.
• Family history: Father died from myocardial infarction at age 89 years, mother age 88 years has type 2 diabetes mellitus, hypertension, and hyperlipidemia.
• Social history: Patient works as a social worker, has never smoked cigarettes, denies any illicit drug use, drinks 1 to 2 glasses of wine with dinner every night. She rides a stationary bike about 1 to 2 days per week for 20 minutes, which she has been able to do without difficulty.
• Vital signs: Temperature: 37° C; Pulse: 82 min; BP: 159/88 mmHg; Respirations: 12/min
• Skin: There is velvety smooth hyperpigmentation in neck folds and under arms; no other lesions or rash.
• Cardiovascular: Regular rate and rhythm; no murmurs, gallops, or rubs. Jugular venous distention normal.
• Gastrointestinal: Obese abdomen, soft, non-distended, normal bowel sounds, no rebound or guarding
• Genitourinary: No signs of yeast infection or other lesions. No tenderness to flank percussion.
• Musculoskeletal: No peripheral edema, swelling or tenderness. Joints full range of motion and nontender.
• Neurologic: Decreased sensation to light touch in feet bilaterally. Cranial nerves II to VIII grossly intact, normal gait, strength 5/5 throughout.
• Mental status: Alert and oriented x3

4. Enlist three microvascular complications related to diabetes mellitus (3)
5. From the patient’s medication history, explain the pharmacology (mechanism of action, maximum daily dose and common side effects) of atorvastatin. Also mention the specific timing of atorvastatin and why? (5 + 4). (12 marks)', '4. Microvascular complications: diabetic retinopathy, diabetic nephropathy (kidney disease, albuminuria) and diabetic neuropathy - she already has numbness and tingling with reduced sensation in both feet (peripheral neuropathy). 5. Atorvastatin is a statin. Mechanism: it competitively inhibits HMG-CoA reductase, the rate-limiting enzyme of cholesterol synthesis in the liver; the fall in intracellular cholesterol increases the number of LDL receptors on liver cells, which remove more LDL from the blood. LDL falls by up to about 50-60% at high dose, triglycerides fall and HDL rises slightly; plaque-stabilising and anti-inflammatory (pleiotropic) effects add to cardiovascular protection. Dose: 10-80 mg once daily; the maximum daily dose is 80 mg, which she is already taking (high-intensity therapy). Common side effects: muscle aches and myopathy (rarely rhabdomyolysis - report unexplained muscle pain, dark urine), raised liver transaminases, GI upset, headache, sleep disturbance and a small increase in the risk of diabetes. Timing: because atorvastatin has a long half-life (about 14 hours, with active metabolites acting 20-30 hours), it can be taken once daily at any time of day, preferably at the same time each day, with or without food. The usual ''take statins at night'' advice applies to short-acting statins such as simvastatin, because the liver makes most cholesterol at night when dietary intake is lowest.', null, '[{"point": "4. Retinopathy, nephropathy, neuropathy (she already has peripheral neuropathy)", "marks": 3}, {"point": "5. MOA: competitive HMG-CoA reductase inhibitor → less hepatic cholesterol synthesis → more LDL receptors → lower LDL; also lowers TG, slight HDL rise, pleiotropic effects", "marks": 2}, {"point": "Maximum daily dose 80 mg (she is on the maximum)", "marks": 1}, {"point": "Side effects: myalgia/ myopathy, rhabdomyolysis (rare), raised liver enzymes, GI upset, headache, new-onset diabetes risk", "marks": 2}, {"point": "Timing: atorvastatin can be taken at any time of day, once daily, because of its long half-life (~14 h, active metabolites 20-30 h) (2); short-acting statins (simvastatin, lovastatin) are taken at night because cholesterol synthesis peaks at night (2)", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Pharmacy", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2023-case1', 2, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 7.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
A 54-year-old woman previously diagnosed with the T2DM (Type-2 Diabetes Mellitus) returns to the diabetic clinic for her scheduled follow up with a chronically elevated blood glucose. At her last visit 3 months ago, her HbA1C was 7.6%, where it had been for several visits. She was recommended to begin treatment with insulin. She was advised to administer insulin soluble 0.4 units/kg/day SC divided q8hr. She was then advised to increase her dose of oral glipizide from 5 mg to 10 mg once a day and advised her to more strictly follow her diet and exercise regimen, which she claims to be doing. Since the last visit, her home fingerstick glucose levels have ranged from 119 mg/dL to 263 mg/dL (6.6 to 14.6 mmol/L) and her weight on her home scale is unchanged at about 98 kg. She describes increased thirst and urination but denies blurry vision, nonhealing ulcers, or lethargy.
At the diabetic clinic, a fingerstick glucose test on arrival today shows glucose level of 221mg/dL (12.27 mmol/L) and hemoglobin A1C 8.1%; urine dipstick is normal.
• General: Increased thirst and is drinking more water. Appetite is normal and her weight at home has been unchanged for several months. She denies lethargy, fever, chills, or night sweats.
• Skin: No rash, pruritus, or lesions
• Pulmonary: No cough, shortness of breath, wheezing
• Cardiovascular: No chest pain, pressure, or discomfort; no orthopnea, dyspnea on exertion, or paroxysmal nocturnal dyspnea.
• Gastrointestinal: No abdominal pain, nausea, vomiting, diarrhea
• Genitourinary: Increased urinary frequency without urgency, dysuria, or blood in urine. No vaginal discharge or itching.
• Musculoskeletal: No joint or muscle pain, no sores or lesions on feet.
• Neurologic: Has numbness and tingling in both feet that comes and goes throughout the day. No headache, tremor, change in gait.
• Psychiatric: No mood swings, depression, or anxiety.
• Medical history: Hypertension, type 2 diabetes mellitus, hyperlipidemia, and obesity
• Surgical history: Cholecystectomy 5 years prior
• Medications: Metformin 1000 mgpoq12hourly, atorvastatin 80 mgpoq24hourly, glipizide 5mgpoq24hourly, Enalapril 10 mgpoq24 hourly, Aspirin 75mg poq24 hourly, Clopidogrel 75mg poq24hourly, all of which she claims to be adhering 100%.
• Allergies: Penicillin, which causes maculopapular rash.
• Family history: Father died from myocardial infarction at age 89 years, mother age 88 years has type 2 diabetes mellitus, hypertension, and hyperlipidemia.
• Social history: Patient works as a social worker, has never smoked cigarettes, denies any illicit drug use, drinks 1 to 2 glasses of wine with dinner every night. She rides a stationary bike about 1 to 2 days per week for 20 minutes, which she has been able to do without difficulty.
• Vital signs: Temperature: 37° C; Pulse: 82 min; BP: 159/88 mmHg; Respirations: 12/min
• Skin: There is velvety smooth hyperpigmentation in neck folds and under arms; no other lesions or rash.
• Cardiovascular: Regular rate and rhythm; no murmurs, gallops, or rubs. Jugular venous distention normal.
• Gastrointestinal: Obese abdomen, soft, non-distended, normal bowel sounds, no rebound or guarding
• Genitourinary: No signs of yeast infection or other lesions. No tenderness to flank percussion.
• Musculoskeletal: No peripheral edema, swelling or tenderness. Joints full range of motion and nontender.
• Neurologic: Decreased sensation to light touch in feet bilaterally. Cranial nerves II to VIII grossly intact, normal gait, strength 5/5 throughout.
• Mental status: Alert and oriented x3

6. Explain the pharmacologic role of omeprazole in the patient (2).
7. Carefully review the medication list of the patient and identify one serious drug – drug interaction and explain the mechanism involved (2 + 4).
8. In the above patient, explain the pharmacologic role of Aspirin (2). (10 marks)', '6. Omeprazole is not on the printed medication list, but in a patient on aspirin plus clopidogrel a proton pump inhibitor is given for gastroprotection: it irreversibly inhibits the H+/K+ ATPase of parietal cells, reducing gastric acid and the risk of peptic ulcer and upper GI bleeding caused by dual antiplatelet therapy. 7. Serious interaction: clopidogrel with omeprazole. Clopidogrel is a prodrug that must be converted by hepatic CYP2C19 to its active thiol metabolite, which irreversibly blocks the platelet P2Y12 (ADP) receptor. Omeprazole (and esomeprazole) inhibit CYP2C19, so less active metabolite forms and platelet inhibition is reduced, which may increase the risk of stent thrombosis, MI or stroke; regulators advise avoiding this combination and using pantoprazole (weak CYP2C19 inhibition) if a PPI is needed. (Also acceptable: aspirin with clopidogrel - pharmacodynamic interaction; aspirin blocks COX-1/ thromboxane A2 and clopidogrel blocks P2Y12, so their effects on platelets add up and raise the risk of serious GI and other bleeding; this is justified only with a clear indication and gastroprotection.) 8. Low-dose aspirin (75 mg) irreversibly acetylates cyclo-oxygenase-1 in platelets, stopping thromboxane A2 formation for the life of the platelet (7-10 days), so platelet aggregation is reduced. In this obese, hypertensive, dyslipidaemic diabetic patient it is used to prevent myocardial infarction and ischaemic stroke (the combination with clopidogrel suggests established vascular disease).', null, '[{"point": "6. Gastroprotection: PPI irreversibly blocks H+/K+ ATPase, reducing acid and the risk of GI ulcer/ bleeding from dual antiplatelet therapy (aspirin + clopidogrel)", "marks": 2}, {"point": "7. Interaction named: clopidogrel + omeprazole (or aspirin + clopidogrel: additive bleeding)", "marks": 2}, {"point": "Mechanism: clopidogrel is a prodrug activated by CYP2C19; omeprazole inhibits CYP2C19 → less active metabolite → reduced antiplatelet effect, risk of thrombosis (use pantoprazole instead); OR aspirin (COX-1 blockade) + clopidogrel (P2Y12 blockade) add antiplatelet effects → serious GI bleeding", "marks": 4}, {"point": "8. Low-dose aspirin irreversibly acetylates platelet COX-1 → no thromboxane A2 → less platelet aggregation; prevention of MI/ stroke in a high-risk diabetic", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Pharmacy", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2023-case1', 3, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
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
A 54-year-old woman previously diagnosed with the T2DM (Type-2 Diabetes Mellitus) returns to the diabetic clinic for her scheduled follow up with a chronically elevated blood glucose. At her last visit 3 months ago, her HbA1C was 7.6%, where it had been for several visits. She was recommended to begin treatment with insulin. She was advised to administer insulin soluble 0.4 units/kg/day SC divided q8hr. She was then advised to increase her dose of oral glipizide from 5 mg to 10 mg once a day and advised her to more strictly follow her diet and exercise regimen, which she claims to be doing. Since the last visit, her home fingerstick glucose levels have ranged from 119 mg/dL to 263 mg/dL (6.6 to 14.6 mmol/L) and her weight on her home scale is unchanged at about 98 kg. She describes increased thirst and urination but denies blurry vision, nonhealing ulcers, or lethargy.
At the diabetic clinic, a fingerstick glucose test on arrival today shows glucose level of 221mg/dL (12.27 mmol/L) and hemoglobin A1C 8.1%; urine dipstick is normal.
• General: Increased thirst and is drinking more water. Appetite is normal and her weight at home has been unchanged for several months. She denies lethargy, fever, chills, or night sweats.
• Skin: No rash, pruritus, or lesions
• Pulmonary: No cough, shortness of breath, wheezing
• Cardiovascular: No chest pain, pressure, or discomfort; no orthopnea, dyspnea on exertion, or paroxysmal nocturnal dyspnea.
• Gastrointestinal: No abdominal pain, nausea, vomiting, diarrhea
• Genitourinary: Increased urinary frequency without urgency, dysuria, or blood in urine. No vaginal discharge or itching.
• Musculoskeletal: No joint or muscle pain, no sores or lesions on feet.
• Neurologic: Has numbness and tingling in both feet that comes and goes throughout the day. No headache, tremor, change in gait.
• Psychiatric: No mood swings, depression, or anxiety.
• Medical history: Hypertension, type 2 diabetes mellitus, hyperlipidemia, and obesity
• Surgical history: Cholecystectomy 5 years prior
• Medications: Metformin 1000 mgpoq12hourly, atorvastatin 80 mgpoq24hourly, glipizide 5mgpoq24hourly, Enalapril 10 mgpoq24 hourly, Aspirin 75mg poq24 hourly, Clopidogrel 75mg poq24hourly, all of which she claims to be adhering 100%.
• Allergies: Penicillin, which causes maculopapular rash.
• Family history: Father died from myocardial infarction at age 89 years, mother age 88 years has type 2 diabetes mellitus, hypertension, and hyperlipidemia.
• Social history: Patient works as a social worker, has never smoked cigarettes, denies any illicit drug use, drinks 1 to 2 glasses of wine with dinner every night. She rides a stationary bike about 1 to 2 days per week for 20 minutes, which she has been able to do without difficulty.
• Vital signs: Temperature: 37° C; Pulse: 82 min; BP: 159/88 mmHg; Respirations: 12/min
• Skin: There is velvety smooth hyperpigmentation in neck folds and under arms; no other lesions or rash.
• Cardiovascular: Regular rate and rhythm; no murmurs, gallops, or rubs. Jugular venous distention normal.
• Gastrointestinal: Obese abdomen, soft, non-distended, normal bowel sounds, no rebound or guarding
• Genitourinary: No signs of yeast infection or other lesions. No tenderness to flank percussion.
• Musculoskeletal: No peripheral edema, swelling or tenderness. Joints full range of motion and nontender.
• Neurologic: Decreased sensation to light touch in feet bilaterally. Cranial nerves II to VIII grossly intact, normal gait, strength 5/5 throughout.
• Mental status: Alert and oriented x3

9. Explain two reliable methods used to assess adherence to chronic medicines other than asking the patients directly (6). (6 marks)', '1. Pill count: the patient brings all her medicine containers to each visit; the pharmacist counts the remaining tablets and calculates adherence = (number dispensed - number remaining) ÷ number that should have been taken in the period × 100; 80% or more is usually taken as adherent. It is cheap and objective but patients can discard tablets before visits, and it does not show timing. 2. Pharmacy refill records: the dates and quantities of refills from dispensing records are used to calculate the medication possession ratio (total days'' supply dispensed ÷ number of days in the period) or proportion of days covered; gaps between refills show non-adherence. It is objective and useful for chronic medicines when the patient uses one pharmacy. Other reliable methods: electronic monitoring caps (MEMS) that record each opening of the container (the most accurate for timing, but costly), and measuring drug levels or biomarkers (e.g. drug serum levels, HbA1c, lipid response).', null, '[{"point": "Method 1 explained: pill count - count remaining tablets at each visit, adherence % = (dispensed - remaining)/ prescribed for the period × 100; simple but can be manipulated", "marks": 3}, {"point": "Method 2 explained: pharmacy refill records/ medication possession ratio (days supplied ÷ days in period; ≥80% adherent) or electronic monitoring caps (MEMS) or drug/ biomarker levels (e.g. HbA1c trend, drug serum levels)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6,
    648, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Pharmacy", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2023-case1', 4, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.5, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.5, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
A 54-year-old woman previously diagnosed with the T2DM (Type-2 Diabetes Mellitus) returns to the diabetic clinic for her scheduled follow up with a chronically elevated blood glucose. At her last visit 3 months ago, her HbA1C was 7.6%, where it had been for several visits. She was recommended to begin treatment with insulin. She was advised to administer insulin soluble 0.4 units/kg/day SC divided q8hr. She was then advised to increase her dose of oral glipizide from 5 mg to 10 mg once a day and advised her to more strictly follow her diet and exercise regimen, which she claims to be doing. Since the last visit, her home fingerstick glucose levels have ranged from 119 mg/dL to 263 mg/dL (6.6 to 14.6 mmol/L) and her weight on her home scale is unchanged at about 98 kg. She describes increased thirst and urination but denies blurry vision, nonhealing ulcers, or lethargy.
At the diabetic clinic, a fingerstick glucose test on arrival today shows glucose level of 221mg/dL (12.27 mmol/L) and hemoglobin A1C 8.1%; urine dipstick is normal.
• General: Increased thirst and is drinking more water. Appetite is normal and her weight at home has been unchanged for several months. She denies lethargy, fever, chills, or night sweats.
• Skin: No rash, pruritus, or lesions
• Pulmonary: No cough, shortness of breath, wheezing
• Cardiovascular: No chest pain, pressure, or discomfort; no orthopnea, dyspnea on exertion, or paroxysmal nocturnal dyspnea.
• Gastrointestinal: No abdominal pain, nausea, vomiting, diarrhea
• Genitourinary: Increased urinary frequency without urgency, dysuria, or blood in urine. No vaginal discharge or itching.
• Musculoskeletal: No joint or muscle pain, no sores or lesions on feet.
• Neurologic: Has numbness and tingling in both feet that comes and goes throughout the day. No headache, tremor, change in gait.
• Psychiatric: No mood swings, depression, or anxiety.
• Medical history: Hypertension, type 2 diabetes mellitus, hyperlipidemia, and obesity
• Surgical history: Cholecystectomy 5 years prior
• Medications: Metformin 1000 mgpoq12hourly, atorvastatin 80 mgpoq24hourly, glipizide 5mgpoq24hourly, Enalapril 10 mgpoq24 hourly, Aspirin 75mg poq24 hourly, Clopidogrel 75mg poq24hourly, all of which she claims to be adhering 100%.
• Allergies: Penicillin, which causes maculopapular rash.
• Family history: Father died from myocardial infarction at age 89 years, mother age 88 years has type 2 diabetes mellitus, hypertension, and hyperlipidemia.
• Social history: Patient works as a social worker, has never smoked cigarettes, denies any illicit drug use, drinks 1 to 2 glasses of wine with dinner every night. She rides a stationary bike about 1 to 2 days per week for 20 minutes, which she has been able to do without difficulty.
• Vital signs: Temperature: 37° C; Pulse: 82 min; BP: 159/88 mmHg; Respirations: 12/min
• Skin: There is velvety smooth hyperpigmentation in neck folds and under arms; no other lesions or rash.
• Cardiovascular: Regular rate and rhythm; no murmurs, gallops, or rubs. Jugular venous distention normal.
• Gastrointestinal: Obese abdomen, soft, non-distended, normal bowel sounds, no rebound or guarding
• Genitourinary: No signs of yeast infection or other lesions. No tenderness to flank percussion.
• Musculoskeletal: No peripheral edema, swelling or tenderness. Joints full range of motion and nontender.
• Neurologic: Decreased sensation to light touch in feet bilaterally. Cranial nerves II to VIII grossly intact, normal gait, strength 5/5 throughout.
• Mental status: Alert and oriented x3

10. As a pharmacist, provide a detailed patient education and counseling (medication timing, common adverse side effects) on the use of following medicines (3 + 3). (i) Metformin (ii) Glipizide
11. As per the patient’s medical history, the patient is allergic to penicillin antibiotic. Explain the cross-reactivity of penicillin group of antibiotics (3). (9 marks)', '10(i) Metformin 1000 mg twice daily: take it with or immediately after breakfast and the evening meal to reduce stomach upset; swallow whole. Common side effects are nausea, abdominal discomfort, diarrhoea and metallic taste, which usually settle after a few weeks; long-term use can lower vitamin B12 (report numbness - she already has neuropathy, so B12 should be checked). Rarely it causes lactic acidosis: stop it and seek help if severely vomiting, dehydrated, very unwell, or before iodinated contrast or surgery; keep alcohol to a minimum. It does not cause hypoglycaemia on its own. (ii) Glipizide: take about 30 minutes before breakfast (before the first main meal) once daily; never skip meals after taking it. Main side effect is hypoglycaemia - sweating, shaking, hunger, confusion; take 15-20 g of fast sugar and then a snack, carry glucose, and remember that alcohol (her nightly wine), exercise and missed meals increase the risk, especially now with insulin. Other effects: weight gain, nausea, skin rash and photosensitivity. 11. All penicillins share the beta-lactam/ thiazolidine ring and often similar side chains, so a patient allergic to one penicillin should be considered allergic to all penicillins. Cross-reactivity with cephalosporins is low (about 1-2% overall, much less than the old figure of 10%) and depends mainly on similarity of the R1 side chain: first-generation agents such as cefalexin and cefadroxil share side chains with ampicillin/ amoxicillin and carry higher risk, while third-generation agents such as ceftriaxone have dissimilar side chains. Carbapenems cross-react in less than 1%, and aztreonam (a monobactam) practically never, except with ceftazidime with which it shares a side chain. Her reaction was a non-severe maculopapular rash, so a cephalosporin with a dissimilar side chain can be used with monitoring; after anaphylaxis all beta-lactams would be avoided unless tested.', null, '[{"point": "10(i) Metformin: take with or just after meals (twice daily), start low to reduce GI upset; side effects - nausea, diarrhoea, metallic taste, B12 deficiency, rare lactic acidosis (stop if dehydrated/ contrast/ severe illness); limit alcohol", "marks": 3}, {"point": "10(ii) Glipizide: take about 30 minutes before breakfast; side effects - hypoglycaemia (carry sugar, do not skip meals; alcohol increases risk), weight gain, GI upset, rash; recognise and treat hypo", "marks": 3}, {"point": "11. Cross-reactivity due to shared beta-lactam ring and similar R1 side chains: all penicillins cross-react; cephalosporins about 1-2% (higher with similar side chains, e.g. cefalexin/ cefadroxil with amoxicillin); carbapenems <1%; aztreonam negligible; her mild rash allows dissimilar-side-chain cephalosporins with caution", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 9,
    972, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Pharmacy", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2023-case1', 5, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C1Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C1Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.5, 1 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Mr. XXX is the Head, Department of Pharmacy, JDWNRH since 2017. As a head of the department, he is focused on the following activities to enhance the efficiency of pharmaceutical care services in the country.
• Developing the national essential medicines list in the country
• Rational use of antibiotics
• Standardization of prescription in the country
• Standardization of error prone abbreviation of medicines
• DIS (Drug information services)
• DUE (Drug use evaluation)
• TDM (Therapeutic drug monitoring)
• Stock management

1. Explain how you can enhance the optimum utilization of NEML (national essential medicine list) among the prescribers and pharmacist (4).
2. Draw your own flowchart/process how to ensure rational use of antibiotics in the hospital and explain how it can prevent the emergence of antibiotic resistance in the country (8) (12 marks)', '1. To improve use of the NEML: distribute the current list (printed booklet, electronic copy or mobile app) to every prescriber, pharmacist and health facility; orient new doctors and pharmacists and run regular CMEs; link the list with the national standard treatment guidelines and hospital formulary so the recommended drug is always on the list; ensure procurement and supply cover only NEML items at each level of facility, with a clear process for non-formulary requests through the Drug and Therapeutics Committee; carry out prescription audits and give feedback to prescribers; involve clinicians and pharmacists in periodic revision so that the list stays relevant and trusted. 2. Flowchart (drawn as boxes with arrows): (1) Hospital antimicrobial stewardship (AMS) committee and policy → (2) local antibiogram from the microbiology laboratory and antibiotic guidelines → (3) prescriber assesses the patient: is an antibiotic needed? send cultures before the first dose → (4) choose the antibiotic, dose, route and duration as per guideline; Access antibiotics first, Watch and Reserve restricted → (5) pharmacist reviews every antibiotic order (indication, dose, renal adjustment, interactions; Reserve drugs need approval) → (6) review at 48-72 hours with culture results: de-escalate to narrow spectrum, switch IV to oral, stop when not needed → (7) audit, point-prevalence surveys and feedback, education, infection prevention and control → back to (1). It prevents resistance because every unnecessary, too broad, too long or under-dosed course selects resistant bacteria; stewardship cuts total use and Watch/Reserve use, keeps effective drugs working longer, reduces C. difficile and hospital spread, and the surveillance data feed the national AMR action plan and One Health work (human, animal, environment).', null, '[{"point": "1. Dissemination (printed/ app/ formulary in every unit), training and orientation of prescribers and pharmacists, linking NEML with standard treatment guidelines, DTC monitoring/ prescription audits and feedback, procurement only of NEML items with a clear non-formulary request process, involving clinicians in revision", "marks": 4}, {"point": "2. Flowchart: antimicrobial stewardship committee/ policy → hospital antibiogram and guidelines → prescribing (indication, cultures before antibiotics, choice by AWaRe/ guideline) → pharmacist review (restricted/ Reserve antibiotics need approval) → 48-72 h review/ de-escalation, IV to oral switch, stop date → audit and feedback, surveillance, education", "marks": 5}, {"point": "How it prevents resistance: less unnecessary and broad-spectrum use → less selection pressure; correct dose/ duration; infection prevention; surveillance data guide national policy (One Health)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "flag", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show.", "Uncertain: a fact in this answer could not be confirmed from a reliable source; the subject expert must check it before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Pharmacy", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2023-case2', 1, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 7.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Mr. XXX is the Head, Department of Pharmacy, JDWNRH since 2017. As a head of the department, he is focused on the following activities to enhance the efficiency of pharmaceutical care services in the country.
• Developing the national essential medicines list in the country
• Rational use of antibiotics
• Standardization of prescription in the country
• Standardization of error prone abbreviation of medicines
• DIS (Drug information services)
• DUE (Drug use evaluation)
• TDM (Therapeutic drug monitoring)
• Stock management

3. Explain the importance of standardization of prescription in the country (4)
4. Enlist some of the error prone abbreviations encountered across the hospitals (4) (8 marks)', '3. A standard prescription format across the country ensures every prescription contains the required details: patient name, age, weight and identification, date, generic drug name, strength, dosage form, dose, route, frequency and duration, quantity, and the prescriber''s name, registration and signature. This reduces omissions, misreading and transcription and dispensing errors; supports generic prescribing in line with the NEML and standard treatment guidelines; makes prescriptions legally valid and auditable (prescription audits, DUE); helps pharmacists counsel patients; and allows continuity of care when patients move between facilities. 4. Error-prone abbreviations (to be written in full): ''U'' or ''IU'' for units (read as 0 or IV - write ''units''); ''QD''/ ''OD'' (once daily, misread as right eye or four times daily); ''QOD'' (every other day); ''HS'' (bedtime vs half-strength); ''SC''/ ''SQ'' (read as SL or 5 every); ''cc'' (read as u or 00 - use mL); ''µg'' (read as mg - use mcg); ''MS'', ''MSO4'' and ''MgSO4'' (morphine vs magnesium sulphate); trailing zero ''5.0 mg'' (read 50 mg) and no leading zero ''.5 mg'' (read 5 mg); ''D/C'' (discharge vs discontinue); drug-name abbreviations such as AZT (zidovudine vs azathioprine), HCT (hydrocortisone vs hydrochlorothiazide), ''TIW'' (three times a week vs twice a week).', null, '[{"point": "3. Reduces prescribing/ dispensing errors and misreading, ensures all legal and clinical details (patient ID, age/ weight, generic name, strength, dose, route, frequency, duration, prescriber signature), supports generic prescribing and rational use, easier audit, legal record, continuity of care across facilities", "marks": 4}, {"point": "4. e.g. U/ IU (units), QD/ OD confusion, QOD, HS, SC/ SQ, cc, µg, MS/ MSO4/ MgSO4, trailing zero (5.0 mg) and missing leading zero (.5 mg), D/C, AZT, HCT, TIW, drug-name abbreviations", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Pharmacy", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2023-case2', 2, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Mr. XXX is the Head, Department of Pharmacy, JDWNRH since 2017. As a head of the department, he is focused on the following activities to enhance the efficiency of pharmaceutical care services in the country.
• Developing the national essential medicines list in the country
• Rational use of antibiotics
• Standardization of prescription in the country
• Standardization of error prone abbreviation of medicines
• DIS (Drug information services)
• DUE (Drug use evaluation)
• TDM (Therapeutic drug monitoring)
• Stock management

5. Currently, the hospitals in Bhutan failed to establish a standard DIS to assist prescribers and patients. Explain your ideas with a clear and detailed flow-chart on how to establish a complete DIS in the hospital (8). (8 marks)', 'Idea for a hospital Drug Information Service (drawn as a flowchart): (1) Planning - assess needs (types of questions doctors, nurses and patients ask), get approval and support from hospital management and the Drug and Therapeutics Committee, write a policy and SOPs and define who will be served and hours of service. (2) Set-up - a dedicated room near the pharmacy with phone, computer, internet and email; at least one trained drug-information pharmacist with backup staff; up-to-date references: national formulary/ standard treatment guidelines, BNF, Martindale, drug interaction checkers, Micromedex or Lexicomp if affordable, WHO resources, PubMed and selected journals; a documentation form or database. (3) Enquiry process - receive the query (phone, walk-in, email) → record the enquirer''s details and urgency → obtain background information about the patient and the real question → classify the question (dose, interaction, ADR, pregnancy/ lactation, compatibility, poisoning) → search systematically: tertiary sources first, then secondary (indexes) and primary literature → evaluate and interpret the evidence → formulate an answer suited to the enquirer → communicate verbally and in writing within the agreed time → document the query and answer → follow up on the outcome. (4) Promotion and other activities - announce the service, publish drug bulletins and newsletters, support the DTC with formulary reviews, link with pharmacovigilance (ADR reporting), and provide patient counselling materials. (5) Quality and evaluation - audit a sample of answers, collect user feedback, track numbers and types of enquiries, and train staff regularly.', null, '[{"point": "Planning: needs assessment, approval and support from hospital management/ DTC, policy and SOPs, defined scope (prescribers, nurses, patients)", "marks": 2}, {"point": "Resources: dedicated room, trained drug-information pharmacists, references (BNF/ national formulary, Martindale, Micromedex/ Lexicomp, journals, internet), phone/ email/ documentation system", "marks": 2}, {"point": "Flowchart of the enquiry process: receive query → record requester details and background → classify and search (tertiary → secondary → primary sources) → evaluate evidence → formulate and communicate answer (verbal/ written) within agreed time → document and follow-up", "marks": 3}, {"point": "Promotion and evaluation: inform staff, newsletters/ bulletins, ADR reporting link, quality audit of answers, feedback, training", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "flag", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show.", "Uncertain: a fact in this answer could not be confirmed from a reliable source; the subject expert must check it before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Pharmacy", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2023-case2', 3, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Mr. XXX is the Head, Department of Pharmacy, JDWNRH since 2017. As a head of the department, he is focused on the following activities to enhance the efficiency of pharmaceutical care services in the country.
• Developing the national essential medicines list in the country
• Rational use of antibiotics
• Standardization of prescription in the country
• Standardization of error prone abbreviation of medicines
• DIS (Drug information services)
• DUE (Drug use evaluation)
• TDM (Therapeutic drug monitoring)
• Stock management

6. Enlist the category of medicines which are generally recommended to be evaluated on its use. Also explain the impact or positive outcomes of DUE for the country (3 + 3).
7. Explain the therapeutic index, toxicity and sub-therapeutic level of a drug with a graphical representation (6). (12 marks)', '6. Medicines usually chosen for drug use evaluation: high-cost and high-volume medicines; antibiotics, especially Watch and Reserve groups (e.g. ceftriaxone, meropenem, vancomycin); drugs with a narrow therapeutic index (aminoglycosides, digoxin, phenytoin); drugs with frequent or serious adverse effects; new medicines and non-formulary drugs; medicines used in high-risk patients (ICU, paediatrics, renal impairment); and medicines suspected of overuse or misuse (injections, PPIs, analgesics, IV fluids). Positive outcomes of DUE for the country: it detects and corrects inappropriate prescribing through feedback and education; improves patient safety and treatment outcomes; reduces unnecessary expenditure and wastage so the limited budget covers more patients; gives evidence for revising the NEML, standard treatment guidelines and procurement; reduces antimicrobial resistance; and strengthens accountability and rational use of medicines culture. 7. Therapeutic index (TI) is the ratio of the dose that produces toxicity in 50% of subjects to the dose that produces the desired effect in 50% (TD50/ED50; LD50/ED50 in animals); a large TI means a wide safety margin (e.g. penicillin), a small TI means a narrow margin (e.g. digoxin, lithium, warfarin). In practice the therapeutic window is the range of plasma concentrations between the minimum effective concentration (MEC) and the minimum toxic concentration (MTC). When concentrations rise above the MTC, toxicity occurs (e.g. digoxin above about 2 ng/mL); when they fall below the MEC the level is sub-therapeutic and the drug fails (e.g. seizures, treatment failure, resistance with antibiotics). Graph: plasma concentration (y-axis) against time (x-axis) after a dose: the curve rises, peaks and falls; a lower horizontal line marks MEC and an upper line marks MTC; the area above MTC is labelled ''toxic'', between the lines ''therapeutic window'', below MEC ''sub-therapeutic''; onset, duration of action and peak are marked. (Alternatively, two sigmoid dose-response curves for therapeutic effect and toxic effect with ED50 and TD50 marked; the distance between them shows the TI.)', null, '[{"point": "6. Categories: high-cost and high-volume medicines, antibiotics (especially Watch/ Reserve), narrow therapeutic index drugs, drugs with frequent/ serious ADRs, new or non-formulary drugs, drugs used in high-risk patients, drugs suspected of misuse (e.g. injections, PPIs, analgesics)", "marks": 3}, {"point": "Outcomes: identifies and corrects inappropriate use, improves patient outcomes and safety, reduces costs and wastage, informs NEML/ guidelines and procurement, slows antimicrobial resistance, provides data for training and policy", "marks": 3}, {"point": "7. Therapeutic index = TD50/ LD50 ÷ ED50 - a measure of safety; therapeutic window between minimum effective concentration (MEC) and minimum toxic concentration (MTC)", "marks": 2}, {"point": "Above MTC = toxic level; below MEC = sub-therapeutic (no effect, risk of failure/ resistance); narrow TI drugs need TDM", "marks": 2}, {"point": "Graph: plasma concentration vs time curve with two horizontal lines (MEC, MTC), zones labelled toxic, therapeutic window, sub-therapeutic; or dose-response curves for effect and toxicity showing ED50 and TD50", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Pharmacy", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2023-case2', 4, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 7.0, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Mr. XXX is the Head, Department of Pharmacy, JDWNRH since 2017. As a head of the department, he is focused on the following activities to enhance the efficiency of pharmaceutical care services in the country.
• Developing the national essential medicines list in the country
• Rational use of antibiotics
• Standardization of prescription in the country
• Standardization of error prone abbreviation of medicines
• DIS (Drug information services)
• DUE (Drug use evaluation)
• TDM (Therapeutic drug monitoring)
• Stock management

8. Enlist six medicines which are recommended to undergo therapeutic drug monitoring and explain why (3 + 2).
9. Draw your own flow-chart (i.e., standard operating procedure) on how to ensure effective and efficient stock management system in the hospital (5) (10 marks)', '8. Medicines for therapeutic drug monitoring: digoxin, lithium, phenytoin, carbamazepine, sodium valproate (and phenobarbitone), aminoglycosides (gentamicin, amikacin), vancomycin, theophylline, and immunosuppressants such as ciclosporin and tacrolimus (also methotrexate at high dose). Why: they have a narrow therapeutic index, so small changes in level cause toxicity or failure; their pharmacokinetics vary widely between patients (age, renal or hepatic function, genetics) or are non-linear (phenytoin); the plasma level correlates well with effect and toxicity while the clinical effect is hard to measure directly; and levels help detect non-adherence, toxicity and drug interactions. 9. Stock management SOP (flowchart, boxes with arrows): (1) Selection - stock only items on the NEML/ hospital formulary → (2) Quantification and forecasting - use past consumption, morbidity data, ABC and VEN analysis; set minimum, maximum and reorder levels allowing for lead time and buffer stock → (3) Ordering/ indenting - place indents on time to the central store/ supplier → (4) Receiving - check quantity, batch number, expiry date, packaging and cold chain against the order; record discrepancies → (5) Recording - enter in stock ledger, bin cards or electronic inventory system → (6) Storage - proper temperature and humidity, cold chain, shelving, security for narcotics, first-expiry-first-out (FEFO) arrangement → (7) Issue - to wards and dispensing units against approved indents, FEFO → (8) Monitoring - monthly physical stock counts, reconciliation, consumption reports, near-expiry list and redistribution, stock-out alerts → (9) Disposal of expired/ damaged medicines as per guideline → (10) Review and report to management/ DTC, then repeat the cycle.', null, '[{"point": "8. Six of: digoxin, lithium, phenytoin, carbamazepine, valproate, phenobarbitone, gentamicin/ amikacin, vancomycin, theophylline, ciclosporin/ tacrolimus, methotrexate", "marks": 3}, {"point": "Why: narrow therapeutic index, large inter-patient pharmacokinetic variability/ non-linear kinetics, good relation between level and effect/ toxicity, to check adherence, toxicity or interactions, renal/ hepatic impairment", "marks": 2}, {"point": "9. Flowchart: quantification/ forecasting (consumption, ABC-VEN) → ordering/ indent (min-max levels, lead time) → receiving and inspection (quantity, batch, expiry, quality) → recording (stock ledger/ bin card/ electronic system) → storage (temperature, FEFO, security) → issuing to wards (indent, FEFO) → regular stock checks/ physical verification → monitoring expiry, returns and disposal → reporting and review", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Pharmacy", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2023-case2', 5, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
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
  values ('ME', 'mcq', 'Which antihypertensive should be stopped as soon as pregnancy is confirmed because it can cause fetal renal damage and oligohydramnios?', null, 'ACE inhibitors (and ARBs such as losartan) act on the fetal renin-angiotensin system and are contraindicated in pregnancy; methyldopa, labetalol and nifedipine are used.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: FDA label, enalapril maleate (boxed warning: fetal toxicity) https://dailymed.nlm.nih.gov/"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2023, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Nifedipine', false, 1), ('B', 'Enalapril', true, 2), ('C', 'Labetalol', false, 3), ('D', 'Methyldopa', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In an adult over 50 years with community-acquired bacterial meningitis, which drug is added to empirical ceftriaxone to cover Listeria monocytogenes?', null, 'Cephalosporins do not cover Listeria; ampicillin (or amoxicillin) is added for older adults, the immunocompromised and neonates.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: IDSA Practice Guidelines for the Management of Bacterial Meningitis https://www.idsociety.org/practice-guideline/bacterial-meningitis/"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2023, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Azithromycin', false, 1), ('B', 'Ampicillin', true, 2), ('C', 'Metronidazole', false, 3), ('D', 'Gentamicin alone', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
update public.questions set flagged = true, flag_note = 'Uncertain fact: the subject expert must check the answer before publishing.' where id in (select id from me_q where key in ('S3', 'C2Q1', 'C2Q3'));
commit;

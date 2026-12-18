-- ME Paper III (Technical, Pharmacy): BCSE 2012, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'pharmacy', 'Pharmacy' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'pharmacy') is null then raise exception 'unknown specialisation pharmacy'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'An antidote for opioids (narcotic analgesics) is', null, 'Naloxone is a pure opioid antagonist that reverses opioid respiratory depression; acetylcysteine and methionine are paracetamol antidotes.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Pharmacy", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Methionine', false, 1), ('B', 'Naloxone', true, 2), ('C', 'Diazepam', false, 3), ('D', 'Acetylcysteine', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The maintenance dose of Digoxin is usually given once a day because', null, 'Digoxin''s long half-life (about 36-48 hours in normal renal function) allows once-daily maintenance dosing.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Pharmacy", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'It has short half life', false, 1), ('B', 'It has no half life', false, 2), ('C', 'None of the above', false, 3), ('D', 'It has long half life', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which one of the following is a centrally acting antihypertensive drug?', null, 'Methyldopa is converted to alpha-methylnoradrenaline, which stimulates central alpha-2 receptors and lowers sympathetic outflow.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Pharmacy", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Methyldopa', true, 1), ('B', 'Propranolol', false, 2), ('C', 'Sodium Nitroprusside', false, 3), ('D', 'Hydralazine', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which one of the following is NOT a calcium channel blocker?', null, 'Losartan is an angiotensin II (AT1) receptor blocker; the others block L-type calcium channels.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Pharmacy", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Nifedipine', false, 1), ('B', 'Verapamil', false, 2), ('C', 'Losartan', true, 3), ('D', 'Amlodipine', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Salbutamol is a', null, 'Salbutamol is a short-acting beta-2 agonist (reliever) acting within minutes for 4-6 hours.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Pharmacy", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Long-acting beta 2 agonist', false, 1), ('B', 'Short-acting anti-muscarinic brochodialator', false, 2), ('C', 'Short-acting beta 2 agonist', true, 3), ('D', 'Long-acting anti-muscarinic bronchodialator', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'All are examples of Atypical anti-psychotic drugs, except', null, 'Amitriptyline is a tricyclic antidepressant, not an antipsychotic.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Pharmacy", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Risperidone', false, 1), ('B', 'Olanzepine', false, 2), ('C', 'Quetiapine', false, 3), ('D', 'Amitryptylline', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Chlorpromazine has
1. Risk of contact sensitization, therefore tablets should not be crushed and liquid preparations handled carefully
2. Risk of loosing potency at room temperature, therefore needs cold storage.
3. No risk of contact sensitization.', null, 'Chlorpromazine can cause contact sensitisation, so tablets are not crushed and solutions are handled with care; it does not need cold storage.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Pharmacy", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1&2 only', false, 1), ('B', '2& 3 only', false, 2), ('C', '1 only', true, 3), ('D', '3 only', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is a second line treatment in HIV infection?', null, 'Second-line ART is two NRTIs plus a ritonavir-boosted protease inhibitor.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Pharmacy", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2NRTIs+ NNRTIs', false, 1), ('B', '1NRTIs+2NNRTIs', false, 2), ('C', '2NRTIs+PIs', true, 3), ('D', '1NRTIs+NNRTIs', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'All of the following are aminoglycosides, except', null, 'Erythromycin is a macrolide; gentamicin, streptomycin and neomycin are aminoglycosides.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Pharmacy", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Streptomycin', false, 1), ('B', 'Erythromycin', true, 2), ('C', 'Neomycin', false, 3), ('D', 'Gentamycin', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Why is Insulin given by injection?', null, 'Insulin is a peptide digested by gastrointestinal proteolytic enzymes, so oral insulin is inactivated.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Pharmacy", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Insulin is inactivated by gastrointestinal enzymes', true, 1), ('B', 'Insulin oral preparations cannot be manufactured', false, 2), ('C', 'None above', false, 3), ('D', 'It irritates the Gastro-intestinal tract', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In an elderly suffering from Diabetes why should Glibenclamide be avoided?', null, 'Glibenclamide is long acting with active metabolites renally cleared, so the elderly are at greater risk of prolonged hypoglycaemia.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Pharmacy", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Glibenclamide is long acting and is associated with lesser risk of Hypoglycaemia.', false, 1), ('B', 'Glibenclamide is short acting and is associated with greater risk of Hypoglycaemia.', false, 2), ('C', 'Glibenclamide is short acting and is associated with lesser risk of Hypoglycaemia.', false, 3), ('D', 'Glibenclamide is long acting and is associated greater risk of Hypoglycaemia.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'You see a prescription in your dispensary requesting for Torasemide 20mg but you have Furosemide 40mg in your Formulary. Which of the following factors you would consider while performing the therapeutic substitution?
1) Only Pharmacokinetic parameters of the drugs
2) Only Pharmacodynamic parameters of the drugs
3) Both the Pharmacokinetic and Pharmacodynamic parameters of the drugs
4) Patient factors', null, 'A therapeutic substitution weighs both pharmacokinetic and pharmacodynamic differences (e.g. torasemide 20 mg is roughly equivalent to furosemide 40 mg) and patient factors such as renal function.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Pharmacy", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '3 & 4 only', true, 1), ('B', '2 only', false, 2), ('C', '1& 4 only', false, 3), ('D', '1 only', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'One of the employees in your dispensary reports that Ibuprofen 400mg tablet, batch no. BNA 142 has dark spots and has foul smell. You also find out that your dispensary does not have any other batch of Ibuprofen in stock. As the Pharmacist In charge, what would you do?
1) Fill in the product defect form send to the Drug Regulatory Authority
2) With hold the use of the product
3) Inform all prescribers in your hospital about the Quality problem and stock status.
4) Inform the Drugs Vaccines & Equipment Division that your stock as problem and you will need replenishment.', null, 'Withhold the batch, report the defect to the regulator, inform prescribers, and arrange replacement stock from the central store.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Pharmacy", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1, 2 & 3 only', false, 1), ('B', '1, 2, 3 & 4', true, 2), ('C', '2 & 3 only', false, 3), ('D', '1& 2 only', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'As per the National STI guideline the treatment for Chancroid is', null, 'WHO STI guidance lists ceftriaxone 250 mg IM single dose (or azithromycin 1 g single dose) for chancroid.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Pharmacy", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Ceftriaxone 250mg IM single dose.', true, 1), ('B', 'Metronidazole 400mg orally b.i.d for 7 days', false, 2), ('C', 'Benzathine penicillin 2.4 million units IM single dose', false, 3), ('D', 'Doxycycline 100mg orally b.i.d for 14 days', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'You see a prescription written Hydrochlorothiazide 12.5mg o.d and the strength available in your Formulary is 25mg. What would be your most appropriate counseling point to the patient?', null, 'The most complete counselling names the drug and strength, the half-tablet dose and morning timing (to avoid night-time diuresis).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Pharmacy", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Take this tablet in the morning', false, 1), ('B', 'Take half a tablet of Hydrochlorothiazide 25mg in the morning.', true, 2), ('C', 'Take this tablet once a day', false, 3), ('D', 'Take half a tablet of once a day', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the usual adult dose of Cloxacillin?', null, 'Cloxacillin is given 500 mg every 6 hours (q.i.d.), ideally on an empty stomach.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Pharmacy", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '500mg q.i.d.', true, 1), ('B', '500mg t.i.d.', false, 2), ('C', '250mg t.i.d', false, 3), ('D', '250mg b.i.d.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Patients taking Warfarin should avoid', null, 'Cranberry juice may potentiate warfarin and raise the INR, so large amounts are avoided.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Pharmacy", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Crane berry juice', true, 1), ('B', 'Grape fruit juice', false, 2), ('C', 'None above', false, 3), ('D', 'Orange juice', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'As per the National Guideline for treatment & management of HIV/AIDS, second line treatment is:', null, 'Second-line ART uses a boosted PI: zidovudine + lamivudine + lopinavir/ritonavir; the other options are first-line NNRTI regimens.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Pharmacy", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'AZT+3TC+NVP', false, 1), ('B', 'AZT+3TC+EFV', false, 2), ('C', 'TDF+3TC+NVP', false, 3), ('D', 'AZT+3TC+LVP/r', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Estimation of drugs required for a given period is undertaken for the following reasons:
1) To avoid theft/pilferage.
2) To avoid stock outs.
3) To attract more patients to visit the centre.
4) To prevent excess stock and therefore wastage through expiry.', null, 'Quantification aims to avoid stock-outs and to prevent overstock and expiry.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Pharmacy", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1 only', false, 1), ('B', '1 & 3 only.', false, 2), ('C', '2 & 4 only.', true, 3), ('D', 'None above', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'When receiving drugs at the health centre, ensure that:
1) All the drugs are coming from district hospital stores.
2) Drugs received are not expired.
3) Quantity issued corresponds to quantity indicated on the stores requisition/delivery form.
4) The drug box is opened when those delivering are gone.', null, 'Check expiry dates and that the quantity received matches the requisition/ delivery note, in the presence of the deliverer.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Pharmacy", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '3 & 4 only', false, 1), ('B', '2 & 3 only', true, 2), ('C', '1& 2 only', false, 3), ('D', '1& 4 only', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Essential drugs are:', null, 'Essential medicines satisfy priority health needs and should be available at all times, of assured quality, at an affordable price.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Pharmacy", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Those that do not satisfy most health care needs', false, 1), ('B', 'Of good quality and available at all times', true, 2), ('C', 'Always given in their brand names', false, 3), ('D', 'Usually not affordable.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Efficient management of drugs will:
1. Ensure constant supply.
2. Minimize wastage of resources.
3. Maximize adverse effects of drugs.', null, 'Good drug management ensures a constant supply and minimises waste; it does not increase adverse effects.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Pharmacy", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1, 2 & 3', false, 1), ('B', '1& 3 only', false, 2), ('C', '1& 2 only', true, 3), ('D', '1 only', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Buffer stock is:
1) The same as request quantity
2) Security stock
3) Expired stock', null, 'Buffer (safety/ security) stock is kept to cover delays and demand variation.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Pharmacy", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1& 2 only', false, 1), ('B', '2& 3 only', false, 2), ('C', '2 only', true, 3), ('D', '1 only', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'What are the key counselling points for patients administering eye drops? (5 marks)', '1. Wash hands before and after use; check the label (right eye/ both eyes), expiry date and that the solution is clear; shake suspensions. 2. Tilt the head back or lie down, gently pull the lower eyelid down to make a pocket and look up. 3. Hold the bottle above the eye without letting the tip touch the eye, lashes or fingers (to avoid contamination) and squeeze one drop into the pocket; one drop is enough as the eye holds only about one drop. 4. Close the eye gently (do not squeeze or blink rapidly) and press a finger on the inner corner of the eye for 1-2 minutes: this keeps the drug in the eye and reduces absorption into the body (important with beta-blocker drops such as timolol). Wipe away excess. 5. If more than one type of drop is used, wait at least 5 minutes between them, and apply eye ointment last. 6. Remove soft contact lenses before use (preservatives such as benzalkonium chloride bind to them) and wait about 15 minutes before reinserting. 7. Replace the cap at once; store as directed (some, such as latanoprost before opening, in the fridge); discard the bottle about 4 weeks after opening; never share eye drops. 8. Expect brief stinging or blurred vision - do not drive until vision clears; report pain, redness or vision changes.', null, '[{"point": "Hygiene: wash hands; do not touch the dropper tip to the eye or any surface; check name, expiry and clarity; shake suspensions", "marks": 1}, {"point": "Technique: tilt head back, pull down lower lid to form a pocket, look up, instil one drop, close the eye gently", "marks": 1.5}, {"point": "After instillation: press on the inner corner of the eye (nasolacrimal occlusion) 1-2 minutes, do not blink hard, wipe excess", "marks": 1}, {"point": "Several drops: wait about 5 minutes between different drops (ointment last); remove soft contact lenses and wait 15 minutes", "marks": 1}, {"point": "Storage and discard: keep cap closed, store as labelled, discard about 4 weeks after opening; temporary blurring/ stinging; do not share", "marks": 0.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Pharmacy", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'S2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'S2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'When and how was the Essential Drugs Program established? Mention two mandates of the Essential Drugs Program. (5 marks)', 'When: Bhutan''s Essential Drugs Programme (EDP) was instituted in 1986 by the Ministry of Health. How: before 1986 the health system faced poor availability of medicines, medicines of doubtful quality, irrational prescribing and high costs. Following the WHO essential drugs concept (first WHO Model List 1977) and the primary health care approach of Alma-Ata (1978), the Ministry, with technical support from WHO and development partners, created the programme around a national essential drugs list selected by an expert committee, standard treatment guidelines, central procurement through competitive tendering and distribution through the medical stores to all health facilities, free of charge to patients. Until the Drug Regulatory Authority was set up, the EDP also issued technical clearances for the sale and distribution of medicines. Mandates (any two): (1) ensure the availability and accessibility of safe, efficacious, good-quality essential medicines at every level of the health system at all times; (2) promote the rational use of medicines by prescribers, dispensers and patients (training, guidelines, formulary); (3) efficient selection, quantification, procurement, storage and distribution so that resources are not wasted; (4) quality assurance of medicines supplied.', null, '[{"point": "When: 1986, under the Ministry of Health, following the WHO essential drugs concept (1977 WHO list, Alma-Ata 1978)", "marks": 1.5}, {"point": "How: set up with WHO (and donor) support to solve poor availability, doubtful quality, irrational use and high cost; based on an essential drugs list, central procurement and distribution", "marks": 1.5}, {"point": "Mandates (any two): ensure availability and accessibility of safe, effective, good-quality essential medicines at all levels; promote rational use (prescribing, dispensing, use); efficient selection, quantification, procurement, storage and distribution; quality assurance/ regulation until the DRA", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "flag", "issues": ["Source: Ministry of Health Bhutan, National Drug Policy 2007 https://moh.gov.bt/wp-content/uploads/2025/01/National-Drug-Policy-2007.pdf", "EDP instituted 1986 (most sources; one secondary source says 1987); the exact founding partners could not be confirmed.", "Uncertain: a fact in this answer could not be confirmed from a reliable source; the subject expert must check it before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Pharmacy", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'S3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'S3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Mention in points the functions of a Hospital Therapeutic Committee. (5 marks)', 'The Drug and Therapeutics Committee (DTC) of a hospital: 1. Advises the hospital management and staff on all matters of medicine use. 2. Selects cost-effective, safe medicines and maintains the hospital formulary (based on the national essential medicines list); reviews requests to add or delete medicines. 3. Develops or adapts standard treatment guidelines and medicine policies - antibiotic policy, generic and therapeutic substitution, restricted or reserve medicines, handling of samples and promotion. 4. Assesses medicine use to find problems (drug use evaluation, prescribing indicator studies, ABC/VEN analysis) and takes action - training, audits and feedback. 5. Promotes medication safety: monitors and reports adverse drug reactions and medication errors, and acts on them. 6. Supports antimicrobial stewardship and infection control. 7. Educates staff and provides drug information. 8. Advises on quantification, budget and quality problems of medicines.', null, '[{"point": "Selects medicines and maintains the hospital formulary/ essential medicines list; evaluates new drug requests", "marks": 1}, {"point": "Develops and adopts standard treatment guidelines and policies (antibiotic policy, substitution, restricted drugs)", "marks": 1}, {"point": "Monitors and promotes rational use: drug use evaluation, prescription audits, antimicrobial stewardship", "marks": 1}, {"point": "Medication safety: ADR and medication error monitoring and reporting, pharmacovigilance", "marks": 1}, {"point": "Education of staff, drug information, advising on budget/ procurement and quality problems", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Pharmacy", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'S4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'S4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 1
Mr. Sonam, a 48 year old man, was identified by his doctor as having a resting blood pressure of 162/92mmHg. He was reasonably in good health and purchased Ibuprofen 400mg, which he took up to three times daily for arthritis type pain when necessary. He weighed 95 Kgs, was 5'' 7" tall, and had a resting pulse rate of 82 beats per minute (bpm). He smoked 15 cigarettes per day and drank at least 1 bottle on 4 nights each week.

1. Why is it important to control blood pressure?
2. How would you assess Mr. Sonam''s Cardiovascular (CVD) risk? (10 marks)', '1. Hypertension is usually symptomless but steadily damages blood vessels and organs. Uncontrolled blood pressure is a major cause of stroke, coronary heart disease and myocardial infarction, heart failure (through left ventricular hypertrophy), chronic kidney disease, hypertensive retinopathy, peripheral arterial disease and vascular dementia. Lowering BP by about 10 mmHg systolic reduces strokes by roughly a third and coronary events by about a fifth, so control prevents disability and early death. 2. CVD risk assessment: first list his risk factors - male, 48 years, smokes 15 cigarettes a day, obese (BMI = 95/1.70^2 ≈ 33 kg/m2), heavy alcohol intake (a bottle on 4 nights a week), BP 162/92, and regular ibuprofen (raises BP). Then measure total and HDL cholesterol and blood glucose/ HbA1c (diabetes status), and check for target-organ damage (ECG for LVH, urine albumin, serum creatinine/ eGFR, fundoscopy). Enter age, sex, smoking, systolic BP, cholesterol and diabetes status into a validated tool - in Bhutan the WHO/ISH (WHO 2019 South-East Asia) risk charts used in the PEN programme, or Framingham/ QRISK - to give his 10-year risk of a heart attack or stroke (e.g. ≥20% high). Family history of premature CVD is also asked.', null, '[{"point": "1. Uncontrolled BP damages target organs: stroke, coronary heart disease/ MI, heart failure, LVH, chronic kidney disease, retinopathy, peripheral arterial disease, dementia; control reduces these events and death", "marks": 4}, {"point": "2. List his risk factors (age, male, smoker, obesity BMI ~33, heavy alcohol, raised BP, NSAID use); measure lipids, glucose/ HbA1c; use a risk chart (WHO/ISH or WHO 2019 CVD risk charts, Framingham/ QRISK) to estimate 10-year risk; look for target-organ damage (ECG, urine, eGFR)", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Pharmacy", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2012-case1', 1, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 1
Mr. Sonam, a 48 year old man, was identified by his doctor as having a resting blood pressure of 162/92mmHg. He was reasonably in good health and purchased Ibuprofen 400mg, which he took up to three times daily for arthritis type pain when necessary. He weighed 95 Kgs, was 5'' 7" tall, and had a resting pulse rate of 82 beats per minute (bpm). He smoked 15 cigarettes per day and drank at least 1 bottle on 4 nights each week.

3. According to the current guidelines, should Mr. Sonam be treated for hypertension?
4. What non-drug approaches can Mr. Sonam adopt to reduce his blood pressure and/ his CVD risks, and why are these important? (12 marks)', '3. Yes. After confirming the reading (repeat clinic readings, or home/ ambulatory monitoring), a systolic BP of 160 mmHg or more (stage 2 hypertension) is an indication to start antihypertensive medicine in addition to lifestyle advice; his several risk factors make his overall CVD risk high, which also supports drug treatment. (Current WHO 2021 guidance recommends medicines for confirmed BP ≥140/90 mmHg.) 4. Non-drug measures: stop smoking - the single most effective way to reduce his CVD risk (offer counselling and nicotine replacement); reduce alcohol to within safe limits, as heavy drinking raises BP and causes arrhythmias and liver disease; lose weight (about 1 mmHg fall per kg lost); reduce salt to under 5 g a day and eat a diet rich in fruit, vegetables and low-fat dairy with less saturated fat (DASH); take regular aerobic exercise, e.g. brisk walking 30 minutes on most days; stop regular ibuprofen, which raises BP and causes fluid retention and kidney harm - use paracetamol or topical NSAIDs for his arthritis pain. These are important because together they can lower BP by 10-20 mmHg, improve the effect of medicines, reduce the number of tablets needed, and lower his overall risk of heart attack and stroke beyond BP alone.', null, '[{"point": "3. Yes: confirm with repeat readings/ ambulatory or home BP; BP ≥160/100 (stage 2) or ≥140/90 with high CVD risk → start drug treatment alongside lifestyle change", "marks": 4}, {"point": "4. Stop smoking; cut alcohol to safe limits; weight reduction; salt <5 g/day and DASH-type diet rich in fruit/ vegetables; regular aerobic exercise ~150 min/week; avoid regular NSAIDs (use paracetamol); each lowers BP by several mmHg and reduces CVD risk, may reduce number of drugs", "marks": 8}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Pharmacy", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2012-case1', 2, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 7.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 1
Mr. Sonam, a 48 year old man, was identified by his doctor as having a resting blood pressure of 162/92mmHg. He was reasonably in good health and purchased Ibuprofen 400mg, which he took up to three times daily for arthritis type pain when necessary. He weighed 95 Kgs, was 5'' 7" tall, and had a resting pulse rate of 82 beats per minute (bpm). He smoked 15 cigarettes per day and drank at least 1 bottle on 4 nights each week.

5. What first line treatment would be suitable for Mr. Sonam''s hypertension?
a. Name the drug.
b. Suggest a suitable initial dose, and any monitoring required.
c. What counseling would Mr. Sonam require? (12 marks)', 'a. First line for a 48-year-old non-diabetic man: a thiazide/ thiazide-like diuretic (hydrochlorothiazide), a long-acting calcium channel blocker (amlodipine) or an ACE inhibitor (enalapril) are all acceptable first-line classes (WHO 2021). A reasonable choice is amlodipine (no electrolyte monitoring, effective, once daily) or hydrochlorothiazide (cheap, on the essential list). b. Amlodipine 5 mg once daily, increased to 10 mg if needed after 2-4 weeks; or hydrochlorothiazide 12.5-25 mg each morning (check serum sodium, potassium, glucose, uric acid and creatinine at baseline and after 2-4 weeks); or enalapril 5 mg daily (check creatinine and potassium in 1-2 weeks). Monitor blood pressure every 2-4 weeks until the target is reached, then every 3-6 months; check side effects and adherence. c. Counselling: what hypertension is and that it needs long-term treatment even without symptoms; take one tablet at the same time each day (diuretic in the morning); do not stop suddenly or double a missed dose; possible side effects - ankle swelling, flushing and headache with amlodipine; passing more urine, dizziness and gout with diuretics; dry cough with ACE inhibitors - and to report them; rise slowly to avoid dizziness; avoid ibuprofen and other NSAIDs and decongestants; continue the lifestyle changes (smoking, alcohol, salt, weight, exercise); keep follow-up appointments and have BP checked regularly.', null, '[{"point": "a. A thiazide-like diuretic (e.g. hydrochlorothiazide) or a calcium channel blocker (amlodipine) or ACE inhibitor (enalapril) - with justification for this patient", "marks": 3}, {"point": "b. Dose: e.g. amlodipine 5 mg once daily (or HCTZ 12.5-25 mg mane, enalapril 5 mg daily); monitor BP every 2-4 weeks until controlled, electrolytes and renal function (diuretic/ ACEi), side effects, adherence", "marks": 4}, {"point": "c. Counselling: purpose, take daily even if well, timing, side effects (ankle swelling/ flushing; diuresis; cough), avoid NSAIDs, lifestyle, follow-up, do not stop suddenly", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Pharmacy", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2012-case1', 3, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 7.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 1
Mr. Sonam, a 48 year old man, was identified by his doctor as having a resting blood pressure of 162/92mmHg. He was reasonably in good health and purchased Ibuprofen 400mg, which he took up to three times daily for arthritis type pain when necessary. He weighed 95 Kgs, was 5'' 7" tall, and had a resting pulse rate of 82 beats per minute (bpm). He smoked 15 cigarettes per day and drank at least 1 bottle on 4 nights each week.

6. What target blood pressure is appropriate for Mr. Sonam?
7. What other investigations, if any might be appropriate for Mr. Sonam as a patient newly diagnosed with hypertension? (8 marks)', '6. Target: below 140/90 mmHg for an uncomplicated patient of his age; many current guidelines (e.g. WHO 2021 for high-risk patients, ESC/ ISH) aim for below 130/80 mmHg if tolerated. 7. Investigations for a newly diagnosed hypertensive: urine dipstick for protein and blood, and urine albumin-creatinine ratio; serum creatinine with eGFR, sodium and potassium (baseline before diuretic/ ACE inhibitor); fasting glucose or HbA1c (diabetes); fasting lipid profile (for CVD risk and statin decision); 12-lead ECG (left ventricular hypertrophy, ischaemia, arrhythmia); fundoscopy for retinopathy; liver function tests including GGT because of his heavy alcohol use; uric acid; and echocardiography or tests for secondary hypertension (e.g. renal ultrasound) if the history or results suggest them.', null, '[{"point": "6. Below 140/90 mmHg (ideally <130/80 if tolerated, per newer guidelines)", "marks": 2}, {"point": "7. Urine for protein/ albumin and blood; serum creatinine/ eGFR and electrolytes; fasting glucose/ HbA1c; lipid profile; ECG (LVH, arrhythmia); fundoscopy; liver function/ GGT (alcohol); consider echocardiogram and secondary causes if indicated", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Pharmacy", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2012-case1', 4, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 1
Mr. Sonam, a 48 year old man, was identified by his doctor as having a resting blood pressure of 162/92mmHg. He was reasonably in good health and purchased Ibuprofen 400mg, which he took up to three times daily for arthritis type pain when necessary. He weighed 95 Kgs, was 5'' 7" tall, and had a resting pulse rate of 82 beats per minute (bpm). He smoked 15 cigarettes per day and drank at least 1 bottle on 4 nights each week.

8. Should Mr. Sonam be initiated on aspirin and a statin? (8 marks)', 'Aspirin: Mr. Sonam has no established cardiovascular disease, so aspirin would be for primary prevention. Current evidence shows that for primary prevention the reduction in heart attacks is largely offset by an increased risk of gastrointestinal and intracranial bleeding, and his alcohol intake and ibuprofen use add to the bleeding risk; uncontrolled BP also raises the risk of haemorrhagic stroke. So aspirin is not routinely recommended; it might be considered only in a patient at very high risk once BP is controlled and bleeding risk is low. Statin: the decision depends on his total CVD risk and lipids. With smoking, obesity, hypertension and male sex his 10-year risk is likely to be high (e.g. ≥10-20% on the WHO charts), so a statin such as atorvastatin 10-20 mg (or simvastatin 20-40 mg at night) is recommended once the lipid profile and risk score confirm it, with baseline liver function, counselling about muscle pain, and continued lifestyle change.', null, '[{"point": "Aspirin: not routinely for primary prevention - bleeding risk outweighs benefit (also on NSAIDs, alcohol); consider only if very high risk and BP controlled", "marks": 4}, {"point": "Statin: yes if 10-year CVD risk high (e.g. ≥10-20%) or lipids raised - e.g. atorvastatin 10-20 mg nightly; decide after lipid result and risk score", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Pharmacy", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2012-case1', 5, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C1Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 2
Mr. Lepo, a 50 year oldman came to the hospital complaining of increased tiredness over the last few weeks. He also complained of feeling thirsty and of going to the toilet frequently to urinate, especially during the night, which was unusual for him. His late mother had history of type 2 diabetes.
His random blood sugar was 11.5 mmol/L and his blood pressure (BP) 156/90mmHg.
His fasting glucose was reported as 8.1 mmol/L (reference range 6.0-7.0). Mr. Lepo admitted to smoking 20-30 cigarettes per day, drinking 400ml of alcohol a week, eats lots of sugary and fatty foods and doing little physical activity. He was obese, with weight of 105 kg (body mass index 32). His BP was 152/96 mmHg. The dietician advised Mr. Lepo to modify his diet and to increase his physical activity. A follow up after 1 month was scheduled.
After 1 month, his BP was 158/96 mmHg, weight 103 Kgs. His serum biochemistry and haematology results were normal except the following: HbA1c 8.6% (reference range 6.5-7.5%); Estimated Glomerular Filtration rate (eGFR) 71 ml/min/1.73m2 (chronic kidney disease stage 2 if there is evidence of existing renal disease); Total cholesterol 6.1 mmol/L (<4); HDL 0.9 mmol/L (>1.2) and Triglycerides 3.0 mmol/L (<2.3).
Month 4 Mr. Sonam attended his 3 month review. His current medications are: Aspirin 75mg tablet; Enalapril 5mg tablet; Atorvastatin 10mg tablet. His BP reduced to 144/88mmHg. Weight reduced to 101 Kgs. His HbA1c was 8.2%.

1. What risk factors does Mr. Lepo have for development of type 2 diabetes?
2. What are the management priorities for Mr. Lepo? (10 marks)', '1. Risk factors: first-degree family history (his mother had type 2 diabetes); age 50; obesity (105 kg, BMI 32), especially central; physical inactivity; a diet high in sugar and fat; heavy smoking (20-30 a day increases insulin resistance); alcohol; and hypertension (part of the metabolic syndrome). 2. Management priorities: confirm the diagnosis (fasting glucose ≥7.0 mmol/L with symptoms, or repeat test/ HbA1c ≥6.5%); relieve symptoms and lower blood glucose - lifestyle change first, then metformin; control blood pressure (target below 140/90, or 130/80); reduce his overall cardiovascular risk - stop smoking, check lipids and start a statin; weight reduction; screen for complications at baseline (eyes, kidneys - urine albumin, eGFR, feet, ECG); and structured education on diabetes self-care, diet, monitoring and follow-up.', null, '[{"point": "1. Family history (mother), age ~50, obesity BMI 32, physical inactivity, high sugar/ fat diet, smoking, alcohol, hypertension", "marks": 4}, {"point": "2. Confirm diagnosis; glycaemic control (lifestyle then metformin); BP control; CVD risk reduction (stop smoking, lipids, statin); weight loss; screen for complications; education/ self-care", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Pharmacy", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2012-case2', 1, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 2
Mr. Lepo, a 50 year oldman came to the hospital complaining of increased tiredness over the last few weeks. He also complained of feeling thirsty and of going to the toilet frequently to urinate, especially during the night, which was unusual for him. His late mother had history of type 2 diabetes.
His random blood sugar was 11.5 mmol/L and his blood pressure (BP) 156/90mmHg.
His fasting glucose was reported as 8.1 mmol/L (reference range 6.0-7.0). Mr. Lepo admitted to smoking 20-30 cigarettes per day, drinking 400ml of alcohol a week, eats lots of sugary and fatty foods and doing little physical activity. He was obese, with weight of 105 kg (body mass index 32). His BP was 152/96 mmHg. The dietician advised Mr. Lepo to modify his diet and to increase his physical activity. A follow up after 1 month was scheduled.
After 1 month, his BP was 158/96 mmHg, weight 103 Kgs. His serum biochemistry and haematology results were normal except the following: HbA1c 8.6% (reference range 6.5-7.5%); Estimated Glomerular Filtration rate (eGFR) 71 ml/min/1.73m2 (chronic kidney disease stage 2 if there is evidence of existing renal disease); Total cholesterol 6.1 mmol/L (<4); HDL 0.9 mmol/L (>1.2) and Triglycerides 3.0 mmol/L (<2.3).
Month 4 Mr. Sonam attended his 3 month review. His current medications are: Aspirin 75mg tablet; Enalapril 5mg tablet; Atorvastatin 10mg tablet. His BP reduced to 144/88mmHg. Weight reduced to 101 Kgs. His HbA1c was 8.2%.

3. Outline a pharmaceutical care plan for the initial management of Mr. Sonam? (8 marks)', '(The question names Mr. Sonam; it refers to Mr. Lepo.) A pharmaceutical care plan: 1. Problem list - newly diagnosed type 2 diabetes with symptoms; raised BP; probable dyslipidaemia; obesity; heavy smoking; alcohol; poor diet and inactivity. 2. Goals - relieve symptoms, HbA1c about 7% or lower, fasting glucose 4-7 mmol/L, BP below 140/90 (ideally 130/80), lower LDL cholesterol, weight loss of 5-10%, stop smoking, prevent complications. 3. Interventions - reinforce dietitian advice and exercise; smoking cessation support; when needed start metformin 500 mg once or twice daily with meals and titrate; an ACE inhibitor for BP (renal protection); a statin for CVD risk; avoid medicines that worsen glucose or BP. 4. Monitoring - blood glucose (self-monitoring if available), HbA1c every 3 months, BP at each visit, weight, renal function and potassium, lipids, liver function, side effects and adherence; annual eye, foot and urine albumin screening. 5. Education - what diabetes is, hypoglycaemia (if sulfonylurea added), sick-day rules, foot care, importance of follow-up. 6. Communicate the plan to the doctor and document it.', null, '[{"point": "Identify problems: new T2DM, hypertension, dyslipidaemia risk, smoking, obesity, alcohol", "marks": 2}, {"point": "Goals: HbA1c ≤7%, BP <140/90 (130/80), LDL lowering, weight loss, smoking cessation", "marks": 2}, {"point": "Plan: lifestyle advice; drug choices (metformin, ACEi, statin) with doses; monitoring (glucose, HbA1c 3-monthly, BP, renal function, lipids); education and adherence; follow-up/ referral", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Pharmacy", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2012-case2', 2, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 2
Mr. Lepo, a 50 year oldman came to the hospital complaining of increased tiredness over the last few weeks. He also complained of feeling thirsty and of going to the toilet frequently to urinate, especially during the night, which was unusual for him. His late mother had history of type 2 diabetes.
His random blood sugar was 11.5 mmol/L and his blood pressure (BP) 156/90mmHg.
His fasting glucose was reported as 8.1 mmol/L (reference range 6.0-7.0). Mr. Lepo admitted to smoking 20-30 cigarettes per day, drinking 400ml of alcohol a week, eats lots of sugary and fatty foods and doing little physical activity. He was obese, with weight of 105 kg (body mass index 32). His BP was 152/96 mmHg. The dietician advised Mr. Lepo to modify his diet and to increase his physical activity. A follow up after 1 month was scheduled.
After 1 month, his BP was 158/96 mmHg, weight 103 Kgs. His serum biochemistry and haematology results were normal except the following: HbA1c 8.6% (reference range 6.5-7.5%); Estimated Glomerular Filtration rate (eGFR) 71 ml/min/1.73m2 (chronic kidney disease stage 2 if there is evidence of existing renal disease); Total cholesterol 6.1 mmol/L (<4); HDL 0.9 mmol/L (>1.2) and Triglycerides 3.0 mmol/L (<2.3).
Month 4 Mr. Sonam attended his 3 month review. His current medications are: Aspirin 75mg tablet; Enalapril 5mg tablet; Atorvastatin 10mg tablet. His BP reduced to 144/88mmHg. Weight reduced to 101 Kgs. His HbA1c was 8.2%.

4. What dietary advice would you give to Mr. Lepo?
5. What information would you give Mr. Lepo about alcohol consumption now that he has diabetes? (10 marks)', '4. Diet: eat regular meals and do not skip meals; cut down sugar, sweets, sweetened drinks and juices; choose high-fibre, low-glycaemic carbohydrates (red/ brown rice, whole wheat, buckwheat, pulses) in controlled portions - fill half the plate with vegetables, a quarter with starch and a quarter with lean protein (lentils, fish, chicken); reduce saturated fat - fried food, butter, fatty meat, cheese and butter tea; use small amounts of vegetable oil; reduce salt (BP) to less than 5 g a day; eat fruit in moderation; aim for a calorie deficit to lose 5-10% of body weight. 5. Alcohol: he can drink only in moderation - no more than about 1-2 standard drinks a day and with alcohol-free days; never drink on an empty stomach, because alcohol blocks the liver''s glucose output and can cause hypoglycaemia hours later, especially if he later takes a sulfonylurea or insulin (the warning signs may be mistaken for drunkenness); alcohol is high in calories and hinders weight loss, raises triglycerides and blood pressure; avoid sugary mixers and sweet wines; heavy drinking with metformin increases the risk of lactic acidosis.', null, '[{"point": "4. Regular meals; reduce sugar/ sweet drinks and refined carbohydrate; high-fibre, low-glycaemic foods (brown/ red rice, whole grains, pulses); plenty of vegetables; reduce saturated fat/ fried food and salt; portion control for weight loss; lean protein; limit butter tea/ cheese", "marks": 6}, {"point": "5. Moderate/ limit alcohol (no more than 1-2 drinks, not daily); never on empty stomach - risk of delayed hypoglycaemia (esp. with sulfonylureas/ insulin); alcohol adds calories, raises TG and BP; avoid sugary mixers", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Pharmacy", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2012-case2', 3, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 2
Mr. Lepo, a 50 year oldman came to the hospital complaining of increased tiredness over the last few weeks. He also complained of feeling thirsty and of going to the toilet frequently to urinate, especially during the night, which was unusual for him. His late mother had history of type 2 diabetes.
His random blood sugar was 11.5 mmol/L and his blood pressure (BP) 156/90mmHg.
His fasting glucose was reported as 8.1 mmol/L (reference range 6.0-7.0). Mr. Lepo admitted to smoking 20-30 cigarettes per day, drinking 400ml of alcohol a week, eats lots of sugary and fatty foods and doing little physical activity. He was obese, with weight of 105 kg (body mass index 32). His BP was 152/96 mmHg. The dietician advised Mr. Lepo to modify his diet and to increase his physical activity. A follow up after 1 month was scheduled.
After 1 month, his BP was 158/96 mmHg, weight 103 Kgs. His serum biochemistry and haematology results were normal except the following: HbA1c 8.6% (reference range 6.5-7.5%); Estimated Glomerular Filtration rate (eGFR) 71 ml/min/1.73m2 (chronic kidney disease stage 2 if there is evidence of existing renal disease); Total cholesterol 6.1 mmol/L (<4); HDL 0.9 mmol/L (>1.2) and Triglycerides 3.0 mmol/L (<2.3).
Month 4 Mr. Sonam attended his 3 month review. His current medications are: Aspirin 75mg tablet; Enalapril 5mg tablet; Atorvastatin 10mg tablet. His BP reduced to 144/88mmHg. Weight reduced to 101 Kgs. His HbA1c was 8.2%.

6. How would you explain to Mr. Lepo why giving up smoking is so important, and how could you help him achieve this?
7. How long should Mr. Lepo be given to improve his glycaemic control through lifestyle measures before starting an oral hypoglycaemic agent? (10 marks)', '6. Explanation: diabetes already doubles his risk of heart attack and stroke; smoking on top of it multiplies the risk of coronary disease, stroke, peripheral arterial disease (foot ulcers and amputation), kidney disease and blindness, and it raises blood pressure and insulin resistance, making glucose harder to control. Stopping smoking is the single most effective step he can take, and benefits begin within weeks. Help: use the 5As (ask, advise, assess readiness, assist, arrange follow-up); set a quit date; identify triggers and coping strategies; involve family; offer nicotine replacement therapy (patch plus gum or lozenge) or, if prescribed, bupropion or varenicline; refer to a cessation service or quit line; review regularly and praise progress; warn about weight gain and manage it with diet. 7. Lifestyle measures are usually given about 3 months, with HbA1c rechecked, before starting an oral agent, provided he has no severe symptoms and glucose is not very high. Because he is symptomatic and his HbA1c is 8.6% after one month, many current guidelines (e.g. ADA, WHO PEN) would start metformin at diagnosis or at this review alongside lifestyle change.', null, '[{"point": "6. Why: smoking plus diabetes multiplies risk of heart attack, stroke, peripheral vascular disease/ amputation, kidney and eye disease; worsens insulin resistance and BP; How: brief advice (5As), set a quit date, behavioural support, nicotine replacement (patch, gum), bupropion/ varenicline, follow-up, quit line", "marks": 7}, {"point": "7. About 3 months of lifestyle measures (if HbA1c/ glucose not too high); start metformin earlier if symptomatic or HbA1c well above target - many guidelines start metformin at diagnosis", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Pharmacy", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2012-case2', 4, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 2
Mr. Lepo, a 50 year oldman came to the hospital complaining of increased tiredness over the last few weeks. He also complained of feeling thirsty and of going to the toilet frequently to urinate, especially during the night, which was unusual for him. His late mother had history of type 2 diabetes.
His random blood sugar was 11.5 mmol/L and his blood pressure (BP) 156/90mmHg.
His fasting glucose was reported as 8.1 mmol/L (reference range 6.0-7.0). Mr. Lepo admitted to smoking 20-30 cigarettes per day, drinking 400ml of alcohol a week, eats lots of sugary and fatty foods and doing little physical activity. He was obese, with weight of 105 kg (body mass index 32). His BP was 152/96 mmHg. The dietician advised Mr. Lepo to modify his diet and to increase his physical activity. A follow up after 1 month was scheduled.
After 1 month, his BP was 158/96 mmHg, weight 103 Kgs. His serum biochemistry and haematology results were normal except the following: HbA1c 8.6% (reference range 6.5-7.5%); Estimated Glomerular Filtration rate (eGFR) 71 ml/min/1.73m2 (chronic kidney disease stage 2 if there is evidence of existing renal disease); Total cholesterol 6.1 mmol/L (<4); HDL 0.9 mmol/L (>1.2) and Triglycerides 3.0 mmol/L (<2.3).
Month 4 Mr. Sonam attended his 3 month review. His current medications are: Aspirin 75mg tablet; Enalapril 5mg tablet; Atorvastatin 10mg tablet. His BP reduced to 144/88mmHg. Weight reduced to 101 Kgs. His HbA1c was 8.2%.

8. Which antihypertensive agent would be appropriate for Mr. Lepo and why?
9. Which oral anti-diabetic agent would you add and why? (12 marks)', '8. An ACE inhibitor such as enalapril (start 5 mg once daily and titrate to 10-20 mg) - or an angiotensin receptor blocker if he gets a dry cough - is the preferred antihypertensive in diabetes. It lowers BP, reduces albuminuria and slows diabetic nephropathy, reduces cardiovascular events and does not worsen glucose or lipids. His eGFR of 71 allows it; check creatinine and potassium 1-2 weeks after starting and after dose changes. If BP stays above target (144/88 at month 4), increase the enalapril dose or add a calcium channel blocker (amlodipine) or a thiazide. 9. Add metformin, because his HbA1c is still 8.2% after 4 months despite weight loss. Metformin is the first-line oral agent for overweight type 2 diabetes: it reduces hepatic glucose output and improves insulin sensitivity, does not cause weight gain or hypoglycaemia on its own, improves lipids, and reduced cardiovascular events and death in overweight patients in UKPDS. Start 500 mg once or twice daily with meals and increase slowly to 2 g a day to limit gastrointestinal side effects; eGFR 71 is safe (review dose if eGFR falls below 45; stop below 30). Counsel him about nausea and diarrhoea, alcohol, and recheck HbA1c in 3 months. A sulfonylurea (gliclazide) would be second line.', null, '[{"point": "8. ACE inhibitor (e.g. enalapril 5 mg, titrate) - or ARB if cough - protects kidneys (reduces albuminuria/ nephropathy), CVD benefit, metabolically neutral; eGFR 71 OK; monitor creatinine and K+", "marks": 6}, {"point": "9. Metformin (500 mg once/twice daily with meals, titrate to 2 g): first line, no weight gain or hypoglycaemia, reduces CV events (UKPDS); eGFR >45 safe; counsel GI effects; sulfonylurea/ others only as second line", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Pharmacy", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2012-case2', 5, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C2Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C2Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 7.0, 1 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Lactulose produces its laxative effect mainly by', null, 'Lactulose is not absorbed; colonic bacteria break it into organic acids and the osmotic load draws water into the bowel (effect in 48 hours).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'adding indigestible bulk fibre', false, 1), ('B', 'retaining water in the colon by osmosis', true, 2), ('C', 'softening stool as a surfactant', false, 3), ('D', 'stimulating the myenteric plexus', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Prednisolone is prescribed as 10 mg twice daily for 5 days, then 5 mg once daily for 4 days. How many 5 mg tablets are needed?', null, '10 mg = 2 tablets x 2 doses x 5 days = 20 tablets; then 1 tablet x 4 days = 4; total 24.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '24', true, 1), ('B', '30', false, 2), ('C', '20', false, 3), ('D', '28', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which TB preventive treatment regimen is a shorter WHO-recommended alternative to 6 months of daily isoniazid?', null, 'WHO lists 6H, 9H, 3HP, 1HP and 3HR as TB preventive treatment options.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: WHO consolidated guidelines on tuberculosis, Module 1: Prevention - TB preventive treatment https://www.who.int/publications/i/item/9789240001503"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Pyrazinamide plus ethambutol for 6 months', false, 1), ('B', 'Ethambutol daily for 1 month', false, 2), ('C', 'Streptomycin daily for 2 months', false, 3), ('D', 'Rifapentine plus isoniazid once weekly for 3 months (3HP)', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following antiretrovirals is a non-nucleoside reverse transcriptase inhibitor (NNRTI)?', null, 'Efavirenz (and nevirapine) are NNRTIs; zidovudine and tenofovir are NRTIs; lopinavir is a protease inhibitor.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Tenofovir', false, 1), ('B', 'Lopinavir', false, 2), ('C', 'Zidovudine', false, 3), ('D', 'Efavirenz', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which drug is so teratogenic that women of child-bearing age must follow a pregnancy prevention programme while taking it?', null, 'Oral isotretinoin causes severe birth defects; methyldopa and amoxicillin are used in pregnancy.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Paracetamol', false, 1), ('B', 'Isotretinoin', true, 2), ('C', 'Amoxicillin', false, 3), ('D', 'Methyldopa', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A woman taking a rifampicin-containing TB regimen wants contraception. Which method keeps its full effectiveness?', null, 'Rifampicin induces liver enzymes and lowers hormonal contraceptive levels (an effect lasting about 4 weeks after stopping); the copper IUD is not affected.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'N6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Progestogen-only pill', false, 1), ('B', 'Combined oral contraceptive pill', false, 2), ('C', 'Combined contraceptive patch', false, 3), ('D', 'Copper intrauterine device', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Aprepitant, used with ondansetron and dexamethasone for highly emetogenic chemotherapy, acts by blocking', null, 'Aprepitant is an NK1 receptor antagonist, effective especially against delayed nausea and vomiting.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'N7', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'neurokinin-1 (substance P) receptors', true, 1), ('B', 'histamine H1 receptors', false, 2), ('C', 'dopamine D2 receptors', false, 3), ('D', '5-HT3 receptors', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N7';
update public.questions set flagged = true, flag_note = 'Uncertain fact: the subject expert must check the answer before publishing.' where id in (select id from me_q where key in ('S3'));
insert into public.question_appearances (question_id, year, note) select q.id, 2012, 'Also asked in BCSE 2012 Main Examination, Technical Paper III, Pharmacy (2012 MCQ 19)' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'pharmacy') and q.ai_review->'source'->>'year' = '2016' and strpos(q.stem, 'Which of the following anticancer agent is associated with high incidences of') > 0 on conflict do nothing;
insert into public.question_appearances (question_id, year, note) select q.id, 2012, 'Also asked in BCSE 2012 Main Examination, Technical Paper III, Pharmacy (2012 SAQ 1)' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'pharmacy') and q.ai_review->'source'->>'year' = '2019' and strpos(q.stem, 'Describe the steps involved in use of Metered Dose Inhalation (MDI) device.') > 0 on conflict do nothing;
commit;

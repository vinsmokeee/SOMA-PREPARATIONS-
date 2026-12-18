-- ME Paper III (Technical, Pharmacy): BCSE 2019, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'pharmacy', 'Pharmacy' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'pharmacy') is null then raise exception 'unknown specialisation pharmacy'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the purported advantage of Tenfovir alafenamide (TAF) over Tenofovir disoproxil fumarate (TDF)?', null, 'TAF gives much lower plasma tenofovir levels, so less kidney and bone toxicity than TDF.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Pharmacy", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Additional activity against Hepatitis C virus.', false, 1), ('B', 'Longer half life.', false, 2), ('C', 'Demonstrated safety in Children below 10 years.', false, 3), ('D', 'Less risk of nephrotoxicity.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is NOT an indication of metformin?', null, 'Metformin needs endogenous insulin; it is not a treatment for type 1 diabetes (used off-label in PCOS-related infertility and for weight in some cases).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Pharmacy", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Infertility', false, 1), ('B', 'Obesity', false, 2), ('C', 'Type II diabetes', false, 3), ('D', 'Type I diabetes', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the elimination half life of warfarin based the general population pharmacokinetics?', null, 'Warfarin half-life is about 20-60 hours (mean about 40 h).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Pharmacy", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '6 - 12 hrs', false, 1), ('B', '24 - 60 hrs', true, 2), ('C', '12 - 24 hrs', false, 3), ('D', '2 - 6hrs', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following anti-asthmatic agents is not effective as an inhalation?', null, 'Theophylline/ aminophylline are given orally or IV; methylxanthines are not effective by inhalation.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Pharmacy", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Beta agonist', false, 1), ('B', 'Methylxanthines', true, 2), ('C', 'Steroids', false, 3), ('D', 'Antimuscarinic agent', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following adrenergic agonist is cardioselective?', null, 'Dobutamine acts mainly on cardiac beta-1 receptors.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Pharmacy", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Phenylephrine', false, 1), ('B', 'Isoprenaline', false, 2), ('C', 'Epinephrine', false, 3), ('D', 'Dobutamine', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following macrolides has a good activity against Helicobacter pylori?', null, 'Clarithromycin is the macrolide used in H. pylori eradication regimens.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Pharmacy", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Azithromycin', false, 1), ('B', 'Roxithromycin', false, 2), ('C', 'Clarithromycin', true, 3), ('D', 'Erythromycin', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the general dosing recommendation for polymixin B, when given intravenously?', null, 'Polymyxin B label: 15,000-25,000 units/kg/day IV, divided every 12 hours.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Pharmacy", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '15,000-25000units/kg/day once daily.', false, 1), ('B', '15,000-25000units/kg/day in two divided doses.', true, 2), ('C', '25,000-50000 units/kg/day once daily.', false, 3), ('D', '25,000-50000 units/kg/day in two divided doses.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the serum trough level recommended for gentamicin?', null, 'With conventional (multiple daily) dosing the gentamicin trough should be below 2 mg/L (about 1-2 mg/L or less); higher troughs mean nephro/ ototoxicity risk.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Pharmacy", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2-4mg/L', false, 1), ('B', '4-12mg/L', false, 2), ('C', '1-2mg/L', true, 3), ('D', '4-8mg/L', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following conditions is once daily dosing of gentamicin NOT recommended?', null, 'Once-daily (extended-interval) aminoglycoside dosing is not recommended for enterococcal/ streptococcal endocarditis (synergy dosing), pregnancy, burns, severe renal failure.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Pharmacy", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Endocarditis', true, 1), ('B', 'Urinary tract infection', false, 2), ('C', 'Septicaemia', false, 3), ('D', 'Pneumonia', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following conditions is deficiency of α1-antitrypsin a risk factor?', null, 'Alpha-1 antitrypsin deficiency causes early panacinar emphysema (COPD).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Pharmacy", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Sinusitis', false, 1), ('B', 'Quinsy', false, 2), ('C', 'Chronic obstructive lung disease', true, 3), ('D', 'Asthma', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'All of the following drugs affect the renin-angiotensin aldosterone system, EXCEPT', null, 'Methyldopa is a central alpha-2 agonist; aliskiren (renin), enalapril (ACE) and losartan (AT1) act on the RAAS.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Pharmacy", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Methyldopa', true, 1), ('B', 'Aliskiren', false, 2), ('C', 'Enalapril', false, 3), ('D', 'Losartan', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is not an indication of cholinesterase inhibitors?', null, 'Cholinesterase inhibitors worsen Parkinsonian symptoms; uses are reversal of neuromuscular block, Alzheimer''s dementia, myasthenia gravis.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Pharmacy", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Dementia', false, 1), ('B', 'Parkinson’s disease', true, 2), ('C', 'Myasthenia gravis', false, 3), ('D', 'Neuromuscular blockade', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following stage of cell division is vincristine specific to?', null, 'Vincristine binds tubulin and stops mitotic spindle formation (M phase).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Pharmacy", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'S phase', false, 1), ('B', 'G1 phase', false, 2), ('C', 'M phase', true, 3), ('D', 'Go phase', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following antibiotics is suitable for chemoprophylaxis of meningococcal meningitis in pregnant women?', null, 'A single IM dose of ceftriaxone is preferred in pregnancy; ciprofloxacin and rifampicin are avoided.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Pharmacy", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Ceftriaxone', true, 1), ('B', 'Ciprofloxacin', false, 2), ('C', 'Azithromycin', false, 3), ('D', 'Rifampicin', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following should be monitored when initiating sodium valproate?', null, 'Valproate can cause hepatotoxicity: check liver function before and during the first 6 months.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Pharmacy", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Thyroid function', false, 1), ('B', 'Cognitive funstions', false, 2), ('C', 'Liver function', true, 3), ('D', 'Renal function', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Following are some of the mechanism of actions attributed to anti-epileptic drugs:
I. Increase GABA transmission
II. Interfere with Glutamate release
III. Blocks voltage-gated Na+ channel
IV. Block T type Ca++ channels
Which of the above mechanism of actions are relevant to Lamotrigine?', null, 'Lamotrigine blocks voltage-gated sodium channels and reduces glutamate release.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Pharmacy", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'II & IV', false, 1), ('B', 'II & III', true, 2), ('C', 'I & II', false, 3), ('D', 'III & IV', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following dopamine pathway, when inhibited is responsible for extrapyramidal side effects?', null, 'D2 blockade in the nigrostriatal pathway causes extrapyramidal effects.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Pharmacy", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Tubero-infundibular', false, 1), ('B', 'Mosocortical', false, 2), ('C', 'Mesolimbic', false, 3), ('D', 'Nigrostriatal', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Mixture consisting of two compounds that are completely miscible in the liquid state but only to a certain extent in the solid state is referred to as __________________.', null, 'A eutectic mixture: miscible as liquids, limited miscibility as solids, melting below either component (e.g. EMLA).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Pharmacy", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Eutectic mixture', true, 1), ('B', 'Complex mixtures', false, 2), ('C', 'Simple mixture', false, 3), ('D', 'Entropic mixture', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which pharmacological class of medicines does the ophthalmic colour code pink represent?', null, 'Ophthalmic cap colour code (AAO): pink = anti-inflammatory/ steroids; tan = anti-infectives; yellow/ blue = beta-blockers; red = mydriatics.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Pharmacy", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Steroids', true, 1), ('B', 'Mydiatrics', false, 2), ('C', 'Anti-infectives', false, 3), ('D', 'Beta blockers', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Cellulose acetate phthalate and polyvinyl acetate phthalate are best suited for use in which of the following coating process?', null, 'CAP and PVAP are acid-resistant polymers that dissolve at intestinal pH - enteric coating.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Pharmacy", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Film coating', false, 1), ('B', 'All of the above.', false, 2), ('C', 'Sustained-release coating', false, 3), ('D', 'Enteric coating', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is not a part of the chemical structure of acetylcholine?', null, 'Acetylcholine = acetyl ester + ethylene bridge + quaternary ammonium; it has no benzene ring.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Pharmacy", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Quarternery ammonium group', false, 1), ('B', 'Ethylene bridge', false, 2), ('C', 'Ester group', false, 3), ('D', 'Benzene ring', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is the correct biological source of Ergot?', null, 'Ergot is the dried sclerotium of Claviceps purpurea developed on rye (Secale cereale).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Pharmacy", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Dried sclerotinum of Claviceps paspali developed on rye plants', false, 1), ('B', 'Dried sclerotinum of Claviceps purpurea developed on rye plants', true, 2), ('C', 'Dried sclerotinum of Claviceps paspali developed on rice plants', false, 3), ('D', 'Dried sclerotinum of Claviceps purpurea developed on rice plants', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In VEN analysis, what does letter ‘V’ stand for?', null, 'VEN = Vital, Essential, Non-essential.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Pharmacy", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Valuable', false, 1), ('B', 'Vibrant', false, 2), ('C', 'Vulnerable', false, 3), ('D', 'Vital', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What type of climate does Zone IVa conditions represent according to the ICH guidelines for stability studies?', null, 'ICH/ WHO climatic zone IVa = hot and humid (tropical), 30 °C/ 65% RH.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Pharmacy", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Tropical zone', true, 1), ('B', 'Hot dry zone', false, 2), ('C', 'Sub-tropical zone', false, 3), ('D', 'Temperate zone', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'According to the Medicines Act of the Kingdom of Bhutan 2003, all the medicinal products are required to be registered with the Drug Regulatory Authority. Which of the following is NOT the condition for requirement of registration of a medicinal product with the Authority?', null, 'Registration is required to manufacture, import, export, stock, sell and distribute; research use comes under clinical trial approval, not product registration.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "flag", "issues": ["Source: Medicines Act of the Kingdom of Bhutan 2003 (DRA functions: registration for manufacture, import, export, stocking, sale and distribution; clinical trials overseen separately) https://leap.unep.org/en/countries/bt/national-legislation/medicines-act-kingdom-bhutan-2003", "Uncertain: a fact in this answer could not be confirmed from a reliable source; the subject expert must check it before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Pharmacy", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Sale', false, 1), ('B', 'Import', false, 2), ('C', 'Research', true, 3), ('D', 'Manufacture', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'There is much hype about legalizing use of cannabis for medicinal purpose in some countries. Summarize the current evidence available on efficacy and safety of cannabis in various medical conditions in question? (5 marks)', 'Medicinal cannabis includes herbal cannabis and cannabinoid medicines: THC-containing drugs (dronabinol, nabilone), THC:CBD spray (nabiximols) and purified cannabidiol (Epidiolex). Evidence of efficacy: (1) Chronic pain, especially neuropathic pain - systematic reviews show a modest benefit, with small effect sizes. (2) Spasticity in multiple sclerosis - nabiximols improves patient-reported spasticity. (3) Chemotherapy-induced nausea and vomiting - dronabinol and nabilone are effective, usually as second-line agents. (4) Treatment-resistant epilepsy - randomised controlled trials show that cannabidiol reduces seizures in Dravet syndrome, Lennox-Gastaut syndrome and tuberous sclerosis; it is approved for these. Limited or insufficient evidence: appetite and weight gain in HIV/AIDS and cancer, anxiety, sleep disorders, PTSD, Tourette syndrome, inflammatory bowel disease, glaucoma (short action only) and anti-cancer effects. Safety: short-term dizziness, drowsiness, dry mouth, impaired memory, attention and driving, tachycardia and hypotension; long-term risk of dependence (cannabis use disorder), withdrawal, psychosis and schizophrenia (especially with high-THC products and adolescent use), cannabinoid hyperemesis syndrome and lung damage when smoked; CBD can raise liver enzymes and interacts with CYP450 drugs (e.g. clobazam, valproate); not recommended in pregnancy and breastfeeding. Conclusion: benefits exist for a few specific conditions using standardised pharmaceutical products; for most claimed uses evidence is weak, so legalisation should be based on regulated, quality-assured products and careful monitoring rather than hype (in Bhutan cannabis remains a controlled substance).', null, '[{"point": "Good evidence: chronic (neuropathic) pain - modest benefit; MS spasticity (nabiximols); chemotherapy nausea/ vomiting (dronabinol, nabilone); refractory epilepsy - Dravet/ Lennox-Gastaut (cannabidiol, RCTs)", "marks": 2.5}, {"point": "Limited/ insufficient evidence: appetite/ weight in HIV/AIDS, anxiety, sleep, PTSD, glaucoma, IBD, cancer treatment", "marks": 1}, {"point": "Safety: dizziness, sedation, impaired cognition and driving, psychosis/ schizophrenia risk, dependence (cannabis use disorder), cannabinoid hyperemesis, respiratory harm if smoked, CBD hepatotoxicity/ interactions (CYP), not in pregnancy/ adolescents; need for regulated products", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Pharmacy", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'S1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'S1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'There is a lack of consensus on how the dietary supplements are to be regulated. A product considered to be a dietary supplement and regulated as food in one country may be regulated as therapeutic good or even a controlled substance in another country. Give your views on how Bhutan should approach regulation of dietary supplements. (5 marks)', 'Bhutan imports almost all its supplements, often from countries that classify them differently, so a clear, risk-based system is needed. (1) Legal definition and classification: define ''dietary/ health supplement'' in law and set borderline criteria - a product containing a pharmacologically active substance, a medicinal claim (treat, cure, prevent disease) or a dose above nutritional levels is regulated as a medicine; low-risk vitamins and minerals at nutritional doses as food supplements. A single authority (the Bhutan Food and Drug Authority, which covers both food and medicines) should decide borderline cases through a classification committee. (2) Risk-based pre-market control: product notification or simplified registration with ingredient lists; positive lists of permitted ingredients and maximum daily amounts (e.g. vitamins A, D, iron), negative lists of banned substances (steroids, sibutramine, sildenafil analogues, ephedra, narcotic plants); reliance on approvals by reference authorities to save resources. (3) Quality and labelling: require manufacturing under GMP, certificates of analysis, labels in English/ Dzongkha with ingredients, dose, warnings and expiry; only approved nutrient-function claims and no disease claims; control advertising, including online and social media. (4) Import control at entry points with licensed importers. (5) Post-market surveillance: random sampling and testing for adulterants and contaminants (heavy metals), adverse event reporting through the pharmacovigilance system, recalls and penalties. (6) Public education about safe use, and harmonisation with regional and Codex/ ASEAN standards. This protects consumers without blocking access to useful low-risk products.', null, '[{"point": "Clear legal definition and classification (food vs medicine borderline) based on ingredients, dose and claims; single competent authority/ coordination (BFDA food and medicines)", "marks": 1.5}, {"point": "Risk-based pre-market control: notification/ registration, ingredient positive/ negative lists and maximum doses, ban on undeclared drugs/ controlled substances; reliance on reference authorities", "marks": 1.5}, {"point": "Quality and labelling: GMP, labelling, ban on misleading therapeutic claims and advertising; import control", "marks": 1}, {"point": "Post-market surveillance: sampling/ testing, adverse event reporting, recalls, public awareness; regional harmonisation (ASEAN/ Codex)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "flag", "issues": ["Uncertain: a fact in this answer could not be confirmed from a reliable source; the subject expert must check it before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Pharmacy", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'S2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'S2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Discuss the pharmacology of at least TWO new anti-TB drugs which have been included in the mainstream treatment of MDR-TB. (5 marks)', 'Bedaquiline: a diarylquinoline and the first new TB drug class in decades. It inhibits the proton pump of mycobacterial ATP synthase (binding the c subunit), depleting the bacillus of energy; it is bactericidal and also kills dormant/ non-replicating bacilli. Well absorbed with food; highly protein bound, very long terminal half-life (about 5 months) because of tissue accumulation; metabolised by CYP3A4 (rifampicin and other inducers must be avoided; strong inhibitors raise levels). Dose: 400 mg once daily for 2 weeks then 200 mg three times a week for 22 weeks (newer regimen: 200 mg daily for 8 weeks then 100 mg daily). Adverse effects: QT prolongation (ECG monitoring, especially with clofazimine, moxifloxacin, delamanid), hepatotoxicity, nausea, headache and arthralgia. Delamanid (and pretomanid): nitro-dihydroimidazooxazoles - prodrugs activated by the mycobacterial deazaflavin-dependent nitroreductase (Ddn); they inhibit synthesis of methoxy- and keto-mycolic acids of the cell wall and release reactive nitrogen species (nitric oxide) that kill non-replicating bacilli. Delamanid 100 mg twice daily with food for 24 weeks (children by weight); metabolised largely by albumin and CYP3A4; adverse effects nausea, vomiting, dizziness, QT prolongation (via metabolite), paraesthesia, anxiety. Pretomanid 200 mg daily is part of the 6-month all-oral BPaL/ BPaLM regimen (bedaquiline, pretomanid, linezolid ± moxifloxacin) now recommended by WHO for MDR/RR-TB; its toxicity includes hepatotoxicity, and with linezolid, myelosuppression and peripheral and optic neuropathy. These drugs have made shorter, all-oral, injection-free MDR-TB treatment possible.', null, '[{"point": "Bedaquiline: diarylquinoline; inhibits mycobacterial ATP synthase (c subunit) → energy depletion, bactericidal incl. dormant bacilli; dose 400 mg daily x 2 weeks then 200 mg three times weekly (or 200 mg daily x 8 weeks then 100 mg daily); take with food; ADRs QT prolongation, hepatotoxicity, nausea, arthralgia; CYP3A4 substrate (avoid rifampicin)", "marks": 2.5}, {"point": "Delamanid/ pretomanid: nitroimidazoles (prodrugs activated by Ddn nitroreductase) inhibit mycolic acid synthesis and release NO; delamanid 100 mg twice daily with food; pretomanid 200 mg daily in BPaL(M); ADRs QT prolongation, nausea, peripheral/ optic neuropathy (pretomanid with linezolid), hepatotoxicity; also linezolid (oxazolidinone, 50S - myelosuppression, neuropathy)", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Pharmacy", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'S4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'S4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Aum Dago, a 58 year old woman was brought to the Emergency Department after she became short of breath while attempting to climb stairs at her home. She had been gaining weight and having progressively worsening dyspnoea on exertion over last 5 days. Her past medical histories include type 2 diabetes, hypertension, and hypercholesterolemia. Her current medications include the following:
a) Metformin 1g PO twice daily
b) Glipizide 5mg PO once daily
c) Atorvastatin 20mg PO once daily
d) Hydrochlorothiazide 25mg PO once daily
Upon physical examination, fine crackles were heard in both the lungs. An echocardiogram revealed left ventricular hypertrophy with ejection fraction estimated at 20%. Her blood pressure was 155/89mmHg and her heart sounds were normal. Following are some of the recent laboratory test results (normal range in brackets):
Haemoglobin 12g/dL (13.0-18.0)
WBC 7.8 x 10^3/µL (4.0 – 11 x 10^3)
Platelets 140 x 10^3/L (150 – 450 x 10^3)
Plasma sodium 142mEq/L (135 -145)
Plasma potassium 4.3mEq/L (3.5 – 4.5)
Plasma urea 12mg/dL (15 – 45)
Plasma creatinine 1.1mg/dL (0.8 – 1.4)
Plasma glucose (random) 131mg/dL (110 - 160)
Glucose Random 168mg/dL (79-140)
HbA1C 6.9% (<6)
She was diagnosed as a case of new-onset congestive heart failure. She was shifted to the medical ward and was initiated on treatment of heart failure.
Her prescription on discharge reads as follows:
a) Enalapril 5mg PO twice daily
b) Metoprolol 25mg PO once daily
c) Furosemide 40mg PO twice daily
d) Metformin 1g PO twice daily
e) Glipizide 5mg PO once daily
f) Atorvastatin 20mg PO once daily

1. What are the signs and symptoms that indicate the presence and severity of the heart failure? What would be the current stage of the heart failure of Aum Dago, according to the New York Heart Association classification? (3 + 2 marks)
2. What could be the causes of heart failure for Aum Dago? Could it be drug therapy related? Justify. (3+2 marks) (10 marks)', '1. Signs and symptoms present: progressive dyspnoea on exertion (short of breath climbing stairs) over 5 days, weight gain from fluid retention, fine bilateral basal crackles (pulmonary congestion), and an echocardiogram with left ventricular hypertrophy and a very low ejection fraction (20%, HFrEF). Other features to look for: orthopnoea, paroxysmal nocturnal dyspnoea, ankle oedema, raised JVP, hepatomegaly, fatigue, tachycardia and a third heart sound. Severity is judged by symptoms at a given level of activity, EF, congestion and natriuretic peptides. NYHA stage: she becomes breathless on less-than-ordinary activity (climbing stairs at home) but is not described as breathless at rest, so she is NYHA class III (marked limitation of physical activity). 2. Causes: long-standing, poorly controlled hypertension leading to LVH and then systolic failure; type 2 diabetes (diabetic cardiomyopathy and accelerated atherosclerosis); possible coronary artery disease/ silent ischaemia given diabetes, hypertension and hypercholesterolaemia (ischaemic cardiomyopathy); mild anaemia may worsen symptoms. Drug-related? Her drugs are not known to cause heart failure: metformin, glipizide, atorvastatin and hydrochlorothiazide do not cause fluid retention or negative inotropy (unlike thiazolidinediones such as pioglitazone, NSAIDs, verapamil/ diltiazem or some anticancer drugs). However, the therapy was inadequate - BP 155/89 was not controlled and she was not on ACE inhibitor protection - which contributed indirectly.', null, '[{"point": "1. Signs/ symptoms: dyspnoea on exertion (climbing stairs), weight gain (fluid), bilateral fine crackles (pulmonary congestion), EF 20%, LVH; others - orthopnoea, PND, oedema, raised JVP, fatigue", "marks": 3}, {"point": "1. NYHA class III (symptoms on less than ordinary activity - climbing stairs; comfortable at rest) - accept II-III with reasoning", "marks": 2}, {"point": "2. Causes: long-standing uncontrolled hypertension (LVH), diabetes (diabetic cardiomyopathy), coronary artery disease/ ischaemia (diabetes, hypercholesterolaemia), anaemia contributing", "marks": 3}, {"point": "2. Drug-related: unlikely from her current drugs - metformin, glipizide, atorvastatin, HCTZ do not cause HF (unlike pioglitazone, NSAIDs, non-DHP CCBs); but inadequate BP control (155/89) is a therapy problem", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Pharmacy", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2019-case1', 1, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Aum Dago, a 58 year old woman was brought to the Emergency Department after she became short of breath while attempting to climb stairs at her home. She had been gaining weight and having progressively worsening dyspnoea on exertion over last 5 days. Her past medical histories include type 2 diabetes, hypertension, and hypercholesterolemia. Her current medications include the following:
a) Metformin 1g PO twice daily
b) Glipizide 5mg PO once daily
c) Atorvastatin 20mg PO once daily
d) Hydrochlorothiazide 25mg PO once daily
Upon physical examination, fine crackles were heard in both the lungs. An echocardiogram revealed left ventricular hypertrophy with ejection fraction estimated at 20%. Her blood pressure was 155/89mmHg and her heart sounds were normal. Following are some of the recent laboratory test results (normal range in brackets):
Haemoglobin 12g/dL (13.0-18.0)
WBC 7.8 x 10^3/µL (4.0 – 11 x 10^3)
Platelets 140 x 10^3/L (150 – 450 x 10^3)
Plasma sodium 142mEq/L (135 -145)
Plasma potassium 4.3mEq/L (3.5 – 4.5)
Plasma urea 12mg/dL (15 – 45)
Plasma creatinine 1.1mg/dL (0.8 – 1.4)
Plasma glucose (random) 131mg/dL (110 - 160)
Glucose Random 168mg/dL (79-140)
HbA1C 6.9% (<6)
She was diagnosed as a case of new-onset congestive heart failure. She was shifted to the medical ward and was initiated on treatment of heart failure.
Her prescription on discharge reads as follows:
a) Enalapril 5mg PO twice daily
b) Metoprolol 25mg PO once daily
c) Furosemide 40mg PO twice daily
d) Metformin 1g PO twice daily
e) Glipizide 5mg PO once daily
f) Atorvastatin 20mg PO once daily

3. Discuss the general goals of treatment of heart failure? (3 marks)
4. Why do you think hydrochlorthiazide was omitted after initiation of treatment for heart failure? (2 marks)
5. Aum Dago is also a diabetic patient. What drug therapy issues do you anticipate in optimizing treatment of her diabetes with the new diagnosis of heart failure? (3 marks) (8 marks)', '3. Goals: relieve symptoms and signs (breathlessness, congestion, oedema); improve exercise capacity and quality of life; prevent hospital admissions; slow or reverse progression and ventricular remodelling; reduce mortality; and treat underlying causes and comorbidities (hypertension, diabetes, ischaemia, anaemia). 4. Hydrochlorothiazide was stopped because furosemide, a loop diuretic, was started: loop diuretics are much more effective for relieving fluid overload in heart failure (thiazides have a weak effect, especially as GFR falls); using both would cause excessive diuresis, dehydration, hypokalaemia, hyponatraemia and kidney injury. A thiazide is added to a loop diuretic only for diuretic resistance under close monitoring. 5. Diabetes issues with HF: metformin is safe in stable heart failure but must be stopped in acute decompensated HF or when perfusion or kidney function is poor because of lactic acidosis risk; glipizide can cause hypoglycaemia and its warning signs (tremor, palpitations) are masked by metoprolol; thiazolidinediones (pioglitazone) are contraindicated (fluid retention), and saxagliptin raised HF admissions; loop diuretics may worsen glucose control and changing renal function affects drug doses; SGLT2 inhibitors (dapagliflozin, empagliflozin) should be preferred because they reduce HF hospitalisation and death; GLP-1 agonists are acceptable; aim to avoid hypoglycaemia and weight gain from fluid.', null, '[{"point": "3. Relieve symptoms and congestion, improve functional capacity and quality of life, reduce hospital admissions, slow progression/ remodelling, prolong survival, treat causes and comorbidities", "marks": 3}, {"point": "4. Loop diuretic (furosemide) is more potent for congestion; thiazide alone weak in HF; combination risks hypokalaemia/ hyponatraemia/ excessive diuresis - thiazide kept only for diuretic resistance; metabolic effects", "marks": 2}, {"point": "5. Metformin: avoid in decompensated/ unstable HF (lactic acidosis with hypoperfusion) - continue in stable HF with normal renal function; sulfonylurea hypoglycaemia masked by beta-blocker; avoid pioglitazone (fluid retention) and saxagliptin; prefer SGLT2 inhibitor (HF benefit); diuretics raise glucose; monitor renal function", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Pharmacy", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2019-case1', 2, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Aum Dago, a 58 year old woman was brought to the Emergency Department after she became short of breath while attempting to climb stairs at her home. She had been gaining weight and having progressively worsening dyspnoea on exertion over last 5 days. Her past medical histories include type 2 diabetes, hypertension, and hypercholesterolemia. Her current medications include the following:
a) Metformin 1g PO twice daily
b) Glipizide 5mg PO once daily
c) Atorvastatin 20mg PO once daily
d) Hydrochlorothiazide 25mg PO once daily
Upon physical examination, fine crackles were heard in both the lungs. An echocardiogram revealed left ventricular hypertrophy with ejection fraction estimated at 20%. Her blood pressure was 155/89mmHg and her heart sounds were normal. Following are some of the recent laboratory test results (normal range in brackets):
Haemoglobin 12g/dL (13.0-18.0)
WBC 7.8 x 10^3/µL (4.0 – 11 x 10^3)
Platelets 140 x 10^3/L (150 – 450 x 10^3)
Plasma sodium 142mEq/L (135 -145)
Plasma potassium 4.3mEq/L (3.5 – 4.5)
Plasma urea 12mg/dL (15 – 45)
Plasma creatinine 1.1mg/dL (0.8 – 1.4)
Plasma glucose (random) 131mg/dL (110 - 160)
Glucose Random 168mg/dL (79-140)
HbA1C 6.9% (<6)
She was diagnosed as a case of new-onset congestive heart failure. She was shifted to the medical ward and was initiated on treatment of heart failure.
Her prescription on discharge reads as follows:
a) Enalapril 5mg PO twice daily
b) Metoprolol 25mg PO once daily
c) Furosemide 40mg PO twice daily
d) Metformin 1g PO twice daily
e) Glipizide 5mg PO once daily
f) Atorvastatin 20mg PO once daily

6. Discuss the current evidence on use of ACE inhibitors in treatment of heart failure? (5 marks)
7. Beta blockers are to be used with gradual up-titration. Why? (2 marks)
8. Which beta blockers are recommended for use in treatment of heart failure? (3 marks) (10 marks)', '6. Evidence for ACE inhibitors in HFrEF comes from large randomised trials: CONSENSUS (enalapril in severe NYHA IV heart failure - 40% reduction in mortality at 6 months); SOLVD-Treatment (enalapril in mild-moderate HF - 16% fewer deaths and fewer admissions) and SOLVD-Prevention (asymptomatic LV dysfunction - fewer admissions and progression); V-HeFT II (enalapril reduced mortality more than hydralazine-isosorbide dinitrate); post-MI LV dysfunction trials SAVE (captopril), AIRE (ramipril), TRACE (trandolapril); ATLAS showed high doses reduce combined death/ admission more than low doses. Overall ACE inhibitors reduce mortality by about 20-25%, reduce hospital admissions, improve symptoms and slow ventricular remodelling by blocking angiotensin II and aldosterone effects. Guidelines recommend them for all patients with HFrEF unless contraindicated, started low and titrated to target doses (enalapril 10-20 mg twice daily), monitoring BP, potassium and creatinine; ARBs (candesartan, valsartan) are used if ACEI cough; sacubitril/valsartan (ARNI) was superior to enalapril in PARADIGM-HF and is now preferred or replaces ACEI in persisting symptoms. 7. Beta-blockers initially reduce heart rate and contractility and can worsen fluid retention, hypotension, bradycardia and fatigue in an already weak heart; their benefit (reversal of remodelling, reduced sympathetic damage, better EF and survival) develops over weeks to months. So they are started at a very low dose in stable, euvolaemic patients and the dose is doubled about every 2-4 weeks as tolerated to the target dose. 8. Only evidence-based beta-blockers are recommended: bisoprolol (CIBIS-II, target 10 mg daily), carvedilol (COPERNICUS and US Carvedilol trials, target 25-50 mg twice daily), metoprolol succinate controlled/ extended release (MERIT-HF, target 200 mg daily), and nebivolol in patients aged 70 and over (SENIORS). Metoprolol tartrate (immediate-release) and atenolol lack such evidence.', null, '[{"point": "6. Landmark RCTs: CONSENSUS (enalapril, severe HF - reduced mortality), SOLVD-Treatment and -Prevention (enalapril - fewer deaths/ admissions), V-HeFT II (enalapril better than hydralazine-nitrate), SAVE/ AIRE post-MI; ATLAS (high dose better)", "marks": 2.5}, {"point": "6. Benefits: reduce mortality (~20-25%), hospitalisation, slow remodelling; recommended for all HFrEF unless contraindicated, titrated to target dose; ARB if intolerant; ARNI (sacubitril/valsartan, PARADIGM-HF) superior and may replace ACEI; monitor K, creatinine, BP", "marks": 2.5}, {"point": "7. Start low, go slow: beta-blockers first depress contractility and can worsen congestion, hypotension and bradycardia; benefit (reverse remodelling) develops over weeks; double dose every 2-4 weeks when stable", "marks": 2}, {"point": "8. Evidence-based: bisoprolol (CIBIS-II), carvedilol (COPERNICUS, US Carvedilol), metoprolol succinate CR/XL (MERIT-HF), nebivolol (SENIORS, elderly)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Pharmacy", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2019-case1', 3, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Aum Dago, a 58 year old woman was brought to the Emergency Department after she became short of breath while attempting to climb stairs at her home. She had been gaining weight and having progressively worsening dyspnoea on exertion over last 5 days. Her past medical histories include type 2 diabetes, hypertension, and hypercholesterolemia. Her current medications include the following:
a) Metformin 1g PO twice daily
b) Glipizide 5mg PO once daily
c) Atorvastatin 20mg PO once daily
d) Hydrochlorothiazide 25mg PO once daily
Upon physical examination, fine crackles were heard in both the lungs. An echocardiogram revealed left ventricular hypertrophy with ejection fraction estimated at 20%. Her blood pressure was 155/89mmHg and her heart sounds were normal. Following are some of the recent laboratory test results (normal range in brackets):
Haemoglobin 12g/dL (13.0-18.0)
WBC 7.8 x 10^3/µL (4.0 – 11 x 10^3)
Platelets 140 x 10^3/L (150 – 450 x 10^3)
Plasma sodium 142mEq/L (135 -145)
Plasma potassium 4.3mEq/L (3.5 – 4.5)
Plasma urea 12mg/dL (15 – 45)
Plasma creatinine 1.1mg/dL (0.8 – 1.4)
Plasma glucose (random) 131mg/dL (110 - 160)
Glucose Random 168mg/dL (79-140)
HbA1C 6.9% (<6)
She was diagnosed as a case of new-onset congestive heart failure. She was shifted to the medical ward and was initiated on treatment of heart failure.
Her prescription on discharge reads as follows:
a) Enalapril 5mg PO twice daily
b) Metoprolol 25mg PO once daily
c) Furosemide 40mg PO twice daily
d) Metformin 1g PO twice daily
e) Glipizide 5mg PO once daily
f) Atorvastatin 20mg PO once daily

9. What is the role of loop diuretics in treatment of heart failure? How should the dosing frequency of furosemide be spaced out to ensure there is minimal sleep disturbance? (3 + 2 marks)
10. Do you think the control of diabetes was well optimized during the recent past? Justify your answer. (1 + 2 marks)
11. Do you think Aum Dago is a good candidate for initiation of oral digoxin? Justify (2 marks) (10 marks)', '9. Loop diuretics (furosemide, bumetanide, torsemide) block the Na+-K+-2Cl- cotransporter in the thick ascending loop of Henle, causing a strong natriuresis and diuresis. In heart failure they relieve congestion - pulmonary oedema, breathlessness and peripheral oedema - and improve symptoms and exercise tolerance quickly (IV furosemide also causes early venodilation). They do not improve survival, so the lowest dose that keeps the patient free of congestion (''dry weight'') is used, with daily weight checks and monitoring of potassium, sodium, kidney function and blood pressure. Dosing: furosemide acts within an hour and the diuresis lasts about 6 hours, so 40 mg twice daily should be given in the morning (e.g. 8 am) and the second dose early in the afternoon (around 2 pm, not later than about 4 pm) so that diuresis is finished before bedtime and does not disturb sleep with nocturia. 10. Yes, reasonably well controlled: her HbA1c of 6.9% reflects average glucose over the last 2-3 months and is within the usual target of below 7% for most adults (her report''s reference <6 is the normal non-diabetic range). Random glucose of 131-168 mg/dL is slightly high but acceptable. In an older patient with heart failure, avoiding hypoglycaemia is as important as tight control, so the current level is appropriate, with regular monitoring. 11. Not at present: digoxin does not improve survival; it is reserved for patients with HFrEF who remain symptomatic despite optimised ACE inhibitor (or ARNI), beta-blocker, mineralocorticoid antagonist and SGLT2 inhibitor therapy, or those with atrial fibrillation needing rate control. Aum Dago has just started treatment, is in sinus rhythm with normal heart sounds and has not had her therapy optimised; digoxin also has a narrow therapeutic index and toxicity risk with diuretic-induced hypokalaemia.', null, '[{"point": "9. Role: relieve congestion/ fluid overload (pulmonary and peripheral oedema) and symptoms by inhibiting Na-K-2Cl in loop of Henle; venodilation (IV); no proven mortality benefit; lowest dose to keep euvolaemia; monitor weight, electrolytes, renal function", "marks": 3}, {"point": "9. Twice-daily dosing: morning (e.g. 8 am) and early afternoon (by about 2 pm), not evening - diuresis lasts about 6 h", "marks": 2}, {"point": "10. Reasonably controlled: HbA1c 6.9% (around the 7% target for most adults) - yes, fairly well controlled, though random glucose 168 slightly high; target individualised", "marks": 1}, {"point": "10. Justification: HbA1c reflects 2-3 months'' control; < 7% is generally acceptable; avoid hypoglycaemia in elderly/ HF; continue monitoring", "marks": 2}, {"point": "11. Not now: digoxin is reserved for patients still symptomatic despite optimal ACEI/ beta-blocker/ MRA, or with AF for rate control; she is in sinus rhythm (normal heart sounds) and just started therapy; narrow therapeutic index", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Pharmacy", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2019-case1', 4, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Aum Dago, a 58 year old woman was brought to the Emergency Department after she became short of breath while attempting to climb stairs at her home. She had been gaining weight and having progressively worsening dyspnoea on exertion over last 5 days. Her past medical histories include type 2 diabetes, hypertension, and hypercholesterolemia. Her current medications include the following:
a) Metformin 1g PO twice daily
b) Glipizide 5mg PO once daily
c) Atorvastatin 20mg PO once daily
d) Hydrochlorothiazide 25mg PO once daily
Upon physical examination, fine crackles were heard in both the lungs. An echocardiogram revealed left ventricular hypertrophy with ejection fraction estimated at 20%. Her blood pressure was 155/89mmHg and her heart sounds were normal. Following are some of the recent laboratory test results (normal range in brackets):
Haemoglobin 12g/dL (13.0-18.0)
WBC 7.8 x 10^3/µL (4.0 – 11 x 10^3)
Platelets 140 x 10^3/L (150 – 450 x 10^3)
Plasma sodium 142mEq/L (135 -145)
Plasma potassium 4.3mEq/L (3.5 – 4.5)
Plasma urea 12mg/dL (15 – 45)
Plasma creatinine 1.1mg/dL (0.8 – 1.4)
Plasma glucose (random) 131mg/dL (110 - 160)
Glucose Random 168mg/dL (79-140)
HbA1C 6.9% (<6)
She was diagnosed as a case of new-onset congestive heart failure. She was shifted to the medical ward and was initiated on treatment of heart failure.
Her prescription on discharge reads as follows:
a) Enalapril 5mg PO twice daily
b) Metoprolol 25mg PO once daily
c) Furosemide 40mg PO twice daily
d) Metformin 1g PO twice daily
e) Glipizide 5mg PO once daily
f) Atorvastatin 20mg PO once daily

12. Discuss other therapeutic options available for treatment of heart failure. (5 marks)
13. Discuss the non-pharmacological treatment of heart failure. (5 marks)
14. What is the maxiumum daily dose of enalapril that can be used in heart failure? (2 marks) (12 marks)', '12. Other drug options: mineralocorticoid receptor antagonists - spironolactone (RALES) and eplerenone (EMPHASIS-HF) reduce mortality in HFrEF (monitor potassium and creatinine); SGLT2 inhibitors - dapagliflozin (DAPA-HF) and empagliflozin (EMPEROR-Reduced) reduce death and HF admissions with or without diabetes (useful for her diabetes too); angiotensin receptor-neprilysin inhibitor sacubitril/valsartan (PARADIGM-HF) in place of the ACE inhibitor; ARBs (candesartan, valsartan) if ACEI cough or angioedema; ivabradine for sinus rhythm with heart rate of 70 or more despite beta-blocker (SHIFT); hydralazine plus isosorbide dinitrate (if ACEI/ARB cannot be used, or in black patients - A-HeFT); digoxin for persisting symptoms; vericiguat after worsening HF. Device and surgical options: implantable cardioverter-defibrillator (EF 35% or less) to prevent sudden death, cardiac resynchronisation therapy (wide QRS), coronary revascularisation if ischaemic, valve repair, left ventricular assist devices and heart transplantation. 13. Non-pharmacological measures: restrict salt (less than about 5-6 g/day; avoid salted butter tea, pickles, processed food); fluid restriction to 1.5-2 L/day in severe HF or hyponatraemia; weigh daily and report a gain of more than 2 kg in 3 days; regular moderate exercise and cardiac rehabilitation once stable; weight loss if obese; stop smoking and avoid alcohol; influenza and pneumococcal vaccination; avoid NSAIDs and other drugs that worsen HF; good control of BP and diabetes; treat sleep apnoea; education on symptoms, self-care, adherence and follow-up. 14. The target and maximum dose of enalapril in heart failure is 20 mg twice daily (40 mg per day).', null, '[{"point": "12. Mineralocorticoid antagonists (spironolactone - RALES, eplerenone - EMPHASIS); SGLT2 inhibitors (dapagliflozin DAPA-HF, empagliflozin EMPEROR-Reduced); ARNI sacubitril/valsartan; ARB if ACEI intolerant; ivabradine (sinus HR ≥ 70); hydralazine + isosorbide dinitrate; digoxin; vericiguat", "marks": 3}, {"point": "12. Devices/ surgery: ICD, cardiac resynchronisation therapy, revascularisation, valve repair, LVAD, heart transplant", "marks": 2}, {"point": "13. Salt restriction (< 5-6 g/day), fluid restriction (1.5-2 L) if severe/ hyponatraemia, daily weighing (report > 2 kg gain in 3 days), regular graded exercise/ cardiac rehabilitation, weight loss, stop smoking and alcohol, vaccination (influenza, pneumococcal), avoid NSAIDs, adherence, self-care education, treat sleep apnoea", "marks": 5}, {"point": "14. Enalapril target/ maximum in HF: 20 mg twice daily (40 mg/day)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Pharmacy", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2019-case1', 5, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C1Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C1Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 7.0, 1 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Dorji is a 55-year-old man who has come to the medical OPD with a 3-day history of worsening shortness of breath, subjective fevers, chills, right-sided chest pain, and a productive cough. The patient states that his initial symptom of shortness of breath began approximately 1 week ago. After several days of not feeling well, he went to the local pharmacy and was given parcetamol and an over-the-counter cough and cold preparation. But he feels that his symptoms are worsening every passing moment. He looked fairly disoriented and anxious. He was admitted to the Medical Ward immediately by the examining physician.
His past medical history includes hypertension (15 years) and COPD (10 years). He used to be a heavy smoker but managed to stop smoking 10 years ago. Following are the medications he was on, prior to admission:
Losartan 25mg mg PO once daily
Hydrochlorothiazide 12.5 mg PO once daily
Salbutamol MDI two inhalations PRN shortness of breath
Paracetamol 500mg po Q 6 h PRN pain
Guaifenesin/dextromethorphan (100 mg/10 mg/5 mL) 2 teaspoonfuls Q 4 h PRN cough
Following are the results of the investigations carried out:
Physical Examination
Vitals: BP 156/90, P 127, RR 31, T 39.1°C;
Lungs: Tachypneic, laboured breathing; coarse rhonchi diffusely throughout right lung fields; decreased breath sounds in right middle and lower lung fields;
Cardiovascular: Audible S1 and S2; tachycardic with regular rhythm
Laboratory (normal range in brackets)
Haemoglobin 12.6g/dL (13.0-18.0)
WBC 17.8 x 10^3/µL (4.0 – 11 x 10^3)
Platelets 220 x 10^3/L (150 – 450 x 10^3)
Plasma sodium 140mEq/L (135 -145)
Plasma potassium 4.3mEq/L (3.5 – 4.5)
Plasma urea 12mg/dL (15 – 45)
Plasma creatinine 1.1mg/dL (0.8 – 1.4)
Chest X-Ray: Right middle and lower lobe airspace disease, likely pneumonia. Left lung is clear. Heart size is normal.
Sputum Gram Stain: Gram (+) cocci in pairs;
Sputum Culture: Pending
He was diagnosed as probable multi-lobar community-acquired pneumonia (CAP) and was put on antibiotic therapy.

1. What clinical, laboratory, and radiographic findings are consistent with the diagnosis of CAP in this patient? (3 marks)
2. Can CURB-65 scoring be used for calculating the severity of pneumonia for Dorji with the information provided above? Justify. (1+ 2 marks)
3. What are the common causative bacteria of CAP? (2 marks)
4. Sputum gram stain has indicated ‘Gram (+) cocci in pairs’. Is the finding consistent with the common causative bacteria of CAP? (2 marks) (10 marks)', '1. Clinical: fever (39.1 °C), chills, productive cough, right-sided (pleuritic) chest pain, worsening shortness of breath, tachypnoea (RR 31), tachycardia (127) and new confusion/ disorientation; on examination laboured breathing, coarse rhonchi in the right lung and decreased breath sounds over the right middle and lower zones. Laboratory: leucocytosis (WBC 17.8 x 10^3/µL) and sputum Gram stain showing Gram-positive cocci in pairs. Radiographic: chest X-ray with right middle and lower lobe airspace disease (consolidation), consistent with multilobar pneumonia, acquired outside hospital. 2. Yes, all five CURB-65 items can be assessed: Confusion - yes (disoriented) = 1; Urea above 7 mmol/L (about 19.6 mg/dL urea or BUN about 20 mg/dL) - his urea 12 mg/dL is about 2 mmol/L, so 0; Respiratory rate 30/min or more - 31 = 1; Blood pressure systolic below 90 or diastolic 60 or less - 156/90, so 0; age 65 or more - 55, so 0. CURB-65 = 2: moderate severity, needing hospital admission (multilobar involvement also supports inpatient care). 3. Common bacteria: Streptococcus pneumoniae (most common), Haemophilus influenzae, Moraxella catarrhalis (especially in COPD), Staphylococcus aureus (after influenza), atypical organisms - Mycoplasma pneumoniae, Chlamydophila pneumoniae, Legionella - and Gram-negative bacilli such as Klebsiella in alcoholics and severe disease. 4. Yes: Gram-positive cocci in pairs (lancet-shaped diplococci) are typical of Streptococcus pneumoniae, the commonest cause of CAP; culture and sensitivity (and urinary antigen) confirm it.', null, '[{"point": "1. Clinical: fever 39.1, chills, productive cough, pleuritic chest pain, dyspnoea, tachypnoea 31, tachycardia 127, confusion, rhonchi and reduced breath sounds right; lab: WBC 17.8 (leucocytosis), Gram-positive diplococci; X-ray: right middle and lower lobe consolidation", "marks": 3}, {"point": "2. Yes - all five items are available: Confusion (disoriented) 1, Urea 12 mg/dL (~4.3 mmol/L, not > 7) 0, RR 31 (≥ 30) 1, BP 156/90 (not < 90/60) 0, Age 55 (< 65) 0 → score 2 (moderate severity - hospital admission)", "marks": 3}, {"point": "3. Streptococcus pneumoniae (commonest), Haemophilus influenzae, Moraxella catarrhalis, Staphylococcus aureus; atypicals - Mycoplasma, Chlamydophila, Legionella; Klebsiella in alcoholics", "marks": 2}, {"point": "4. Yes - Gram-positive diplococci (lancet-shaped) suggest Streptococcus pneumoniae, the commonest cause of CAP; confirm with culture", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Pharmacy", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2019-case2', 1, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Dorji is a 55-year-old man who has come to the medical OPD with a 3-day history of worsening shortness of breath, subjective fevers, chills, right-sided chest pain, and a productive cough. The patient states that his initial symptom of shortness of breath began approximately 1 week ago. After several days of not feeling well, he went to the local pharmacy and was given parcetamol and an over-the-counter cough and cold preparation. But he feels that his symptoms are worsening every passing moment. He looked fairly disoriented and anxious. He was admitted to the Medical Ward immediately by the examining physician.
His past medical history includes hypertension (15 years) and COPD (10 years). He used to be a heavy smoker but managed to stop smoking 10 years ago. Following are the medications he was on, prior to admission:
Losartan 25mg mg PO once daily
Hydrochlorothiazide 12.5 mg PO once daily
Salbutamol MDI two inhalations PRN shortness of breath
Paracetamol 500mg po Q 6 h PRN pain
Guaifenesin/dextromethorphan (100 mg/10 mg/5 mL) 2 teaspoonfuls Q 4 h PRN cough
Following are the results of the investigations carried out:
Physical Examination
Vitals: BP 156/90, P 127, RR 31, T 39.1°C;
Lungs: Tachypneic, laboured breathing; coarse rhonchi diffusely throughout right lung fields; decreased breath sounds in right middle and lower lung fields;
Cardiovascular: Audible S1 and S2; tachycardic with regular rhythm
Laboratory (normal range in brackets)
Haemoglobin 12.6g/dL (13.0-18.0)
WBC 17.8 x 10^3/µL (4.0 – 11 x 10^3)
Platelets 220 x 10^3/L (150 – 450 x 10^3)
Plasma sodium 140mEq/L (135 -145)
Plasma potassium 4.3mEq/L (3.5 – 4.5)
Plasma urea 12mg/dL (15 – 45)
Plasma creatinine 1.1mg/dL (0.8 – 1.4)
Chest X-Ray: Right middle and lower lobe airspace disease, likely pneumonia. Left lung is clear. Heart size is normal.
Sputum Gram Stain: Gram (+) cocci in pairs;
Sputum Culture: Pending
He was diagnosed as probable multi-lobar community-acquired pneumonia (CAP) and was put on antibiotic therapy.

5. What are the goals of pharmacotherapy in the treatment of CAP? (2 marks)
6. Which antibiotic(s), dose and route of therapy is the most appropriate for Dorji? (3 marks)
7. What are other alternative antibiotics that could be considered? (3 marks)
8. When is it appropriate to convert from IV to oral therapy? (2 marks) (10 marks)', '5. Goals: eradicate the causative organism and cure the infection; resolve symptoms (fever, cough, breathlessness) and clinical signs; prevent complications (sepsis, respiratory failure, empyema, lung abscess) and death; use the narrowest effective antibiotic for the shortest effective duration to minimise adverse effects, cost and resistance; return to baseline functioning and prevent recurrence. 6. Dorji has moderate (CURB-65 = 2), multilobar CAP needing admission, with Gram-positive diplococci and COPD. Most appropriate: an IV beta-lactam plus a macrolide - ceftriaxone 1-2 g IV once daily (or co-amoxiclav 1.2 g IV every 8 hours, or benzylpenicillin 1.2 g IV every 6 hours if pneumococcus confirmed) PLUS azithromycin 500 mg once daily (orally or IV) or clarithromycin 500 mg twice daily to cover atypical organisms; total duration about 5-7 days, adjusted to culture results and response, following the national antibiotic guideline. 7. Alternatives: a respiratory fluoroquinolone alone - levofloxacin 750 mg once daily or moxifloxacin 400 mg once daily (IV or oral; preferred in severe penicillin allergy but reserved to limit resistance and TB masking); ceftriaxone plus doxycycline 100 mg twice daily; for MRSA risk add vancomycin or linezolid; for Pseudomonas risk (severe COPD with frequent antibiotics or steroids) piperacillin-tazobactam or cefepime plus a macrolide. 8. Switch from IV to oral when the patient is clinically improving and haemodynamically stable - afebrile for 24-48 hours, heart rate below 100, respiratory rate below 24, systolic BP at least 90 mmHg, oxygen saturation at least 90% on room air, normal mental status - and is able to eat and swallow with a functioning gut; usually after 48-72 hours, using an oral agent of the same or similar spectrum (e.g. amoxicillin-clavulanate plus azithromycin).', null, '[{"point": "5. Eradicate infection, resolve symptoms and signs, prevent complications (sepsis, empyema, respiratory failure) and death, minimise adverse effects and resistance, shortest effective course, return to baseline", "marks": 2}, {"point": "6. Moderate-severe inpatient CAP: IV beta-lactam + macrolide - e.g. ceftriaxone 1-2 g IV once daily (or co-amoxiclav 1.2 g IV 8-hourly/ benzylpenicillin) + azithromycin 500 mg once daily (or clarithromycin 500 mg twice daily) for 5-7 days per national guideline", "marks": 3}, {"point": "7. Respiratory fluoroquinolone alone (levofloxacin 750 mg daily/ moxifloxacin 400 mg daily); ceftriaxone + doxycycline; amoxicillin high dose in mild; vancomycin/ linezolid if MRSA risk; piperacillin-tazobactam if Pseudomonas risk (COPD with frequent antibiotics)", "marks": 3}, {"point": "8. Switch when clinically stable: afebrile > 24-48 h, improving symptoms, HR < 100, RR < 24, SBP ≥ 90, SpO2 ≥ 90%, able to take oral medicines with normal GI absorption, mental status normal; usually by day 2-3", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Pharmacy", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2019-case2', 2, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Dorji is a 55-year-old man who has come to the medical OPD with a 3-day history of worsening shortness of breath, subjective fevers, chills, right-sided chest pain, and a productive cough. The patient states that his initial symptom of shortness of breath began approximately 1 week ago. After several days of not feeling well, he went to the local pharmacy and was given parcetamol and an over-the-counter cough and cold preparation. But he feels that his symptoms are worsening every passing moment. He looked fairly disoriented and anxious. He was admitted to the Medical Ward immediately by the examining physician.
His past medical history includes hypertension (15 years) and COPD (10 years). He used to be a heavy smoker but managed to stop smoking 10 years ago. Following are the medications he was on, prior to admission:
Losartan 25mg mg PO once daily
Hydrochlorothiazide 12.5 mg PO once daily
Salbutamol MDI two inhalations PRN shortness of breath
Paracetamol 500mg po Q 6 h PRN pain
Guaifenesin/dextromethorphan (100 mg/10 mg/5 mL) 2 teaspoonfuls Q 4 h PRN cough
Following are the results of the investigations carried out:
Physical Examination
Vitals: BP 156/90, P 127, RR 31, T 39.1°C;
Lungs: Tachypneic, laboured breathing; coarse rhonchi diffusely throughout right lung fields; decreased breath sounds in right middle and lower lung fields;
Cardiovascular: Audible S1 and S2; tachycardic with regular rhythm
Laboratory (normal range in brackets)
Haemoglobin 12.6g/dL (13.0-18.0)
WBC 17.8 x 10^3/µL (4.0 – 11 x 10^3)
Platelets 220 x 10^3/L (150 – 450 x 10^3)
Plasma sodium 140mEq/L (135 -145)
Plasma potassium 4.3mEq/L (3.5 – 4.5)
Plasma urea 12mg/dL (15 – 45)
Plasma creatinine 1.1mg/dL (0.8 – 1.4)
Chest X-Ray: Right middle and lower lobe airspace disease, likely pneumonia. Left lung is clear. Heart size is normal.
Sputum Gram Stain: Gram (+) cocci in pairs;
Sputum Culture: Pending
He was diagnosed as probable multi-lobar community-acquired pneumonia (CAP) and was put on antibiotic therapy.

9. Enlist how Hospital-acquired Pneumonia (HAP) is different from CAP. How does the empirical choice of antibiotics differ for treatment of HAP? (3+2 marks)
10. Does his past medical history of COPD have any bearing on his current issues? (2 marks)
11. What other supportive management do you think will Dorji require in addition to antibiotic therapy? (3 marks) (10 marks)', '9. Differences: HAP is pneumonia that develops 48 hours or more after hospital admission and was not incubating at admission (ventilator-associated pneumonia develops 48 hours or more after intubation), whereas CAP starts in the community. HAP is caused more often by Gram-negative bacilli (Pseudomonas aeruginosa, Klebsiella, E. coli, Enterobacter, Acinetobacter) and Staphylococcus aureus including MRSA, often multidrug-resistant; it occurs in sicker patients with risk factors such as mechanical ventilation, recent antibiotics, ICU stay, surgery and aspiration, and carries a higher mortality. Empirical choice: for HAP, therapy is broader and based on the local hospital antibiogram and risk of MDR organisms - an antipseudomonal beta-lactam (piperacillin-tazobactam, cefepime, ceftazidime or meropenem), with a second Gram-negative agent (aminoglycoside or ciprofloxacin) in high-risk patients and vancomycin or linezolid if MRSA is likely; then de-escalate according to cultures. For CAP a beta-lactam plus macrolide (or a respiratory fluoroquinolone) covering pneumococcus and atypicals is enough. 10. Yes: COPD impairs mucociliary clearance and lung defences, increasing the risk and severity of pneumonia and colonisation with H. influenzae, Moraxella and, in severe disease, Pseudomonas; pneumonia can trigger an acute exacerbation and respiratory failure; he may need bronchodilators and possibly systemic steroids, and oxygen must be controlled because of the risk of CO2 retention. 11. Supportive care: controlled oxygen to keep SpO2 about 88-92% (COPD) with ABG monitoring; IV fluids and correction of dehydration; paracetamol for fever and pleuritic pain; nebulised bronchodilators (salbutamol, ipratropium); chest physiotherapy and encouraging coughing/ deep breathing; thromboprophylaxis (enoxaparin); nutrition; frequent monitoring of vitals, mental state and urine output; early mobilisation; adjust antihypertensives (BP likely to fall with sepsis); stop the OTC cough suppressant.', null, '[{"point": "9. HAP: onset ≥ 48 h after admission (VAP ≥ 48 h after intubation); organisms - Gram-negatives (Pseudomonas, Klebsiella, E. coli, Acinetobacter), MRSA, often multidrug-resistant; higher mortality; risk factors - ventilation, prior antibiotics, ICU stay", "marks": 3}, {"point": "9. Empirical HAP therapy: broader spectrum guided by local antibiogram and MDR risk - antipseudomonal beta-lactam (piperacillin-tazobactam, cefepime, meropenem) ± aminoglycoside/ fluoroquinolone, + vancomycin/ linezolid if MRSA risk; de-escalate with cultures", "marks": 2}, {"point": "10. Yes - COPD increases risk and severity of pneumonia (impaired clearance), more H. influenzae/ Moraxella/ Pseudomonas, risk of exacerbation and respiratory failure, need for bronchodilators/ steroids and careful oxygen (CO2 retention)", "marks": 2}, {"point": "11. Controlled oxygen (target SpO2 88-92% in COPD), IV fluids/ hydration, antipyretic/ analgesic (paracetamol), bronchodilator nebulisation, chest physiotherapy, VTE prophylaxis, nutrition, monitoring vitals/ ABG, early mobilisation, manage BP", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Pharmacy", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2019-case2', 3, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Dorji is a 55-year-old man who has come to the medical OPD with a 3-day history of worsening shortness of breath, subjective fevers, chills, right-sided chest pain, and a productive cough. The patient states that his initial symptom of shortness of breath began approximately 1 week ago. After several days of not feeling well, he went to the local pharmacy and was given parcetamol and an over-the-counter cough and cold preparation. But he feels that his symptoms are worsening every passing moment. He looked fairly disoriented and anxious. He was admitted to the Medical Ward immediately by the examining physician.
His past medical history includes hypertension (15 years) and COPD (10 years). He used to be a heavy smoker but managed to stop smoking 10 years ago. Following are the medications he was on, prior to admission:
Losartan 25mg mg PO once daily
Hydrochlorothiazide 12.5 mg PO once daily
Salbutamol MDI two inhalations PRN shortness of breath
Paracetamol 500mg po Q 6 h PRN pain
Guaifenesin/dextromethorphan (100 mg/10 mg/5 mL) 2 teaspoonfuls Q 4 h PRN cough
Following are the results of the investigations carried out:
Physical Examination
Vitals: BP 156/90, P 127, RR 31, T 39.1°C;
Lungs: Tachypneic, laboured breathing; coarse rhonchi diffusely throughout right lung fields; decreased breath sounds in right middle and lower lung fields;
Cardiovascular: Audible S1 and S2; tachycardic with regular rhythm
Laboratory (normal range in brackets)
Haemoglobin 12.6g/dL (13.0-18.0)
WBC 17.8 x 10^3/µL (4.0 – 11 x 10^3)
Platelets 220 x 10^3/L (150 – 450 x 10^3)
Plasma sodium 140mEq/L (135 -145)
Plasma potassium 4.3mEq/L (3.5 – 4.5)
Plasma urea 12mg/dL (15 – 45)
Plasma creatinine 1.1mg/dL (0.8 – 1.4)
Chest X-Ray: Right middle and lower lobe airspace disease, likely pneumonia. Left lung is clear. Heart size is normal.
Sputum Gram Stain: Gram (+) cocci in pairs;
Sputum Culture: Pending
He was diagnosed as probable multi-lobar community-acquired pneumonia (CAP) and was put on antibiotic therapy.

12. Do you think the treatment of his COPD require optimization? (3 marks)
13. Which agent should be considered if his symptoms of COPD are not controlled by PRN Salbutamol MDI? (3 marks)
14. Describe the steps involved in use of Metered Dose Inhalation (MDI) device. (5 marks) (11 marks)', '12. Yes. He has had COPD for 10 years but uses only PRN salbutamol, and he has now had a serious event (pneumonia, which may be an exacerbation trigger). His COPD should be reassessed when stable - spirometry, symptom scores (mMRC, CAT) and exacerbation history (GOLD group) - and maintenance therapy started with a long-acting bronchodilator; inhaler technique and adherence checked; influenza and pneumococcal vaccination given; pulmonary rehabilitation offered; and he should stay off tobacco. 13. A long-acting bronchodilator for maintenance: a long-acting muscarinic antagonist (LAMA) such as tiotropium 18 mcg once daily (or umeclidinium) or a long-acting beta-2 agonist (LABA) such as salmeterol 50 mcg twice daily or formoterol; if symptoms persist, LAMA + LABA combination; an inhaled corticosteroid is added (as LABA/ICS or triple therapy) only if exacerbations continue and blood eosinophils are 300 cells/µL or more. Salbutamol remains as reliever. 14. MDI technique: (1) remove the cap and check the mouthpiece is clean; (2) shake the inhaler well (prime with test sprays if new or unused for some days); (3) sit or stand upright and breathe out gently and fully, away from the inhaler; (4) put the mouthpiece between the teeth and seal the lips around it (or use a spacer); (5) start to breathe in slowly and deeply through the mouth and at the same time press the canister once; (6) keep breathing in slowly until the lungs are full; (7) remove the inhaler and hold the breath for about 10 seconds or as long as comfortable; (8) breathe out slowly; (9) wait about 30-60 seconds and shake again before a second puff; (10) replace the cap; rinse the mouth after steroid inhalers; clean the actuator weekly and watch the dose counter. A spacer helps patients who cannot coordinate pressing and breathing.', null, '[{"point": "12. Yes - only PRN SABA for 10-year COPD; needs assessment (spirometry, symptoms mMRC/ CAT, exacerbation history - this event); add long-acting bronchodilator maintenance, inhaler technique, vaccines, pulmonary rehabilitation", "marks": 3}, {"point": "13. Long-acting bronchodilator: LAMA (tiotropium 18 mcg once daily) or LABA (salmeterol, formoterol); LAMA + LABA if persistent; add ICS if frequent exacerbations and eosinophils ≥ 300", "marks": 3}, {"point": "14. Steps: remove cap, shake, (prime if new), breathe out fully away from mouthpiece, seal lips, start slow deep breath and press canister once, continue to inhale slowly, hold breath ~10 s, breathe out slowly, wait 30-60 s before next puff, replace cap; spacer use, rinse mouth after steroid, clean actuator, check dose counter", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 11,
    1188, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Pharmacy", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2019-case2', 4, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.5, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Dorji is a 55-year-old man who has come to the medical OPD with a 3-day history of worsening shortness of breath, subjective fevers, chills, right-sided chest pain, and a productive cough. The patient states that his initial symptom of shortness of breath began approximately 1 week ago. After several days of not feeling well, he went to the local pharmacy and was given parcetamol and an over-the-counter cough and cold preparation. But he feels that his symptoms are worsening every passing moment. He looked fairly disoriented and anxious. He was admitted to the Medical Ward immediately by the examining physician.
His past medical history includes hypertension (15 years) and COPD (10 years). He used to be a heavy smoker but managed to stop smoking 10 years ago. Following are the medications he was on, prior to admission:
Losartan 25mg mg PO once daily
Hydrochlorothiazide 12.5 mg PO once daily
Salbutamol MDI two inhalations PRN shortness of breath
Paracetamol 500mg po Q 6 h PRN pain
Guaifenesin/dextromethorphan (100 mg/10 mg/5 mL) 2 teaspoonfuls Q 4 h PRN cough
Following are the results of the investigations carried out:
Physical Examination
Vitals: BP 156/90, P 127, RR 31, T 39.1°C;
Lungs: Tachypneic, laboured breathing; coarse rhonchi diffusely throughout right lung fields; decreased breath sounds in right middle and lower lung fields;
Cardiovascular: Audible S1 and S2; tachycardic with regular rhythm
Laboratory (normal range in brackets)
Haemoglobin 12.6g/dL (13.0-18.0)
WBC 17.8 x 10^3/µL (4.0 – 11 x 10^3)
Platelets 220 x 10^3/L (150 – 450 x 10^3)
Plasma sodium 140mEq/L (135 -145)
Plasma potassium 4.3mEq/L (3.5 – 4.5)
Plasma urea 12mg/dL (15 – 45)
Plasma creatinine 1.1mg/dL (0.8 – 1.4)
Chest X-Ray: Right middle and lower lobe airspace disease, likely pneumonia. Left lung is clear. Heart size is normal.
Sputum Gram Stain: Gram (+) cocci in pairs;
Sputum Culture: Pending
He was diagnosed as probable multi-lobar community-acquired pneumonia (CAP) and was put on antibiotic therapy.

15. To what pharmacological category of antihypertensives does hydrochlorothiazide belong? Give its mechanism of action.(2+3 marks)
16. Which of the prior medicines that he was on should be stopped upon discharge? (2 marks)
17. What can be done to prevent pneumonia in susceptible population? (2 marks) (9 marks)', '15. Hydrochlorothiazide is a thiazide diuretic (benzothiadiazine). Mechanism: it inhibits the Na+/Cl- cotransporter in the early distal convoluted tubule, so less sodium and chloride (and water) are reabsorbed. Initially BP falls because plasma volume and cardiac output fall; with continued use, volume partly returns but peripheral vascular resistance stays low (a direct vasodilator effect and reduced vascular sodium), which maintains the antihypertensive effect. It increases potassium and magnesium loss, reduces calcium excretion and can raise uric acid, glucose and lipids. 16. The over-the-counter guaifenesin/ dextromethorphan cough and cold preparation should be stopped: suppressing a productive cough in pneumonia/ COPD hinders sputum clearance, evidence of benefit is poor, and it may have masked worsening symptoms. Paracetamol may be continued only as needed for pain or fever; his antihypertensives (losartan, hydrochlorothiazide) continue with review of BP control. 17. Prevention: vaccination - pneumococcal vaccines (PCV and/or PPSV23) for people aged 65 and over and those with chronic lung, heart, kidney or liver disease, diabetes or immunosuppression; yearly influenza vaccine; COVID-19 vaccine; stopping smoking and avoiding indoor smoke; hand hygiene and cough etiquette; good nutrition and control of chronic diseases; oral care and aspiration precautions in elderly and bedridden patients.', null, '[{"point": "15. Thiazide diuretic (benzothiadiazine)", "marks": 2}, {"point": "15. Inhibits Na+/Cl- cotransporter in distal convoluted tubule → natriuresis, reduced plasma volume and cardiac output; long term reduces peripheral vascular resistance (vasodilation); causes K loss, Ca retention", "marks": 3}, {"point": "16. Stop the OTC guaifenesin/ dextromethorphan cough preparation (cough suppression harmful with productive cough, little benefit) - review need for PRN paracetamol; continue antihypertensives with review", "marks": 2}, {"point": "17. Vaccination (pneumococcal PCV/ PPSV, influenza annually, COVID-19), smoking cessation, hand hygiene, good nutrition, control of chronic diseases, avoid aspiration/ oral care", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 9,
    972, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Pharmacy", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2019-case2', 5, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C2Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C2Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.5, 1 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Lithium toxicity is most likely when lithium is co-prescribed with', null, 'Thiazides (also ACE inhibitors and NSAIDs) reduce renal lithium clearance and raise serum lithium levels.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'omeprazole', false, 1), ('B', 'a thiazide diuretic', true, 2), ('C', 'amoxicillin', false, 3), ('D', 'paracetamol', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Sofosbuvir acts against hepatitis C virus by inhibiting', null, 'Sofosbuvir is a nucleotide prodrug that terminates HCV RNA chains by inhibiting NS5B polymerase.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'the NS5B RNA-dependent RNA polymerase', true, 1), ('B', 'reverse transcriptase', false, 2), ('C', 'the NS3/4A protease', false, 3), ('D', 'the NS5A replication complex protein', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which statin is least affected by CYP3A4 inhibitors such as clarithromycin because it is not mainly metabolised by CYP3A4?', null, 'Rosuvastatin (like pravastatin) has little CYP3A4 metabolism; simvastatin and lovastatin are contraindicated with strong CYP3A4 inhibitors.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Atorvastatin', false, 1), ('B', 'Rosuvastatin', true, 2), ('C', 'Lovastatin', false, 3), ('D', 'Simvastatin', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Among the following hard gelatin capsule sizes, which holds the largest volume of powder?', null, 'Capsule size numbers run from 000 (largest, about 1.37 mL) to 5 (smallest, about 0.13 mL).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Size 000', true, 1), ('B', 'Size 2', false, 2), ('C', 'Size 5', false, 3), ('D', 'Size 0', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Aspirin inhibits cyclo-oxygenase irreversibly by acetylating which amino acid residue in the enzyme?', null, 'Aspirin acetylates serine 530 of COX-1, so platelets lose thromboxane production for their lifetime.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Cysteine', false, 1), ('B', 'Histidine', false, 2), ('C', 'Serine', true, 3), ('D', 'Tyrosine', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
update public.questions set flagged = true, flag_note = 'Uncertain fact: the subject expert must check the answer before publishing.' where id in (select id from me_q where key in ('M30', 'S2'));
insert into public.question_appearances (question_id, year, note) select q.id, 2019, 'Also asked in BCSE 2019 Main Examination, Technical Paper III, Pharmacy (2019 MCQ 23)' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'pharmacy') and q.ai_review->'source'->>'year' = '2021' and strpos(q.stem, 'What is the Rotary-Die process used for?') > 0 on conflict do nothing;
insert into public.question_appearances (question_id, year, note) select q.id, 2019, 'Also asked in BCSE 2019 Main Examination, Technical Paper III, Pharmacy (2019 short answer 3)' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'pharmacy') and q.ai_review->'source'->>'year' = '2022' and strpos(q.stem, 'Explain the importance of AWaRe (A, access; Wa, watch; Re, reserve) classification of') > 0 on conflict do nothing;
commit;

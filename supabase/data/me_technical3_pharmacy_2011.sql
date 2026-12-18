-- ME Paper III (Technical, Pharmacy): CSCE 2011, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'pharmacy', 'Pharmacy' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'pharmacy') is null then raise exception 'unknown specialisation pharmacy'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A prescription order for an antibiotic preparation includes the directions, "ii gtt AU q.i.d." What auxiliary label should be affixed to the prescription order container?', null, 'AU (auris utraque) = both ears; gtt = drops, so the label is ''For the Ear''.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): CSCE 2011, batch 1", "source": {"title": "CSCE 2011 Main Examination, Technical Paper III, Pharmacy", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'For the Eye.', false, 1), ('B', 'For Rectal Use.', false, 2), ('C', 'For the Ear', true, 3), ('D', 'Take With Meals.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'To dispense an order calling for: prednisone 5 mg, one t.i.d. X 3 days; one b.i.d. X 3 days; one q.d. X 3 days, the total medication needed is:', null, '3 + 3 + 3 doses t.i.d. = 9, b.i.d. = 6, q.d. = 3: 9 + 6 + 3 = 18 tablets.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): CSCE 2011, batch 1", "source": {"title": "CSCE 2011 Main Examination, Technical Paper III, Pharmacy", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '21 tablets.', false, 1), ('B', '18 tablets.', true, 2), ('C', '15 tablets.', false, 3), ('D', '24 tablets.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'An example of a major drug-drug interaction would be:', null, 'Warfarin with aspirin greatly increases bleeding risk (antiplatelet effect, gastric erosion) - a major interaction.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): CSCE 2011, batch 1", "source": {"title": "CSCE 2011 Main Examination, Technical Paper III, Pharmacy", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'digoxin-diltiazem.', false, 1), ('B', 'warfarin-aspirin.', true, 2), ('C', 'Penicillin-cephalexin.', false, 3), ('D', 'hydrocodone-codeine', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The appearance of crystals in mannitol injection would indicate that the product:', null, 'Mannitol 15-25% crystallises when cold; warm to dissolve and check before use.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): CSCE 2011, batch 1", "source": {"title": "CSCE 2011 Main Examination, Technical Paper III, Pharmacy", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Was exposed to excessive cold.', true, 1), ('B', 'Contains impurities and should be returned.', false, 2), ('C', 'Was formulated using sterile saline.', false, 3), ('D', 'Has settled during shipping.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Hiv Protease Inhibitors', null, 'Ritonavir is a protease inhibitor (now used mainly as a pharmacokinetic booster); zidovudine is an NRTI, nevirapine an NNRTI.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): CSCE 2011, batch 1", "source": {"title": "CSCE 2011 Main Examination, Technical Paper III, Pharmacy", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Ritonavir', true, 1), ('B', 'Interferone', false, 2), ('C', 'Nevirapine', false, 3), ('D', 'Zidovudine', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'HIV drug most likely to change serum concentrations of fluoxetine (Prozac®)', null, 'Ritonavir strongly inhibits CYP enzymes including CYP2D6, raising fluoxetine levels.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): CSCE 2011, batch 1", "source": {"title": "CSCE 2011 Main Examination, Technical Paper III, Pharmacy", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Zidovudine', false, 1), ('B', 'Stavudine', false, 2), ('C', 'Ritonavir', true, 3), ('D', 'Lamivudine', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'First available reverse transcriptase drug for treatment of HIV-1; a deoxythymidine analogue', null, 'Zidovudine (AZT), a thymidine analogue NRTI, was the first anti-HIV drug (1987).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): CSCE 2011, batch 1", "source": {"title": "CSCE 2011 Main Examination, Technical Paper III, Pharmacy", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Stavudine', false, 1), ('B', 'Lamivudine', false, 2), ('C', 'Zidovudine', true, 3), ('D', 'Ritonavir', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Development of resistance to acyclovir (Zovirax) in varicella-zoster virus', null, 'Among the options, altered viral DNA polymerase is a recognised mechanism (the commonest is loss of viral thymidine kinase).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): CSCE 2011, batch 1", "source": {"title": "CSCE 2011 Main Examination, Technical Paper III, Pharmacy", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'All of the above', false, 1), ('B', 'Increased Acyclovir metabolism', false, 2), ('C', 'Increased Acyclovir transport out of the cell', false, 3), ('D', 'Alteration in Viral DNA Polymerase', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Your dispensary has the following Anti bacterial
1. Erythromycins 2. Cephalosporins 3. Tetracyclines
The anti bacterial from the above which is generally safe to prescribe in pregnancy are:', null, 'Erythromycin (not the estolate) and cephalosporins are generally considered safe; tetracyclines stain teeth and bone.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): CSCE 2011, batch 1", "source": {"title": "CSCE 2011 Main Examination, Technical Paper III, Pharmacy", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2&3', false, 1), ('B', '1 & 2&3', false, 2), ('C', '1 & 3', false, 3), ('D', '1 &2', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Antibacterial that inhibits cell wall synthesis:', null, 'Vancomycin binds D-Ala-D-Ala and blocks peptidoglycan synthesis; the others inhibit protein synthesis.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): CSCE 2011, batch 1", "source": {"title": "CSCE 2011 Main Examination, Technical Paper III, Pharmacy", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Vancomycin', true, 1), ('B', 'Streptomycin', false, 2), ('C', 'Doxycycline', false, 3), ('D', 'Gentamicin', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Ototoxicity and Nephro-toxicity are associated with this antibiotic', null, 'Amikacin is an aminoglycoside: ototoxic and nephrotoxic.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): CSCE 2011, batch 1", "source": {"title": "CSCE 2011 Main Examination, Technical Paper III, Pharmacy", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Amikacin', true, 1), ('B', 'Ceftriaxone', false, 2), ('C', 'Aztreonam', false, 3), ('D', 'Cefotaxime', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Mediators in acute inflammation: Pain', null, 'Bradykinin (with prostaglandins) produces the pain of acute inflammation.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): CSCE 2011, batch 1", "source": {"title": "CSCE 2011 Main Examination, Technical Paper III, Pharmacy", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Serotinin', false, 1), ('B', 'Bradykinin', true, 2), ('C', 'Lekotrienes', false, 3), ('D', 'Histamine', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following drugs should not be administered to a patient with CCF because the drugs may reduce contractibility and also nopt be administered in asthmatic patient as it may decrease bronchiolar smooth muscle', null, 'Metoprolol, a beta-blocker, is negatively inotropic in decompensated failure and can cause bronchospasm.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): CSCE 2011, batch 1", "source": {"title": "CSCE 2011 Main Examination, Technical Paper III, Pharmacy", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Terbutalin', false, 1), ('B', 'Atropine', false, 2), ('C', 'Metoprolol', true, 3), ('D', 'Digoxin', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The following are not a class I Anti arrhythmic drugs:', null, 'Verapamil is class IV (calcium channel blocker); quinidine Ia, lidocaine Ib, encainide Ic.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): CSCE 2011, batch 1", "source": {"title": "CSCE 2011 Main Examination, Technical Paper III, Pharmacy", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Encainide', false, 1), ('B', 'Verampamil', true, 2), ('C', 'Lidocaine', false, 3), ('D', 'Quinidine Gluconate', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is a Ace inhibitor', null, 'Enalapril is an ACE inhibitor (prodrug of enalaprilat).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): CSCE 2011, batch 1", "source": {"title": "CSCE 2011 Main Examination, Technical Paper III, Pharmacy", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Enalapril', true, 1), ('B', 'Bisoprolol', false, 2), ('C', 'Nifedipine', false, 3), ('D', 'Hydralazine', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Antihypertensive drugs belonging to the same class', null, 'Nifedipine, verapamil and diltiazem are all calcium channel blockers.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): CSCE 2011, batch 1", "source": {"title": "CSCE 2011 Main Examination, Technical Paper III, Pharmacy", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Clonidine,Guanabenz,terazosin', false, 1), ('B', 'Lissinopril,Fisinopril, propopanolol', false, 2), ('C', 'Doxazosin, Prazocin,metoprolol', false, 3), ('D', 'Nefedipine,verampamil,diltiazem', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Mechanism of action of Diltiazem:', null, 'Diltiazem is a benzothiazepine L-type calcium channel blocker.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): CSCE 2011, batch 1", "source": {"title": "CSCE 2011 Main Examination, Technical Paper III, Pharmacy", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Alpha 1 receptor antagonist', false, 1), ('B', 'Inhibition of ACE', false, 2), ('C', 'Blockade of Calcium channel', true, 3), ('D', 'Beta 1 receptor antagonist', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Mechanism of action of Losartan', null, 'Losartan blocks angiotensin II at the AT1 receptor.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): CSCE 2011, batch 1", "source": {"title": "CSCE 2011 Main Examination, Technical Paper III, Pharmacy", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'None of the above', false, 1), ('B', 'Angiotensin antagonist', true, 2), ('C', 'A & B', false, 3), ('D', 'ACE inhibitor', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The most effective anti-emetic for patient receiving Cisplatin', null, '5-HT3 antagonists (ondansetron) are the most effective single agents against cisplatin emesis (now given with dexamethasone ± an NK1 antagonist).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): CSCE 2011, batch 1", "source": {"title": "CSCE 2011 Main Examination, Technical Paper III, Pharmacy", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Both', false, 1), ('B', 'Metoclopramide', false, 2), ('C', 'Neither', false, 3), ('D', 'Ondansetron', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Centrally acting anti-emetic', null, 'Chlorpromazine blocks D2 receptors in the chemoreceptor trigger zone.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): CSCE 2011, batch 1", "source": {"title": "CSCE 2011 Main Examination, Technical Paper III, Pharmacy", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Chlorpromazine', true, 1), ('B', 'Lidocaine', false, 2), ('C', 'Bismuth sub salicylate', false, 3), ('D', 'Cholestyramine', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Drugs used to correct Hyperglycemia associated with type II diabetes', null, 'Both insulin and sulfonylureas lower glucose in type 2 diabetes.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): CSCE 2011, batch 1", "source": {"title": "CSCE 2011 Main Examination, Technical Paper III, Pharmacy", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Neither', false, 1), ('B', 'Both', true, 2), ('C', 'Sulfonylurease', false, 3), ('D', 'Insulin', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'One of your Technicians needs to fill a child''s prescription and only has the adult dose. He asks you what Clark''s Rule is for calculating children''s dosage. What do you tell him?', null, 'Clark''s rule: child dose = adult dose x (weight in pounds / 150).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): CSCE 2011, batch 1", "source": {"title": "CSCE 2011 Main Examination, Technical Paper III, Pharmacy", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Take the age of the child, divide it by the age of the child plus 12 and multiply it by the adult dose', false, 1), ('B', 'Take the adult dose X (the weight of the child/150)', true, 2), ('C', 'Take the adult dose X the weight of the child and subtract 150', false, 3), ('D', 'Take the age of the child, divide it by 12, and multiply that by the adult dose', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'You tell your employee that he can also calculate the dosage using Young''s Rule. What is Young''s Rule?', null, 'Young''s rule: child dose = age / (age + 12) x adult dose.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): CSCE 2011, batch 1", "source": {"title": "CSCE 2011 Main Examination, Technical Paper III, Pharmacy", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '(Adult dose/150) X weight of child', false, 1), ('B', 'Age of child/(age of adult - 12) X adult dose', false, 2), ('C', '(Age of child + 12)/age of adult X years of child''s age', false, 3), ('D', 'Years of child age/(age of child + 12) X adult dose', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is an antidote for Acetaminophen Toxicity', null, 'N-acetylcysteine replenishes glutathione and detoxifies NAPQI.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): CSCE 2011, batch 1", "source": {"title": "CSCE 2011 Main Examination, Technical Paper III, Pharmacy", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Atropine', false, 1), ('B', 'Acetylcysteine', true, 2), ('C', 'Naloxone', false, 3), ('D', 'Pyridoxine', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In the treatment of Tuberculosis as per the national TB Guideline Bhutan 4 FDC(adult) contains', null, 'WHO adult 4FDC: rifampicin 150 + isoniazid 75 + pyrazinamide 400 + ethambutol 275 mg.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): CSCE 2011, batch 1", "source": {"title": "CSCE 2011 Main Examination, Technical Paper III, Pharmacy", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'RHZE 75/75/400/275', false, 1), ('B', 'RHZE150/75/400/500', false, 2), ('C', 'RHZE150/75/400/275', true, 3), ('D', 'RHZE 300/150/200', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In the new Guideline for Immunization in Bhutan Hepatitis B vaccine (monovalent) is given to a child at :', null, 'Monovalent hepatitis B vaccine is given at birth, ideally within 24 hours; later doses are in the pentavalent vaccine at 6, 10, 14 weeks.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "flag", "issues": ["Uncertain: a fact in this answer could not be confirmed from a reliable source; the subject expert must check it before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): CSCE 2011, batch 1", "source": {"title": "CSCE 2011 Main Examination, Technical Paper III, Pharmacy", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Birth within 24 hours', true, 1), ('B', 'First contact', false, 2), ('C', 'None of the above', false, 3), ('D', '6, 10 and 14 weeks', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'List down the various procedures in preparation of the annual indents for drugs. Mention the formula used. (5 marks)', 'Procedures: 1. Form an indent team (pharmacist, store in-charge, clinicians) and follow the schedule issued by the central medical store. 2. List items using the national essential medicines list and the facility''s level. 3. Collect actual consumption for the past 12 months from stock (bin) cards and ledgers. 4. Adjust consumption for days out of stock, losses, expiries, and expected changes - new services, more patients, disease outbreaks, new treatment guidelines. 5. Find the stock on hand (physical count) and stock already ordered but not received. 6. Add buffer (safety) stock, often about 3 months or 25%. 7. Calculate the quantity of each item, cost it and fit it to the budget (use VEN/ ABC analysis to prioritise). 8. Fill the indent form, get it checked and approved, and submit on time. Formula: Quantity to indent = (Average monthly consumption x number of months to cover) + Buffer stock - (Stock on hand + Stock on order). Adjusted monthly consumption = total consumed / (months in period - months out of stock). Alternatively the morbidity method uses number of episodes x standard treatment quantity.', null, '[{"point": "Procedures: review the essential medicines list/ formulary; collect consumption data from stock cards/ registers for the past 12 months; adjust for stock-outs, expiries, losses and changes in services/ patient load; check stock on hand and stock on order; add buffer stock; prepare the indent in the prescribed format within the deadline and get it verified/ approved", "marks": 3}, {"point": "Formula (consumption method): quantity required = (average monthly consumption x months of the indent period) + buffer stock - (stock on hand + stock on order); adjusted consumption for stock-out days", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "flag", "issues": ["Bhutan''s exact indent forms and buffer period could not be confirmed; the general WHO/ MSH consumption method is given.", "Uncertain: a fact in this answer could not be confirmed from a reliable source; the subject expert must check it before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): CSCE 2011, batch 1", "source": {"title": "CSCE 2011 Main Examination, Technical Paper III, Pharmacy", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'S1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'List down the objective of the Essential Drugs program (5 marks)', 'Objectives of the Essential Drugs Programme: 1. To make safe, effective and good-quality essential medicines available and accessible, in adequate quantities and at all times, at every level of the health care system (national referral hospital down to basic health units), free of charge in Bhutan. 2. To ensure the quality, safety and efficacy of medicines supplied, through quality assurance in procurement and storage. 3. To promote rational use of medicines - rational prescribing and dispensing, standard treatment guidelines, a national formulary, and patient education - to reduce misuse such as excessive antibiotics and injections. 4. To use limited resources efficiently and cost-effectively through selection of an essential list, generic procurement by competitive tender, good quantification, storage and distribution, so waste and expiry are minimised. 5. To develop human resources and a management information system for drug supply, and to support regulation and research.', null, '[{"point": "Ensure availability and accessibility of essential medicines at all health facilities at all times", "marks": 1.5}, {"point": "Ensure safety, efficacy and good quality of medicines (quality assurance)", "marks": 1}, {"point": "Promote rational use of medicines by prescribers, dispensers and the public", "marks": 1.5}, {"point": "Cost-effective selection, procurement, storage and distribution; affordability and efficient use of limited resources; build capacity/ human resources", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "flag", "issues": ["Source: Ministry of Health Bhutan, National Drug Policy 2007 https://moh.gov.bt/wp-content/uploads/2025/01/National-Drug-Policy-2007.pdf", "Uncertain: a fact in this answer could not be confirmed from a reliable source; the subject expert must check it before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): CSCE 2011, batch 1", "source": {"title": "CSCE 2011 Main Examination, Technical Paper III, Pharmacy", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'S2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'What do you understand by Pharmacovigilance? List down its importance in drug safety (5 marks)', 'Pharmacovigilance is defined by WHO as the science and activities relating to the detection, assessment, understanding and prevention of adverse effects or any other medicine-related problem. It is carried out mainly through spontaneous reporting of suspected adverse drug reactions by health workers (and patients) to the national pharmacovigilance centre, which sends them to the WHO global database (VigiBase, Uppsala Monitoring Centre). Importance in drug safety: 1. Clinical trials are small and short and exclude children, pregnant women and the elderly, so rare, delayed and long-term reactions are only found after marketing. 2. It identifies new signals, risk factors and drug interactions. 3. It allows regulatory action - label changes, warnings, restricted use or withdrawal (e.g. rofecoxib). 4. It detects substandard and falsified products and medication errors. 5. It improves patient care and rational use by informing prescribers and patients, and builds public confidence in medicines and vaccines (AEFI surveillance).', null, '[{"point": "Definition (WHO): the science and activities relating to the detection, assessment, understanding and prevention of adverse effects or any other medicine-related problem", "marks": 2}, {"point": "Importance: detects rare/ long-term/ new ADRs not seen in trials; identifies risk factors and interactions; supports regulatory action (label changes, withdrawal); detects substandard/ falsified products and medication errors; promotes rational and safe use and public confidence; collects data in special groups (children, pregnancy, elderly)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): CSCE 2011, batch 1", "source": {"title": "CSCE 2011 Main Examination, Technical Paper III, Pharmacy", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'S3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Mention the role of communication in good dispensing practice. (5 marks)', 'Communication is central to good dispensing practice: 1. With the prescriber - clarify illegible or incomplete prescriptions, wrong doses, allergies and interactions before dispensing; this prevents medication errors. 2. With the patient - receive the prescription and confirm the patient''s identity and history; explain the name and purpose of each medicine, the dose, how and when to take it (before/ after food), how long to continue, and how to store it. 3. Explain expected side effects and what to do about them, interactions with other medicines, food or alcohol, and what to do if a dose is missed. 4. Use simple language the patient understands (Dzongkha, English or local language), pictograms and clear labels, demonstrate devices (inhalers, eye drops), and check understanding by asking the patient to repeat back; give privacy and show respect. 5. With colleagues - clear handover and documentation. Good communication improves adherence, reduces errors and misuse, and builds trust, which are the aims of rational drug use.', null, '[{"point": "Clarifying the prescription with the prescriber (illegible, wrong dose, interactions) - prevents errors", "marks": 1}, {"point": "Giving the patient clear information: name and purpose of medicine, dose, how and when to take, duration, storage", "marks": 1.5}, {"point": "Warning about side effects, interactions, precautions; what to do if a dose is missed", "marks": 1}, {"point": "Checking understanding (teach-back), in a language the patient understands, with written/ pictorial labels; privacy and respect", "marks": 1}, {"point": "Result: better adherence, rational use, patient safety and trust", "marks": 0.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): CSCE 2011, batch 1", "source": {"title": "CSCE 2011 Main Examination, Technical Paper III, Pharmacy", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'S4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case Study II
A 30-year-old pregnant woman presents to your pharmacy with a new prescription for cefalexin 500 mg three times a day for one week. She is worried about possible effects on the developing baby.

1. What organisms cause urinary tract infections (UTI)?
2. What is the incidence of UTI in pregnancy? (8 marks)', '1. Most UTIs are caused by bowel organisms ascending the urethra: Escherichia coli (70-90%), other Enterobacteriaceae (Klebsiella, Proteus mirabilis, Enterobacter), Staphylococcus saprophyticus in young women, Enterococcus faecalis and Group B streptococcus (Streptococcus agalactiae - important in pregnancy because of neonatal infection), and Pseudomonas or Candida in catheterised or complicated cases. 2. UTI is the commonest bacterial infection in pregnancy. Asymptomatic bacteriuria occurs in about 2-10% of pregnant women (similar to non-pregnant women), but because of hormonal (progesterone) dilatation of the ureters and urinary stasis, 20-40% of untreated cases progress to pyelonephritis; acute cystitis occurs in about 1-2% and acute pyelonephritis in about 1-2% of pregnancies, mostly in the second and third trimesters.', null, '[{"point": "1. Escherichia coli (about 70-90%); Klebsiella, Proteus, Enterobacter; Staphylococcus saprophyticus; Group B streptococcus and Enterococcus (important in pregnancy); Pseudomonas in complicated cases", "marks": 4}, {"point": "2. Asymptomatic bacteriuria about 2-10% of pregnancies; acute cystitis about 1-2%; pyelonephritis about 1-2% (up to 20-40% of untreated bacteriuria progress); UTI is the commonest bacterial infection in pregnancy", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): CSCE 2011, batch 1", "source": {"title": "CSCE 2011 Main Examination, Technical Paper III, Pharmacy", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2011-case2', 1, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case Study II
A 30-year-old pregnant woman presents to your pharmacy with a new prescription for cefalexin 500 mg three times a day for one week. She is worried about possible effects on the developing baby.

3. What are the presenting features, signs and symptoms of UTI?
4. What are the possible complications of UTI during pregnancy (10 marks)', '3. Lower UTI (cystitis): burning pain on passing urine (dysuria), frequency and urgency (which may be confused with normal pregnancy symptoms), suprapubic pain or discomfort, cloudy or offensive urine and sometimes haematuria; usually no fever. Upper UTI (acute pyelonephritis): fever and rigors, loin/ flank pain and costovertebral angle tenderness, nausea and vomiting, tachycardia, malaise; may progress to sepsis. Asymptomatic bacteriuria: significant bacteria in urine (≥10^5 CFU/mL) without symptoms - found only by screening urine culture. Investigations: urine dipstick (nitrites, leucocyte esterase) and mid-stream urine culture and sensitivity. 4. Complications - maternal: acute pyelonephritis, urosepsis and septic shock, respiratory distress (ARDS), anaemia, transient renal dysfunction, recurrent infection, and an association with hypertension/ pre-eclampsia; fetal and neonatal: preterm labour and preterm birth, low birth weight, intrauterine growth restriction, increased perinatal mortality, and neonatal Group B streptococcal sepsis.', null, '[{"point": "3. Cystitis: dysuria, frequency, urgency, suprapubic pain, haematuria, cloudy/ smelly urine; pyelonephritis: fever, rigors, loin/ flank pain, renal angle tenderness, nausea/ vomiting; dipstick nitrite/ leucocytes; asymptomatic bacteriuria has no symptoms", "marks": 5}, {"point": "4. Maternal: pyelonephritis, sepsis/ septic shock, ARDS, anaemia, renal impairment, recurrence; fetal: preterm labour/ birth, low birth weight, intrauterine growth restriction, perinatal death, neonatal GBS infection; pre-eclampsia association", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): CSCE 2011, batch 1", "source": {"title": "CSCE 2011 Main Examination, Technical Paper III, Pharmacy", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2011-case2', 2, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case Study II
A 30-year-old pregnant woman presents to your pharmacy with a new prescription for cefalexin 500 mg three times a day for one week. She is worried about possible effects on the developing baby.

5. What are the management recommendations for cystitis in pregnancy?
6. Which antibiotics used to treat UTI can be safely prescribed in pregnancy? (10 marks)', '5. Cystitis (and asymptomatic bacteriuria) in pregnancy should always be treated because of the risk of pyelonephritis and preterm birth. Send a mid-stream urine sample for culture before starting treatment; start an empirical antibiotic that is safe in pregnancy (e.g. cefalexin 500 mg two or three times daily, nitrofurantoin 100 mg modified-release twice daily - not near term - or amoxicillin if sensitive) for 5-7 days, then adjust to the culture result; advise plenty of fluids and paracetamol for discomfort; send a repeat urine culture 7-14 days after treatment as a test of cure and screen regularly for the rest of the pregnancy; refer urgently for hospital admission and IV antibiotics (e.g. ceftriaxone) if there is fever, loin pain, vomiting or signs of sepsis; consider low-dose prophylaxis (cefalexin or nitrofurantoin at night) after recurrent infections. 6. Considered safe: beta-lactams - penicillins such as amoxicillin, ampicillin and amoxicillin-clavulanate (avoid co-amoxiclav near preterm delivery because of necrotising enterocolitis concerns), and cephalosporins such as cefalexin, cefuroxime, cefixime and ceftriaxone; nitrofurantoin in the first and second trimesters; fosfomycin single dose.', null, '[{"point": "5. Always treat (also asymptomatic bacteriuria); send MSU culture before treatment; empirical antibiotic safe in pregnancy for 5-7 days, adjusted to sensitivity; fluids, paracetamol for pain/ fever; repeat culture 1-2 weeks after (test of cure) and monthly screening; refer if fever/ loin pain (pyelonephritis - IV antibiotics); prophylaxis if recurrent", "marks": 5}, {"point": "6. Penicillins (amoxicillin, co-amoxiclav - local resistance), cephalosporins (cefalexin, cefuroxime, ceftriaxone), nitrofurantoin (avoid at term); fosfomycin", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): CSCE 2011, batch 1", "source": {"title": "CSCE 2011 Main Examination, Technical Paper III, Pharmacy", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2011-case2', 3, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case Study II
A 30-year-old pregnant woman presents to your pharmacy with a new prescription for cefalexin 500 mg three times a day for one week. She is worried about possible effects on the developing baby.

7. Which antibiotics used to treat UTI can be used with caution during pregnancy?
8. Which antibiotics used to treat UTI should be avoided or are contraindicated during pregnancy? (10 marks)', '7. Use with caution: nitrofurantoin - safe in early pregnancy but avoided at term or in labour because it may cause neonatal haemolytic anaemia (and in G6PD deficiency); trimethoprim - a folate antagonist, avoided in the first trimester (neural tube risk) or given with folic acid supplementation; co-trimoxazole - trimethoprim effect in early pregnancy and sulfonamide in late pregnancy may displace bilirubin (neonatal jaundice/ kernicterus); gentamicin and other aminoglycosides - only for serious infections such as pyelonephritis or sepsis, short courses with level monitoring because of fetal ototoxicity and nephrotoxicity. 8. Avoid/ contraindicated: tetracyclines including doxycycline (discolouration of teeth, impaired bone growth, maternal hepatotoxicity) - especially after 15 weeks; fluoroquinolones such as ciprofloxacin and norfloxacin (arthropathy in juvenile animals; use only if no alternative); streptomycin and kanamycin (eighth-nerve damage and deafness in the fetus); chloramphenicol (grey baby syndrome near term); trimethoprim in the first trimester and sulfonamides near term.', null, '[{"point": "7. Nitrofurantoin (avoid at term/ near delivery - neonatal haemolysis; G6PD); trimethoprim/ co-trimoxazole (folate antagonist - avoid 1st trimester; sulfonamide near term - kernicterus); gentamicin/ aminoglycosides only for serious infection with monitoring", "marks": 5}, {"point": "8. Tetracyclines/ doxycycline (teeth, bone, maternal liver); fluoroquinolones (cartilage damage in animals); trimethoprim in first trimester; sulfonamides in third trimester; aminoglycosides like streptomycin (fetal ototoxicity); chloramphenicol (grey baby)", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): CSCE 2011, batch 1", "source": {"title": "CSCE 2011 Main Examination, Technical Paper III, Pharmacy", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2011-case2', 4, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case Study II
A 30-year-old pregnant woman presents to your pharmacy with a new prescription for cefalexin 500 mg three times a day for one week. She is worried about possible effects on the developing baby.

9. How would you counsel the patient on the medication she has been prescribed?
10. What nutritional advice could you offer the patient to aid a healthy pregnancy? (12 marks)', '9. Counselling: reassure her that cefalexin, a first-generation cephalosporin, has been widely used in pregnancy without evidence of harm to the baby, and that an untreated urine infection is a far greater risk to her and the baby. Take one 500 mg capsule three times a day (about every 8 hours), with or without food, for the full 7 days even if she feels better. Possible side effects: nausea, diarrhoea, vaginal thrush and rash; stop and seek help at once if she develops a widespread rash, swelling or difficulty breathing (ask about penicillin allergy before supplying). Drink plenty of water, empty the bladder regularly and after intercourse, and wipe front to back. Return immediately if she gets fever, chills, loin pain, vomiting, contractions or bleeding. Attend for a repeat urine test after treatment. 10. Nutrition: eat a varied, balanced diet - cereals and pulses, plenty of vegetables and fruit, protein (eggs, lentils, fish, meat), milk and dairy for calcium; she needs only about 300 extra kcal a day in the later trimesters; take iron and folic acid supplements as provided at antenatal care (folic acid 400 micrograms daily from before conception to 12 weeks protects against neural tube defects) and calcium where advised; use iodised salt; avoid alcohol and tobacco (including doma and chewing tobacco), limit caffeine (tea, coffee), avoid raw or undercooked meat and eggs, unpasteurised milk and large amounts of liver (vitamin A); drink plenty of clean water; aim for healthy weight gain, eat small frequent meals for nausea and fibre for constipation.', null, '[{"point": "9. Reassure: cefalexin is a cephalosporin widely used and considered safe in pregnancy; take 500 mg every 8 hours, with or without food, complete the 7-day course; side effects (diarrhoea, nausea, thrush, rash) and allergy warning - penicillin allergy history; report fever, loin pain, bleeding/ contractions; fluids, return for repeat urine test", "marks": 6}, {"point": "10. Balanced diet with extra ~300 kcal in 2nd/3rd trimester; folic acid 400 microgram (from pre-conception to 12 weeks); iron + folic acid supplements, calcium; iodised salt; protein, fruit/ vegetables, dairy; avoid alcohol, smoking, raw/ undercooked meat, unpasteurised milk, excess caffeine, liver/ vitamin A excess; plenty of fluids (also helps UTI); appropriate weight gain", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): CSCE 2011, batch 1", "source": {"title": "CSCE 2011 Main Examination, Technical Paper III, Pharmacy", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2011-case2', 5, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C2Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C2Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 7.0, 1 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case III
Mr Y (61 years) is admitted to the emergency complaining of palpitations, breathlessness and dizziness. He has a 5-day history of some dizziness and palpitations. In the last 24 hours he complained additionally of shortness of breath. He collapsed at home and was then admitted to hospital via the emergency department.
He experienced similar symptoms two months ago but did not seek medical advice at that time and seemed to recover quickly. On examination and review by the admitting doctor the following information is obtained:
Previous medical history: Hypertension (diagnosed 5 years ago), no previous history of cardiovascular disease. The patient is a regular cigarette smoker (>20 per day) and drinks approximately 20 units of alcohol per week.
Drug history: No known allergies. Mr Y had been prescribed Enalaprill tablets 10 mg once daily but was poorly compliant with treatment.
Signs and symptoms on examination: a. Blood pressure 100/70 mmHg; b. Heart rate 175 bpm, irregular; c. Respiratory rate 25 breaths per minute; d. No basal crackles in the lungs.
Diagnosis: Atrial fibrillation.
Relevant test results: Full blood counts, liver function tests, electrolytes and renal function were all normal at admission and throughout the admission to discharge.
Mr Y is subsequently transferred to the Medical ward where his continuing atrial fibrillation is later confirmed as persistent atrial fibrillation. As clinical pharmacist, you are responsible for daily review of drug charts and advice to medical and nursing staff on all aspects of drug treatment for patients on the ward.

3. What are the two options in terms of treatment strategy that may be employed to manage atrial fibrillation? Indicate what would be the most appropriate strategy that you could recommend to the doctor managing this patient and why you think this is the case. (12 marks)', 'The two strategies are: (1) Rate control - the AF is allowed to continue, the ventricular rate is slowed with AV-node blocking drugs (beta-blocker such as bisoprolol/ metoprolol, rate-limiting calcium channel blocker such as diltiazem/ verapamil, or digoxin) and stroke risk is managed with anticoagulation; (2) Rhythm control - sinus rhythm is restored by electrical (DC) cardioversion or pharmacological cardioversion (amiodarone, flecainide) and then maintained with antiarrhythmics (beta-blocker, amiodarone, flecainide, sotalol) or catheter ablation; anticoagulation for at least 3 weeks before and 4 weeks after elective cardioversion if AF has lasted over 48 hours. Recommendation: for Mr Y, rate control is the most appropriate long-term strategy. He is over 60, has persistent AF with hypertension as the likely cause, no heart failure (no crackles) and no reversible cause found; large trials (AFFIRM, RACE) showed no survival advantage for rhythm control over rate control, and rate control avoids the toxicity of antiarrhythmics and is simpler. (In the emergency room, if he had been haemodynamically unstable with a heart rate of 175 and collapse, immediate DC cardioversion would be indicated; rhythm control is also preferred for younger patients, those still symptomatic despite rate control, first-onset AF with a reversible cause, or AF causing heart failure.)', null, '[{"point": "Rate control (slow ventricular rate with beta-blocker, rate-limiting CCB, digoxin; allow AF to continue + anticoagulation) vs rhythm control (restore and maintain sinus rhythm: electrical DC cardioversion or pharmacological - amiodarone, flecainide; then antiarrhythmics)", "marks": 5}, {"point": "Recommendation: rate control for persistent AF in a 61-year-old with hypertension, symptoms not severe now, no heart failure - trials (AFFIRM, RACE) show no mortality benefit of rhythm control, fewer adverse effects; rhythm control if symptoms persist, haemodynamic instability (BP 100/70 on admission - emergency DC cardioversion if unstable), or reversible cause/ first episode", "marks": 7}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): CSCE 2011, batch 1", "source": {"title": "CSCE 2011 Main Examination, Technical Paper III, Pharmacy", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2011-case3', 1, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C3Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C3Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 7.0, 1 from me_q where key = 'C3Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C3Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C3Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case III
Mr Y (61 years) is admitted to the emergency complaining of palpitations, breathlessness and dizziness. He has a 5-day history of some dizziness and palpitations. In the last 24 hours he complained additionally of shortness of breath. He collapsed at home and was then admitted to hospital via the emergency department.
He experienced similar symptoms two months ago but did not seek medical advice at that time and seemed to recover quickly. On examination and review by the admitting doctor the following information is obtained:
Previous medical history: Hypertension (diagnosed 5 years ago), no previous history of cardiovascular disease. The patient is a regular cigarette smoker (>20 per day) and drinks approximately 20 units of alcohol per week.
Drug history: No known allergies. Mr Y had been prescribed Enalaprill tablets 10 mg once daily but was poorly compliant with treatment.
Signs and symptoms on examination: a. Blood pressure 100/70 mmHg; b. Heart rate 175 bpm, irregular; c. Respiratory rate 25 breaths per minute; d. No basal crackles in the lungs.
Diagnosis: Atrial fibrillation.
Relevant test results: Full blood counts, liver function tests, electrolytes and renal function were all normal at admission and throughout the admission to discharge.
Mr Y is subsequently transferred to the Medical ward where his continuing atrial fibrillation is later confirmed as persistent atrial fibrillation. As clinical pharmacist, you are responsible for daily review of drug charts and advice to medical and nursing staff on all aspects of drug treatment for patients on the ward.

4. Assuming a rate control strategy is to be used what class of drug should be the first-line treatment for this patient? If the first-line drug was contraindicated what class of drug could be used as alternative treatment? (8 marks)', 'First line: a beta-blocker (other than sotalol) such as bisoprolol 2.5-10 mg once daily or metoprolol 25-100 mg twice daily; it slows AV conduction, controls the rate at rest and on exercise and also helps his hypertension. Alternative if a beta-blocker is contraindicated (e.g. asthma): a rate-limiting non-dihydropyridine calcium channel blocker - diltiazem (e.g. 60-120 mg three times daily or modified-release) or verapamil (40-120 mg three times daily) - avoided if there is heart failure with reduced ejection fraction. Digoxin is used as monotherapy only in sedentary patients or with heart failure, or added on when one drug is not enough; amiodarone is reserved for when other drugs fail.', null, '[{"point": "First line: a beta-blocker (e.g. bisoprolol 2.5-10 mg daily or metoprolol), also treats hypertension", "marks": 4}, {"point": "Alternative: rate-limiting non-dihydropyridine calcium channel blocker (diltiazem/ verapamil) if asthma etc.; digoxin if sedentary/ heart failure or as add-on; amiodarone only if others fail", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): CSCE 2011, batch 1", "source": {"title": "CSCE 2011 Main Examination, Technical Paper III, Pharmacy", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2011-case3', 2, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C3Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C3Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C3Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C3Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C3Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case III
Mr Y (61 years) is admitted to the emergency complaining of palpitations, breathlessness and dizziness. He has a 5-day history of some dizziness and palpitations. In the last 24 hours he complained additionally of shortness of breath. He collapsed at home and was then admitted to hospital via the emergency department.
He experienced similar symptoms two months ago but did not seek medical advice at that time and seemed to recover quickly. On examination and review by the admitting doctor the following information is obtained:
Previous medical history: Hypertension (diagnosed 5 years ago), no previous history of cardiovascular disease. The patient is a regular cigarette smoker (>20 per day) and drinks approximately 20 units of alcohol per week.
Drug history: No known allergies. Mr Y had been prescribed Enalaprill tablets 10 mg once daily but was poorly compliant with treatment.
Signs and symptoms on examination: a. Blood pressure 100/70 mmHg; b. Heart rate 175 bpm, irregular; c. Respiratory rate 25 breaths per minute; d. No basal crackles in the lungs.
Diagnosis: Atrial fibrillation.
Relevant test results: Full blood counts, liver function tests, electrolytes and renal function were all normal at admission and throughout the admission to discharge.
Mr Y is subsequently transferred to the Medical ward where his continuing atrial fibrillation is later confirmed as persistent atrial fibrillation. As clinical pharmacist, you are responsible for daily review of drug charts and advice to medical and nursing staff on all aspects of drug treatment for patients on the ward.

5. What patient parameters should be monitored to assess therapy with the usual first-line treatment and what is an appropriate treatment target for such parameters? (8 marks)', 'Parameters for beta-blocker rate control: heart rate (apical pulse or ECG) at rest and on exertion - target resting ventricular rate below 110 bpm (lenient control, RACE II) or 60-80 bpm at rest and below 110 bpm on moderate exercise if symptoms persist; avoid bradycardia below 50-60 bpm and heart block (ECG: PR interval, pauses). Blood pressure - avoid hypotension (his BP was 100/70) while aiming long term for below 140/90 mmHg for his hypertension. Symptoms - palpitations, breathlessness, dizziness, exercise tolerance, and signs of heart failure (oedema, crackles). Adverse effects - fatigue, cold extremities, bronchospasm, sleep disturbance, erectile dysfunction. Adherence (he was poorly adherent with enalapril).', null, '[{"point": "Heart rate/ apical pulse at rest and on exercise; target resting ventricular rate <110 bpm (lenient) or 60-80 bpm (strict) if symptomatic", "marks": 4}, {"point": "Blood pressure (hypotension; target <140/90), symptoms (palpitations, breathlessness, dizziness), ECG, signs of heart failure, bradycardia/ heart block, fatigue, bronchospasm; adherence", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): CSCE 2011, batch 1", "source": {"title": "CSCE 2011 Main Examination, Technical Paper III, Pharmacy", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2011-case3', 3, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C3Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C3Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C3Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C3Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C3Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case III
Mr Y (61 years) is admitted to the emergency complaining of palpitations, breathlessness and dizziness. He has a 5-day history of some dizziness and palpitations. In the last 24 hours he complained additionally of shortness of breath. He collapsed at home and was then admitted to hospital via the emergency department.
He experienced similar symptoms two months ago but did not seek medical advice at that time and seemed to recover quickly. On examination and review by the admitting doctor the following information is obtained:
Previous medical history: Hypertension (diagnosed 5 years ago), no previous history of cardiovascular disease. The patient is a regular cigarette smoker (>20 per day) and drinks approximately 20 units of alcohol per week.
Drug history: No known allergies. Mr Y had been prescribed Enalaprill tablets 10 mg once daily but was poorly compliant with treatment.
Signs and symptoms on examination: a. Blood pressure 100/70 mmHg; b. Heart rate 175 bpm, irregular; c. Respiratory rate 25 breaths per minute; d. No basal crackles in the lungs.
Diagnosis: Atrial fibrillation.
Relevant test results: Full blood counts, liver function tests, electrolytes and renal function were all normal at admission and throughout the admission to discharge.
Mr Y is subsequently transferred to the Medical ward where his continuing atrial fibrillation is later confirmed as persistent atrial fibrillation. As clinical pharmacist, you are responsible for daily review of drug charts and advice to medical and nursing staff on all aspects of drug treatment for patients on the ward.

6. What are the two options in terms of antithrombotic prophylaxis in this patient and what are the potential side-effects of each? State which of these is the most appropriate for this patient and why? (12 marks)', 'The two options are an oral anticoagulant - warfarin (target INR 2.0-3.0) or a direct oral anticoagulant (apixaban, rivaroxaban, dabigatran, edoxaban) - or an antiplatelet agent, aspirin 75-300 mg daily. Side effects: anticoagulants cause bleeding (gastrointestinal, intracranial, bruising, haematuria); warfarin also has a narrow therapeutic index with many drug and food interactions, needs regular INR monitoring, and rarely causes skin necrosis and is teratogenic; DOACs need renal dose adjustment and adherence. Aspirin causes dyspepsia, peptic ulceration and GI bleeding, bronchospasm in sensitive asthmatics, and its bleeding risk is close to that of anticoagulants while it prevents far fewer strokes. Most appropriate: oral anticoagulation. Using CHADS2, Mr Y scores 1 (hypertension), and CHA2DS2-VASc also 1 (hypertension; age 61), for which current guidelines recommend that anticoagulation be considered, and aspirin is no longer recommended for stroke prevention in AF. Warfarin reduces stroke risk by about two-thirds, aspirin by only about a fifth. Before starting, assess bleeding risk (HAS-BLED: his alcohol intake and BP control matter), reduce alcohol and control BP, and confirm he can attend INR monitoring and adhere (he has a history of poor adherence).', null, '[{"point": "Options: oral anticoagulant (warfarin, INR 2-3, or a DOAC - apixaban, rivaroxaban, dabigatran) vs antiplatelet aspirin (75-300 mg) - aspirin no longer recommended for stroke prevention in AF", "marks": 4}, {"point": "Side-effects: anticoagulant - bleeding (GI, intracranial), warfarin interactions/ INR monitoring, skin necrosis, teratogenic; aspirin - GI irritation/ ulcer/ bleeding, bronchospasm, less effective", "marks": 4}, {"point": "Most appropriate: anticoagulant - CHADS2 = 1 (hypertension), CHA2DS2-VASc = 1 (hypertension; age 61 <65) → anticoagulation should be considered; assess bleeding risk (HAS-BLED: alcohol, uncontrolled BP); warfarin reduces stroke ~64% vs aspirin ~20%", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): CSCE 2011, batch 1", "source": {"title": "CSCE 2011 Main Examination, Technical Paper III, Pharmacy", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2011-case3', 4, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C3Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C3Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 7.0, 1 from me_q where key = 'C3Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C3Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C3Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case III
Mr Y (61 years) is admitted to the emergency complaining of palpitations, breathlessness and dizziness. He has a 5-day history of some dizziness and palpitations. In the last 24 hours he complained additionally of shortness of breath. He collapsed at home and was then admitted to hospital via the emergency department.
He experienced similar symptoms two months ago but did not seek medical advice at that time and seemed to recover quickly. On examination and review by the admitting doctor the following information is obtained:
Previous medical history: Hypertension (diagnosed 5 years ago), no previous history of cardiovascular disease. The patient is a regular cigarette smoker (>20 per day) and drinks approximately 20 units of alcohol per week.
Drug history: No known allergies. Mr Y had been prescribed Enalaprill tablets 10 mg once daily but was poorly compliant with treatment.
Signs and symptoms on examination: a. Blood pressure 100/70 mmHg; b. Heart rate 175 bpm, irregular; c. Respiratory rate 25 breaths per minute; d. No basal crackles in the lungs.
Diagnosis: Atrial fibrillation.
Relevant test results: Full blood counts, liver function tests, electrolytes and renal function were all normal at admission and throughout the admission to discharge.
Mr Y is subsequently transferred to the Medical ward where his continuing atrial fibrillation is later confirmed as persistent atrial fibrillation. As clinical pharmacist, you are responsible for daily review of drug charts and advice to medical and nursing staff on all aspects of drug treatment for patients on the ward.

7. Assuming the patient is to be discharged on a beta-blocker and aspirin, what counselling does he require? (10 marks)', 'Beta-blocker (e.g. bisoprolol): it slows the heart rate in AF and lowers blood pressure; take one tablet at the same time every day; never stop suddenly because the heart rate can rebound and palpitations or chest pain may occur; possible side effects - tiredness, cold hands and feet, dizziness (rise slowly from sitting or lying), slow pulse, vivid dreams or sleep disturbance, erectile problems and wheeze - report wheezing, fainting, a pulse below 50, breathlessness or ankle swelling; teach him to check his pulse. Aspirin: take 75 mg once daily after food with water; report indigestion, black tarry stools, vomiting blood or unusual bruising/ bleeding; do not take other NSAIDs such as ibuprofen; tell dentists and surgeons he takes aspirin. General: his earlier poor adherence to enalapril must be discussed - use a routine, pill box and reminders; stop smoking (offer support) and cut alcohol (alcohol triggers AF - ''holiday heart''); reduce salt and keep BP controlled; know the symptoms of recurrence (palpitations, breathlessness) and of stroke (FAST: face, arm, speech, time - go to hospital at once); attend follow-up, where anticoagulation may be reviewed.', null, '[{"point": "Beta-blocker: purpose (slows heart, BP), take daily same time, do not stop suddenly (rebound tachycardia/ angina), side effects (tiredness, cold hands, dizziness, slow pulse, wheeze, sleep disturbance, erectile dysfunction), check pulse, rise slowly, report breathlessness/ ankle swelling", "marks": 4}, {"point": "Aspirin: 75 mg once daily after food with water; GI upset, black stools/ bleeding signs; avoid other NSAIDs; inform dentist/ surgeon; limit alcohol", "marks": 3}, {"point": "General: adherence (previous poor compliance with enalapril), stop smoking, reduce alcohol, salt, BP control, recognise symptoms of AF recurrence/ stroke (FAST), follow-up visits", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): CSCE 2011, batch 1", "source": {"title": "CSCE 2011 Main Examination, Technical Paper III, Pharmacy", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2011-case3', 5, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C3Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C3Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C3Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C3Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C3Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Trimethoprim with sulfamethoxazole (co-trimoxazole) is a classic example of', null, 'Sulfamethoxazole blocks dihydropteroate synthase and trimethoprim blocks dihydrofolate reductase: two steps of one pathway, a synergistic, often bactericidal effect.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): CSCE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'chemical incompatibility', false, 1), ('B', 'pharmacokinetic boosting', false, 2), ('C', 'synergism by sequential blockade of folate synthesis', true, 3), ('D', 'antagonism', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following NSAIDs is a selective COX-2 inhibitor?', null, 'Celecoxib spares COX-1, so it causes fewer gastric ulcers, but carries cardiovascular risk.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): CSCE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Indomethacin', false, 1), ('B', 'Ibuprofen', false, 2), ('C', 'Diclofenac', false, 3), ('D', 'Celecoxib', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'How many millilitres of adrenaline 1 in 1000 (1 mg/mL) injection contain a dose of 0.5 mg?', null, '1 in 1000 = 1 g in 1000 mL = 1 mg/mL, so 0.5 mg = 0.5 mL (the adult IM anaphylaxis dose).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): CSCE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '0.5 mL', true, 1), ('B', '1 mL', false, 2), ('C', '0.05 mL', false, 3), ('D', '5 mL', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Using body surface area, what is the dose for a child of BSA 0.865 m2 if the adult dose is 500 mg?', null, 'Child dose = adult dose x BSA / 1.73 m2 = 500 x 0.865 / 1.73 = 250 mg.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): CSCE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '300 mg', false, 1), ('B', '433 mg', false, 2), ('C', '125 mg', false, 3), ('D', '250 mg', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
update public.questions set flagged = true, flag_note = 'Uncertain fact: the subject expert must check the answer before publishing.' where id in (select id from me_q where key in ('M30', 'S1', 'S2'));
insert into public.question_appearances (question_id, year, note) select q.id, 2011, 'Also asked in CSCE 2011 Main Examination, Technical Paper III, Pharmacy (2011 Case I Q1 and Q4)' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'pharmacy') and q.ai_review->'source'->>'year' = '2013' and strpos(q.stem, 'What is hypertension? Classify the Anti-Hypertensive drugs with an example each') > 0 on conflict do nothing;
insert into public.question_appearances (question_id, year, note) select q.id, 2011, 'Also asked in CSCE 2011 Main Examination, Technical Paper III, Pharmacy (2011 Case I Q2)' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'pharmacy') and q.ai_review->'source'->>'year' = '2012' and strpos(q.stem, 'What target blood pressure is appropriate for Mr. Sonam?') > 0 on conflict do nothing;
insert into public.question_appearances (question_id, year, note) select q.id, 2011, 'Also asked in CSCE 2011 Main Examination, Technical Paper III, Pharmacy (2011 Case I Q3)' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'pharmacy') and q.ai_review->'source'->>'year' = '2012' and strpos(q.stem, 'What non-drug approaches can Mr. Sonam adopt to reduce his blood pressure and/') > 0 on conflict do nothing;
insert into public.question_appearances (question_id, year, note) select q.id, 2011, 'Also asked in CSCE 2011 Main Examination, Technical Paper III, Pharmacy (2011 Case I Q5)' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'pharmacy') and q.ai_review->'source'->>'year' = '2012' and strpos(q.stem, 'What first line treatment would be suitable for Mr. Sonam''s hypertension?') > 0 on conflict do nothing;
insert into public.question_appearances (question_id, year, note) select q.id, 2011, 'Also asked in CSCE 2011 Main Examination, Technical Paper III, Pharmacy (2011 Case I Q7)' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'pharmacy') and q.ai_review->'source'->>'year' = '2012' and strpos(q.stem, 'How would you assess Mr. Sonam''s Cardiovascular (CVD) risk?') > 0 on conflict do nothing;
insert into public.question_appearances (question_id, year, note) select q.id, 2011, 'Also asked in CSCE 2011 Main Examination, Technical Paper III, Pharmacy (2011 Case III Q1 and Q2)' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'pharmacy') and q.ai_review->'source'->>'year' = '2018' and strpos(q.stem, 'What is atrial fibrillation (AF)? What are the common symptoms of AF? (2 + 3)') > 0 on conflict do nothing;
commit;

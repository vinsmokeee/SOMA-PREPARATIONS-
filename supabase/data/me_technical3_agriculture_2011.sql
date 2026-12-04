-- ME Paper III (Technical, Agriculture): BCSE 2011, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'agriculture', 'Agriculture' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'agriculture') is null then raise exception 'unknown specialisation agriculture'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Stomata found in the leaf and stem epidermis are used for:', null, 'Stomata are pores, opened and closed by guard cells, through which CO2 enters and O2 and water vapour leave the leaf: gas exchange.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Agriculture", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Gas exchange', true, 1), ('B', 'Water exchange', false, 2), ('C', 'None of the above', false, 3), ('D', 'Nutrient exchange', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Photosynthesis takes place in:', null, 'Photosynthesis takes place in the chloroplasts, which contain chlorophyll (light reactions on the thylakoids, Calvin cycle in the stroma).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Agriculture", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Bundle sheath', false, 1), ('B', 'Cuticle', false, 2), ('C', 'Guard Cell', false, 3), ('D', 'Chloroplast', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Application of fertilizers, soil amendments, or other water soluble products through an irrigation system is called:', null, 'Fertigation is applying fertilisers and other water-soluble products through the irrigation water, usually a drip or sprinkler system.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Agriculture", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Drip irrigation', false, 1), ('B', 'Sprinkler irrigation', false, 2), ('C', 'Fertigation', true, 3), ('D', 'Soil fumigation', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The process of wearing away of the soils and land surface by physical forces (rainfall, flowing water, wind etc.) and anthropogenic agents from one point of the earth''s surface and deposited elsewhere is called:', null, 'Soil erosion is the detachment and transport of soil by water, wind or human action and its deposition elsewhere.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Agriculture", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Soil formation', false, 1), ('B', 'Soil erosion', true, 2), ('C', 'Soil transportation', false, 3), ('D', 'Soil deposition', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Cation Exchange Capacity (CEC) is one way to determine soil fertility. Which of the following soil types is likely to be more fertile? CEC (in meq/100 g soil): Soil A - 20; Soil B - 40; Soil C - 100; Soil D - 80.', null, 'A higher CEC means the soil can hold more exchangeable nutrient cations (Ca, Mg, K), so Soil C (100 meq/100 g) is likely to be most fertile.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Agriculture", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Soil C', true, 1), ('B', 'Soil B', false, 2), ('C', 'Soil D', false, 3), ('D', 'Soil A', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What are the macro-nutrients required for the plants?', null, 'The macronutrients are the primary N, P, K and the secondary Ca, Mg and S; Zn, Fe, Cl and Cu are micronutrients.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Agriculture", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'N, P, K, Fe, Mg, Zn', false, 1), ('B', 'N, P, K, Fe, Cl, Cu', false, 2), ('C', 'N, P, K, Ca, Mg, S', true, 3), ('D', 'N, P, K, Ca, Zn, Fe', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Organic matter that has been decomposed and recycled as a fertilizer and soil amendment is called:', null, 'Compost is decomposed organic matter used as a fertiliser and soil amendment.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Agriculture", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Compost', true, 1), ('B', 'Pesticides', false, 2), ('C', 'Chemical fertilizers', false, 3), ('D', 'Weedicide', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which among the following statements is true for Conservation Tillage or Zero Tillage technique?', null, 'Leaving crop residues on an undisturbed surface increases infiltration, soil water and organic matter and reduces erosion.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Agriculture", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'It is costly and reduces yield', false, 1), ('B', 'It increases the amount of water and organic matter in the soil and decreases erosion', true, 2), ('C', 'It improves soil organic contents but results into soil compaction in the long run', false, 3), ('D', 'It increases the risk of soil erosion and water loss', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A gas in an atmosphere that absorbs and emits radiation within the thermal infrared range is called:', null, 'Greenhouse gases (CO2, CH4, N2O, water vapour) absorb and emit thermal infrared radiation and so warm the atmosphere.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Agriculture", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Liquefied petroleum gas', false, 1), ('B', 'Natural gas', false, 2), ('C', 'Greenhouse gas (GHG)', true, 3), ('D', 'Artificial gas', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Rice blast is one of the important diseases in rice in the country. The disease is caused by:', null, 'Rice blast is caused by the fungus Magnaporthe oryzae (Pyricularia oryzae).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Agriculture", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Nematodes', false, 1), ('B', 'Virus', false, 2), ('C', 'Fungus', true, 3), ('D', 'Bacteria', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Rice hybrids are the F1 progeny of crosses between:', null, 'A hybrid rice variety is the first-generation (F1) offspring of two genetically different rice parent lines, which shows hybrid vigour.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Agriculture", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Rice and Maize with different genetic attributes', false, 1), ('B', 'Rice and wheat with similar genetic attributes', false, 2), ('C', 'Rice varieties having same genetic attributes', false, 3), ('D', 'Rice varieties having different genetic attributes', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'International Rice Research Institute, a part of the Consultative Group on International Agricultural Research, is based in which country?', null, 'IRRI, a CGIAR centre, has its headquarters at Los Banos in the Philippines.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Agriculture", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Bhutan', false, 1), ('B', 'United States of America', false, 2), ('C', 'Brazil', false, 3), ('D', 'The Philippines', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Maize is:', null, 'Maize fixes CO2 first into a four-carbon acid (C4 pathway with Kranz anatomy); rice and wheat are C3 plants. There are no ''C1'' or ''C2'' plants.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Agriculture", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'C4 Plant', true, 1), ('B', 'C2 Plant', false, 2), ('C', 'C3 Plant', false, 3), ('D', 'C1 Plant', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Turcicum Leaf Blight (TLB) is one of the important diseases in maize that has affected almost all maize growing Dzongkhags in the country. TLB is caused by:', null, 'Turcicum (northern corn) leaf blight is caused by Exserohilum turcicum (syn. Helminthosporium turcicum); Cercospora zeae-maydis causes grey leaf spot, Tilletia wheat bunt and Venturia apple scab.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Agriculture", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Exserohilum turcicum syn. Helminthosporium turcicum', true, 1), ('B', 'Venturia inaequalis', false, 2), ('C', 'Tilletia caries or T. foetida', false, 3), ('D', 'Cercospora zeae-maydis', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'More than 11% of the maize crop is lost to wild animals each year. Which among the wild animals listed is the most important pest?', null, 'Wild pigs (wild boar) are the most damaging crop raiders of maize in Bhutan, digging and trampling the crop from sowing to harvest.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Agriculture", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Blue Sheep', false, 1), ('B', 'Wild boar/Pigs', true, 2), ('C', 'Deer', false, 3), ('D', 'Takin', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'One of the current researches in maize focuses to genetically ameliorate the poor nutritional value, especially to enhance the content of essential amino acids. Such maize is known as:', null, 'Quality Protein Maize (QPM), based on the opaque-2 gene, has about twice the lysine and tryptophan of normal maize.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Agriculture", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Hybrid Maize', false, 1), ('B', 'Processed Maize', false, 2), ('C', 'Quality Protein Maize', true, 3), ('D', 'Quality maize product (s)', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In Bhutan cereal crops are generally classified as major and minor depending on area under cultivation and its level of contribution towards country''s food security basket. Which are minor cereal crops?', null, 'In Bhutan rice and maize are the major cereals; wheat, barley, buckwheat and millets are the minor cereals.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Agriculture", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Rice and millet', false, 1), ('B', 'Wheat and millet', true, 2), ('C', 'Maize and wheat', false, 3), ('D', 'Rice and maize', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Bulk density is an indicator of:', null, 'Bulk density (dry soil mass per unit volume) rises when soil is compacted, so it is used as an indicator of compaction.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Agriculture", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Percentage of stone contents in the soil', false, 1), ('B', 'Solar radiation', false, 2), ('C', 'High soil organism presence', false, 3), ('D', 'Soil Compaction', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Ministry of Agriculture and Forest is also referred to as RNR Sector. RNR stands for', null, 'RNR stands for Renewable Natural Resources - agriculture, livestock and forestry.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Agriculture", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'None of the above', false, 1), ('B', 'Renewable Natural Resources', true, 2), ('C', 'Reuse N Recycle', false, 3), ('D', 'Re-useable Natural Resources', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'One of the initiatives of the Ministry of Agriculture and Forest in the 10th FYP is the implementation of OGTP activities. OGTP stands for:', null, 'OGTP = One Gewog Three Products: each gewog promotes three products in which it has a comparative advantage.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Agriculture", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'One Geog Three Products', true, 1), ('B', 'One Geog Ten Products', false, 2), ('C', 'One Geog Twenty Products', false, 3), ('D', 'One Geog Two Products', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Regression analysis allows us to understand the relationship between a dependent variable and one or more independent variables. Understanding of such relationship can allow us to:', null, 'Once the relationship is estimated, the regression equation can be used to predict and forecast the dependent variable.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Agriculture", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Predict and forecast', true, 1), ('B', 'Check the level of data accuracy', false, 2), ('C', 'Check the normal distribution of the data', false, 3), ('D', 'None of the above', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'According to the Land Cover Mapping Project 2010, what percentage of land in the country is under cultivated agriculture area?', null, 'The Land Cover Mapping Project 2010 found 2.93% of Bhutan''s area under cultivated agriculture (kamzhing, chhuzhing and orchards).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Agriculture", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1%', false, 1), ('B', '20%', false, 2), ('C', '10%', false, 3), ('D', '2.93%', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Agriculture system that relies on ecological processes, biodiversity and cycles adapted to local conditions, rather than the use of inputs with adverse effects is called:', null, 'This is the definition of organic agriculture (IFOAM): it relies on ecological processes, biodiversity and local cycles instead of harmful inputs.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Agriculture", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Extensive agriculture', false, 1), ('B', 'Organic agriculture', true, 2), ('C', 'Modern agriculture', false, 3), ('D', 'Intensive agriculture', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'What are the advantages of growing vegetables on raised beds?', 'Growing vegetables on raised beds (beds lifted 15-30 cm above the paths) has these advantages:
1. Better drainage: excess water runs off into the paths, so roots are not waterlogged and get enough air - important in the monsoon.
2. The soil warms up and dries out earlier in spring, so sowing can start earlier.
3. The bed is never walked on, so the soil stays loose and deep and roots grow well.
4. Compost and manure are concentrated in the growing area, raising fertility and saving inputs.
5. Weeding, watering, mulching and harvesting are easier, and plants can be spaced closely, giving more yield per unit area.
6. Fewer soil-borne diseases such as root and collar rots, and the paths/ furrows can carry irrigation water and reduce erosion.', null, '[{"point": "Any five, 1 each: good drainage - no waterlogging, roots get air; soil warms up faster in spring - earlier planting; loose, deep, uncompacted soil because people do not walk on the bed - better root growth; easier to add compost and improve fertility in the bed; easier weeding, watering and harvesting; closer, intensive spacing gives more yield per area; less soil erosion and better water management on slopes/ furrows act as channels; fewer soil-borne diseases (e.g. root rots)", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Agriculture", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'agriculture'), null)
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
  values ('ME', 'short_answer', 'Answer the following on seed treatment.

a) Define seed treatment. (2 marks)', 'a) Seed treatment is the application of a chemical (fungicide or insecticide), a biological agent (such as Trichoderma or Rhizobium) or a physical treatment (hot water, sun drying) to seeds before sowing, to kill or protect against seed- and soil-borne pathogens and insects and to improve germination and early growth.', null, '[{"point": "Applying chemical (fungicide/ insecticide), biological (e.g. Trichoderma, Rhizobium) or physical (hot water, solar) agents to seeds before sowing to protect them from seed- and soil-borne pests and diseases and/ or to improve germination", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Agriculture", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-agri2011-s2', 1, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'S2a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S2a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on seed treatment.

b) Mention at least two benefits of treated seeds. (3 marks)', 'b) Benefits of treated seed: (1) it controls seed-borne and soil-borne diseases such as smuts, bunts and damping-off; (2) it protects seeds and young seedlings from soil insects and storage pests; (3) germination and emergence are better and more uniform, giving a healthy, even crop stand with less seed; (4) inoculation of legume seed with Rhizobium improves nodulation and nitrogen fixation. It is a cheap insurance because a small amount of product on the seed replaces later field sprays.', null, '[{"point": "Any two or three (3 marks for clear benefits): controls seed-borne and soil-borne diseases (e.g. smuts, damping off); protects seeds and seedlings from soil insects and storage pests; better and uniform germination and emergence, healthy stand; less seed needed; Rhizobium inoculation improves nodulation and nitrogen fixation; cheap insurance - small amount of chemical compared with spraying the field", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Agriculture", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-agri2011-s2', 2, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'S2b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S2b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Soil erosion is one example of land degradation that affects Bhutan.

a) What is land degradation? (1 mark)', 'a) Land degradation is the decline in the quality and productive capacity of land - its soil, water and vegetation - caused by natural processes or human activities, for example soil erosion, loss of nutrients and organic matter, compaction, landslides and deforestation.', null, '[{"point": "A decline in the productive capacity and quality of land (soil, water, vegetation) caused by natural processes or human activities - e.g. erosion, nutrient loss, compaction, landslides, deforestation", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Agriculture", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-agri2011-s3', 1, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'S3a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S3a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Soil erosion is one example of land degradation that affects Bhutan.

b) List two different ways in which soil erosion can be checked or contained. (2 marks)', 'b) Ways to check soil erosion: (1) terracing and contour bunds, which break the slope so water cannot gather speed; (2) contour hedgerows of fodder trees and grasses (sloping agricultural land technology), cover crops and mulching, which keep the soil covered. (Agroforestry, tree planting, grass strips and check dams are also accepted.)', null, '[{"point": "Any two, 1 each: terracing/ bench terraces; contour farming/ contour bunds and hedgerows (SALT); cover crops and mulching; agroforestry and tree planting/ afforestation; grass strips and check dams on gullies; avoiding over-grazing and shifting cultivation", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Agriculture", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-agri2011-s3', 2, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'S3b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S3b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Soil erosion is one example of land degradation that affects Bhutan.

c) Explain the additional benefits of these measures. (2 marks)', 'c) Additional benefits: the measures hold water so more rain soaks in, keeping soil moist and fertile and raising yields; hedgerows give fodder, fuelwood and green manure; and they protect springs, roads and rivers from landslides and siltation while storing carbon.', null, '[{"point": "Any two, 1 each: conserve soil moisture and improve infiltration; maintain/ increase soil fertility and organic matter, better yields; hedgerows give fodder, fuelwood and green manure; protect water sources and reduce landslides and siltation downstream; carbon storage and biodiversity", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Agriculture", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-agri2011-s3', 3, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'S3c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S3c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S3c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The figure below represents elastic demand, where P represents Price and Q represents Quantity.

a) Explain, using the figure, what elastic demand is. (3 marks)', 'a) Price elasticity of demand measures how much the quantity demanded responds to a change in price. Demand is elastic when the percentage change in quantity demanded is larger than the percentage change in price (elasticity greater than 1). In the figure the demand curve is fairly flat: a small fall in price from P1 to P2 leads to a large increase in the quantity bought, from Q1 to Q2. So total revenue (price x quantity) rises when the price falls and falls when the price rises.', null, '[{"point": "Elastic demand: the percentage change in quantity demanded is greater than the percentage change in price (price elasticity > 1 in absolute value); in the figure a small fall in price from P1 to P2 causes a large rise in quantity from Q1 to Q2 (flat demand curve); total revenue rises when price falls", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Agriculture", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-agri2011-s4', 1, null, null, (select id from public.specialisations where code = 'agriculture'), '/papers/me/tech3-agriculture-2011-elastic-demand.png')
  returning id
)
insert into me_q select 'S4a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S4a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S4a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The figure below represents elastic demand, where P represents Price and Q represents Quantity.

b) Give one example of an agricultural product with elastic demand and justify your choice of example. (2 marks)', 'b) Example: apples (or any one fruit, mushrooms or cut flowers). Justification: consumers can easily switch to other fruits such as oranges or bananas, and fruit is less essential than staples like rice, so when the price of apples rises buyers buy much less, and when it falls they buy much more. (Staples such as rice or salt have inelastic demand.)', null, '[{"point": "A suitable example (e.g. a particular fruit such as apples or mandarins, mushrooms, cut flowers, organic/ specialty products, meat) with justification: many close substitutes, a non-essential or luxury item, or a large share of the budget, so buyers respond strongly to price", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Agriculture", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-agri2011-s4', 2, null, null, (select id from public.specialisations where code = 'agriculture'), '/papers/me/tech3-agriculture-2011-elastic-demand.png')
  returning id
)
insert into me_q select 'S4b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S4b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S4b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
One of the current concerns globally, regionally and nationally is Climate Change. While it is hotly debated among scientists and academia alike, it is generally accepted that over the years our climate has changed greatly. Some argue that it will negatively affect agriculture and hence food security will be a concern. There are also expert groups who think it is good for agriculture.

1. What is climate change? (5 marks)', 'Climate change is a long-term change, over decades or longer, in the average state and variability of the climate - temperature, rainfall, seasons, winds and extreme events - of a region or of the whole earth. Today it refers mainly to the warming caused by human activities: burning fossil fuels and clearing forests release carbon dioxide, and livestock, flooded paddy and fertilisers release methane and nitrous oxide. These greenhouse gases trap more heat in the atmosphere (the enhanced greenhouse effect), so average temperatures rise (global warming) and rainfall patterns and extremes change. Natural factors such as solar and volcanic activity also play a smaller part. The IPCC assesses the science and the UNFCCC and Paris Agreement guide the global response.', null, '[{"point": "Definition: a long-term (decades or longer) change in the average and variability of climate - temperature, rainfall, winds, extremes - of a place or the earth", "marks": 2}, {"point": "Causes: mainly human emissions of greenhouse gases (CO2 from fossil fuels, deforestation; CH4 from livestock and paddy; N2O from fertilisers) enhancing the greenhouse effect - global warming; natural factors also; link to UNFCCC/ IPCC", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan climate evidence is given in general terms (glacier retreat, GLOFs such as Lugge Tsho 1994, erratic monsoon, warmer winters, crops and pests moving to higher altitudes): an agriculture officer should check it. Either view (mainly a threat, or some opportunities) earns marks if well argued."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Agriculture", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-agri2011-case1', 1, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
One of the current concerns globally, regionally and nationally is Climate Change. While it is hotly debated among scientists and academia alike, it is generally accepted that over the years our climate has changed greatly. Some argue that it will negatively affect agriculture and hence food security will be a concern. There are also expert groups who think it is good for agriculture.

2. What are the physical evidences or events in Bhutan that support that the climate has changed? (15 marks)', 'Evidence in Bhutan:
1. Glaciers and glacial lakes: Bhutan''s glaciers are retreating and thinning, and glacial lakes in Lunana and other northern areas are growing. The 1994 Lugge Tsho glacial lake outburst flood killed people and damaged Punakha, and lakes such as Thorthormi needed artificial lowering to reduce GLOF risk. Snow cover on the mountains is less than before.
2. Temperature: people and weather records report warmer winters and hotter summers; rice and other warm crops are now grown at higher altitudes than before.
3. Rainfall: the monsoon has become erratic - late onset, long dry spells and then very heavy rain - causing droughts, flash floods and landslides; Cyclone Aila (2009) brought floods and damage across the country.
4. Water: many springs and streams that feed drinking water and irrigation are drying up.
5. Extreme events: more frequent windstorms and hailstorms that flatten crops, and more forest fires in dry winters.
6. Living things: pests and diseases, and mosquitoes, are found at higher altitudes; flowering and fruiting times of plants are changing and the tree line is shifting upwards.', null, '[{"point": "Cryosphere: retreat and thinning of glaciers, growth of glacial lakes, GLOF events (e.g. Lugge Tsho 1994) and GLOF risk; less snow cover", "marks": 5}, {"point": "Weather: rising temperatures and warmer winters; erratic, delayed or intense monsoon; drought and dry spells; flash floods, landslides, windstorms and hailstorms (e.g. Cyclone Aila 2009)", "marks": 5}, {"point": "Biological/ agricultural signs: drying springs and streams; crops (e.g. rice, chilli, mosquitoes) and pests/ diseases appearing at higher altitudes; changes in flowering/ fruiting time; forest fires; shifts of tree line and species", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan climate evidence is given in general terms (glacier retreat, GLOFs such as Lugge Tsho 1994, erratic monsoon, warmer winters, crops and pests moving to higher altitudes): an agriculture officer should check it. Either view (mainly a threat, or some opportunities) earns marks if well argued."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Agriculture", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-agri2011-case1', 2, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
One of the current concerns globally, regionally and nationally is Climate Change. While it is hotly debated among scientists and academia alike, it is generally accepted that over the years our climate has changed greatly. Some argue that it will negatively affect agriculture and hence food security will be a concern. There are also expert groups who think it is good for agriculture.

3. In your assessment, what are the opportunities for agriculture in Bhutan in the context of climate change? (15 marks)', 'Climate change also brings some opportunities for Bhutanese agriculture:
1. Higher altitudes become warmer, so the growing season becomes longer and crops such as rice, maize, chilli, vegetables and fruits can be grown higher up; double cropping may become possible in some valleys and new crops and varieties can be introduced.
2. Higher carbon dioxide can increase photosynthesis and yields of C3 crops such as rice, wheat, barley and potato where water and nutrients are not limiting.
3. Milder winters can reduce cold injury to crops and stress on livestock in the high areas.
4. International climate finance (adaptation funds, Green Climate Fund and others) supports irrigation, research, climate-resilient varieties and farmer training.
5. Bhutan can market its farming as carbon-neutral, organic and climate-smart, and promote agroforestry, diversification and off-season vegetables for Indian markets.
These gains are uncertain and uneven: they depend on water and on managing new pests.', null, '[{"point": "Warmer temperatures extend the growing season and allow crops (rice, maize, vegetables, fruits) at higher altitudes; possible double cropping; new crops and varieties", "marks": 5}, {"point": "CO2 fertilisation can raise yields of C3 crops (rice, wheat, potato) where water and nutrients allow; shorter, milder winters for livestock", "marks": 4}, {"point": "Policy and finance opportunities: climate funds and projects (adaptation, irrigation, research), climate-smart and organic agriculture, carbon-neutral branding, agroforestry, diversification and off-season vegetables for markets", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan climate evidence is given in general terms (glacier retreat, GLOFs such as Lugge Tsho 1994, erratic monsoon, warmer winters, crops and pests moving to higher altitudes): an agriculture officer should check it. Either view (mainly a threat, or some opportunities) earns marks if well argued."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Agriculture", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-agri2011-case1', 3, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
One of the current concerns globally, regionally and nationally is Climate Change. While it is hotly debated among scientists and academia alike, it is generally accepted that over the years our climate has changed greatly. Some argue that it will negatively affect agriculture and hence food security will be a concern. There are also expert groups who think it is good for agriculture.

4. What are the problems for agriculture, and hence for food security, in Bhutan in the context of climate change? (15 marks)', 'Problems:
1. Water stress: delayed or erratic monsoon rains, longer dry spells and drying springs reduce water for paddy transplanting and irrigation, while long-term glacier loss threatens dry-season river flow.
2. Disasters: flash floods, GLOFs, landslides, hailstorms and windstorms destroy standing crops, wash away terraces and irrigation channels and damage farm roads - especially serious because most farmland is on steep slopes.
3. Pests and diseases: warmer conditions let pests and diseases spread to higher altitudes and new pests appear (for example rice blast outbreaks, fall armyworm in maize); weeds change too.
4. Crop and livestock stress: heat and drought stress at flowering reduce yields; traditional varieties may no longer suit their zones; pastures and yak herding in the alpine areas are affected.
Food security: these problems make yields lower and less predictable, cut smallholder incomes and increase dependence on imported rice and vegetables. All four pillars are affected - availability (production), access (incomes, prices), utilisation (nutrition, safe water) and stability (shocks from disasters and import supply). Bhutan therefore needs adaptation: climate-resilient varieties, efficient irrigation and water harvesting, early warning, crop insurance and diversification.', null, '[{"point": "Water: erratic monsoon, drought and drying springs reduce irrigation for paddy and crops; less snow and glacier melt in the long term", "marks": 4}, {"point": "Extremes and disasters: floods, GLOFs, landslides, hail and windstorms destroy crops, land, irrigation channels and farm roads on steep slopes", "marks": 4}, {"point": "Pests, diseases and crop stress: new pests/ diseases at higher altitudes (e.g. blast, armyworm), heat stress, shifts in suitability of traditional crops; livestock and pasture effects", "marks": 4}, {"point": "Food security link: lower and more uncertain yields, income loss for smallholders, more dependence on imports (rice), all four pillars (availability, access, utilisation, stability) affected; need for adaptation", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan climate evidence is given in general terms (glacier retreat, GLOFs such as Lugge Tsho 1994, erratic monsoon, warmer winters, crops and pests moving to higher altitudes): an agriculture officer should check it. Either view (mainly a threat, or some opportunities) earns marks if well argued."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Agriculture", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-agri2011-case1', 4, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
Since the start of agriculture development in the early 60''s, the Ministry of Agriculture and Forest has been pursuing the policy to attain "food security" or "food self sufficiency". However, considering the present trend of population growth and the import of cereal, especially rice (which is close to 50% of internal requirement annually), it is unlikely that we will achieve our policy goals. There is also an increase of rural-urban migration, aggravating the already dwindling labour force in the villages. Further, the available land for agriculture is limited and most is located on steep slopes which are prone to landslides, erosion etc.

1. Given the above background on the agriculture situation in the country, do you think Bhutan can achieve its policy objectives of food security and food self-sufficiency in the foreseeable future? Give your position and arguments. (20 marks)', 'Position: I think Bhutan can achieve food security, but full food self-sufficiency in cereals, especially rice, is unlikely in the foreseeable future. (A different position earns full marks if well argued.)
Food security means that all people at all times have physical and economic access to enough safe and nutritious food (it can be met by both production and imports); food self-sufficiency means meeting food needs from domestic production.
Arguments why full self-sufficiency is hard:
1. Demand is growing with the population and urbanisation, while rice imports already meet about half of the internal requirement.
2. Less than 3% of the land is cultivated, much of it on steep slopes prone to landslides and erosion, and good land in valleys is being converted for towns and roads.
3. Rural-urban migration has left villages with an ageing, shrinking labour force, and much farmland lies fallow.
4. Holdings are small and scattered; wild animals destroy crops; mechanisation is difficult on slopes.
5. Climate change brings erratic rain, drought, floods and new pests.
6. Cheap imported rice from India makes local production less profitable.
Arguments for what is achievable:
1. Productivity can rise with irrigation, improved varieties, fertiliser and mechanisation (power tillers), and fallow land can be brought back.
2. Diverse altitude zones allow many crops; vegetables, potatoes, dairy and eggs can be close to self-sufficient.
3. Earnings from high-value exports (cardamom, potato, oranges, apples) and hydropower can pay for imports, which secures food access.
So the realistic goal is food security with higher self-sufficiency in key foods, not 100% self-sufficiency.', null, '[{"point": "Clear position (yes, partly - food security yes but full self-sufficiency unlikely, or no), using the difference between food security (access through production and imports) and self-sufficiency (meeting needs from domestic production)", "marks": 5}, {"point": "Arguments against/ constraints: rising population and urban demand; rice imports about half of need; under 3% of land cultivated, steep and landslide-prone; labour shortage and fallow land from rural-urban migration; small holdings; wildlife damage; climate change; cheap imports", "marks": 9}, {"point": "Arguments for/ potential: irrigation and mechanisation, improved varieties and inputs, unused/ fallow land, commercial farming and youth, diverse agro-ecological zones, high-value exports to pay for imports, policy support", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Figures (rice imports about half of need, under 3% of land cultivated) and policy names are given in general terms: an officer should check them. Either position earns full marks if well argued."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Agriculture", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-agri2011-case2', 1, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
Since the start of agriculture development in the early 60''s, the Ministry of Agriculture and Forest has been pursuing the policy to attain "food security" or "food self sufficiency". However, considering the present trend of population growth and the import of cereal, especially rice (which is close to 50% of internal requirement annually), it is unlikely that we will achieve our policy goals. There is also an increase of rural-urban migration, aggravating the already dwindling labour force in the villages. Further, the available land for agriculture is limited and most is located on steep slopes which are prone to landslides, erosion etc.

2. Suggest strategies to achieve the policy objectives. If you think the objectives cannot be achieved, give your suggestions for agriculture development in the country, with strong arguments. (30 marks)', 'Strategies (or, if self-sufficiency is not achievable, the direction agricultural development should take):
1. Raise productivity: build and renovate irrigation schemes and use efficient methods (drip, sprinkler, water harvesting); supply improved and hybrid varieties and quality seed; promote balanced use of fertilisers and organic manure and integrated pest management; introduce small machines (power tillers, transplanters, threshers) suited to terraces; repair terraces and bring fallow land back into use through land leasing.
2. Make farming attractive: support commercial and youth farming with credit, land leasing and start-up support; encourage cooperatives and group farming to share labour and machines; strengthen extension and training.
3. Protect crops: electric and chain-link fencing, guarding schemes and crop and livestock insurance against wildlife damage and disasters.
4. Markets and value chains: farm roads, collection centres, cold storage, buy-back and support prices, processing and value addition; link farmers with schools, hospitals, the armed forces and hotels, and with export markets.
5. Comparative advantage: grow what Bhutan grows best - high-value cash crops (cardamom, potato, citrus, apples, vegetables in the off-season, organic niche products) - and use the earnings to import cereals where local production is not competitive.
6. Resilience: climate-smart agriculture, research on resilient varieties, protection of prime farmland from conversion, good data and early warning, and a strategic food reserve.
7. Nutrition: diversify diets and promote local foods (maize, buckwheat, millet, vegetables, dairy) so that food security does not depend only on rice.
Argument: because land, labour and climate limit cereal production, a realistic policy aims at food and nutrition security - more self-sufficiency in vegetables, livestock products and some cereals, higher farm incomes and secure access to imports - rather than 100% self-sufficiency in rice.', null, '[{"point": "Production strategies: irrigation (new and renovated schemes, efficient irrigation), improved and hybrid varieties, quality seed, balanced fertilisers, IPM, farm mechanisation suited to slopes, land development and terrace repair, bringing fallow land back", "marks": 9}, {"point": "Farmers and labour: make farming attractive to youth (commercial farming, credit, land leasing), cooperatives and group farming, extension and training, protection from wildlife (electric/ chain-link fencing, insurance)", "marks": 7}, {"point": "Markets and value chain: farm roads, collection and storage, minimum support prices/ buy-back, processing and value addition, linking to schools, hotels and exports, focus on comparative advantage high-value crops", "marks": 7}, {"point": "Resilience and policy: climate-smart agriculture, land-use protection of prime farmland, research, data, nutrition and strategic food reserves, diversification of diet; realistic targets (food security rather than full self-sufficiency) with sound arguments", "marks": 7}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Figures (rice imports about half of need, under 3% of land cultivated) and policy names are given in general terms: an officer should check them. Either position earns full marks if well argued."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Agriculture", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-agri2011-case2', 2, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 18.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 7.5, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 4.5, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is NOT a usual benefit of mulching?', null, 'Mulch conserves moisture, smothers weeds, keeps soil temperature even and protects the surface from rain impact, which reduces crusting and compaction.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Moderating soil temperature', false, 1), ('B', 'Increasing soil compaction', true, 2), ('C', 'Suppressing weeds', false, 3), ('D', 'Conserving soil moisture', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Bhutan imports most of the rice it needs, beyond its own production, from', null, 'Almost all of Bhutan''s imported rice comes from India, its main trading partner, under the free trade arrangement.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Bangladesh', false, 1), ('B', 'Thailand', false, 2), ('C', 'China', false, 3), ('D', 'India', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which Agriculture Research and Development Centre (ARDC) of Bhutan is located in Wangdue Phodrang Dzongkhag?', null, 'ARDC Bajo is in Wangdue Phodrang; Wengkhar is in Mongar and Samtenling in Sarpang, while Yusipang (Thimphu) is a forestry research centre.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ARDC Yusipang', false, 1), ('B', 'ARDC Samtenling', false, 2), ('C', 'ARDC Wengkhar', false, 3), ('D', 'ARDC Bajo', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Under the 2022 restructuring of Bhutan''s ministries, the Ministry of Agriculture and Forests became the', null, 'In the 2022 civil service reform the MoAF became the Ministry of Agriculture and Livestock (MoAL); forestry moved to the Ministry of Energy and Natural Resources.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Ministry of Agriculture and Food Security', false, 1), ('B', 'Ministry of Energy and Agriculture', false, 2), ('C', 'Ministry of Agriculture and Livestock', true, 3), ('D', 'Ministry of Renewable Natural Resources', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In Bhutan, the national genebank that conserves seeds of traditional crop varieties is managed by the', null, 'The National Biodiversity Centre (NBC) at Serbithang runs the national genebank for crop genetic resources.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'National Biodiversity Centre', true, 1), ('B', 'National Soil Services Centre', false, 2), ('C', 'National Plant Protection Centre', false, 3), ('D', 'Agriculture Machinery Centre', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In crop protection, the abbreviation IPM stands for', null, 'Integrated Pest Management combines cultural, biological, mechanical and, only when needed, chemical methods to keep pests below economic damage levels.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'N6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Insect Population Measurement', false, 1), ('B', 'Integrated Plant Monitoring', false, 2), ('C', 'Integrated Pest Management', true, 3), ('D', 'Intensive Pesticide Management', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N6';
commit;

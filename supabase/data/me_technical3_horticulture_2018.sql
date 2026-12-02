-- ME Paper III (Technical, Horticulture): BCSE 2018, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'horticulture', 'Horticulture' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'horticulture') is null then raise exception 'unknown specialisation horticulture'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Horticulturists encourage commercial fruit growers to prune their fruit trees following the principles of either heading back or thinning-out. Which of the following is not a good reason to prune fruit trees?', null, 'Commercial fruit trees are pruned for light distribution, productivity, longevity and manageable shape - not for looks.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Horticulture", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Pruning increases the longevity of the tree.', false, 1), ('B', 'Pruning provides an aesthetic look.', true, 2), ('C', 'Pruning makes trees more manageable in shape.', false, 3), ('D', 'Pruning provides good distribution of sunshine.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '“Where we live must be clean, safe, organized and beautiful for National Integrity, National Pride and for our bright future. This too is Nation Building”. On what occasion was this statement delivered by His Majesty the King?', null, 'His Majesty spoke these words at the first Royal Bhutan Flower Exhibition (Paro, 2015).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Horticulture", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'During the 1st Royal Bhutan Flower Exhibition.', true, 1), ('B', 'During the observation of Global Earth Hour.', false, 2), ('C', 'On World Environment Day.', false, 3), ('D', 'During the 109th National Day Celebration.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Hosui and Kosui are two prominent varieties preferred by our farmers and also recommended for promotion by the Department of Agriculture, Ministry of Agriculture & Forests. The above varieties are also currently multiplied and distributed through the National Seed Centre (Paro). Which crop varieties are being described above?', null, 'Hosui and Kosui are Japanese (Asian) pear varieties.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Horticulture", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Sub-tropical Apple', false, 1), ('B', 'Peach', false, 2), ('C', 'Pear', true, 3), ('D', 'Persimmon', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is not a growth media used in biotechnology for plant multiplication?', null, 'White''s, MS and Nitsch''s are tissue-culture media; perlite is a soil-less potting substrate.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Horticulture", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Murashige and Skoog (MS) medium', false, 1), ('B', 'Nitsch’s medium', false, 2), ('C', 'White’s medium', false, 3), ('D', 'Perlite medium', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following horticultural crops does NOT match the prominent disease (pathogen) given next to it?', null, 'Elettaria cardamomum is the cardamom plant itself, not a disease.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Horticulture", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Apple: Venturia inaequalis', false, 1), ('B', 'Cardamom: Elettaria cardamomum', true, 2), ('C', 'Cabbage: Verticillium spp', false, 3), ('D', 'Potato: Alternaria solani', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Ministry of Agriculture and Forests has initiated annual festival in Ura (Bumthang) to celebrate the season of this particular horticultural crop, and also to honor this gift from nature which has not only enhanced income generation but also has improved the livelihood of the communities. What festival is being referred to?', null, 'The Matsutake Festival is held each year in Ura, Bumthang.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Horticulture", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Cordyceps Festival', false, 1), ('B', 'Wild Mushroom Festival', false, 2), ('C', 'Matsutake Festival', true, 3), ('D', 'Meconopsis Festival', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Hydroponics is an art of growing plants in water and this art is increasingly gaining importance all over the world. It is an art of growing plants…', null, 'Hydroponics grows plants without soil, but nutrients are supplied in the water.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Horticulture", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'without soil and nutrient.', false, 1), ('B', 'without soil alone.', true, 2), ('C', 'without nutrient alone.', false, 3), ('D', 'without nutrient and chemicals.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'People often talk about fruits releasing sweet smell during ripening, especially fruits like apples and bananas. This is due to the release of', null, 'Ethylene is the ripening hormone that triggers the softening and aroma of climacteric fruits such as apple and banana.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Horticulture", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Abscisic Acid', false, 1), ('B', 'Acetylene', false, 2), ('C', 'Gibberellic Acid', false, 3), ('D', 'Ethylene', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Fruits and vegetables are rich source of vitamins and the deficiency of certain vitamin causes scurvy, pain in joints, swelling of limbs, unhealthy gums, tooth decay, delay in wound healing and rheumatism. Which vitamin is described above?', null, 'Scurvy and bleeding gums are signs of vitamin C deficiency.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Horticulture", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Vitamin B', false, 1), ('B', 'Vitamin D', false, 2), ('C', 'Vitamin A', false, 3), ('D', 'Vitamin C', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'How many acres of land is equal to one hectare?', null, 'One hectare = 2.47 acres, about 2.5 acres.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Horticulture", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1.5 Acres', false, 1), ('B', '3.5 Acres', false, 2), ('C', '2.5 Acres', true, 3), ('D', '4.5 Acres', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following statements is not true?', null, 'Beri-beri is caused by vitamin B1 (thiamine) deficiency, not B2.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Horticulture", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Vitamin B2 deficiency causes Beri-beri.', true, 1), ('B', 'Phosphorus is essential for cell multiplication of bones and soft tissues.', false, 2), ('C', 'Protein deficiency causes Kwashiorkor.', false, 3), ('D', 'Deficiency of calcium causes Rickets.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Different ‘M’ series of rootstocks are popular for propagation of apples in Bhutan. M9 is considered as the most dwarfing root-stocks in apple used for high density apple cultivation. The origin of the ‘M’ Series of apple root-stock is', null, 'The Malling (M) rootstocks were developed at East Malling Research Station, Kent, England.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Horticulture", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The East Malling Research Station in Himachal Pradesh', false, 1), ('B', 'The East Malling Research Station in Japan', false, 2), ('C', 'The East Malling Research Station in England', true, 3), ('D', 'The East Malling Research Station in China', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The ____________ in seeds is the state of suspended growth of the embryo or a resting condition of the seeds.', null, 'Dormancy is the resting state of a viable seed in which the embryo does not grow.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Horticulture", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Hibernation', false, 1), ('B', 'Dormancy', true, 2), ('C', 'Aestivation', false, 3), ('D', 'Quiescence', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'There are different plant hormones which either promote or retard plant growth. Which of the following plant hormones retards growth and is often used in inducing dormancy in plants?', null, 'Abscisic acid inhibits growth and induces dormancy.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Horticulture", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Cytokinins', false, 1), ('B', 'Abscisic Acid', true, 2), ('C', 'Gibberellins', false, 3), ('D', 'Auxins', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Fruits are classified into different morphological groups. Which of the following classification is wrong?', null, 'Watermelon is a pepo; hesperidium is the citrus fruit type.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Horticulture", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Watermelon: Hesperidium', true, 1), ('B', 'Pomegranate: Balausta', false, 2), ('C', 'Apple and pear: Pome fruit', false, 3), ('D', 'Mango: Drupe fruit', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '____________ is a Japanese art form using cultivation techniques to produce small trees in containers that mimic the shape and scale of matured trees.', null, 'Bonsai is the Japanese art of growing miniature trees in containers.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Horticulture", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Miniature art', false, 1), ('B', 'Topiary art', false, 2), ('C', 'Bonsai art', true, 3), ('D', 'Dwarfing art', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Select the crop which is used for green manuring.', null, 'Dhaincha (Sesbania) is a common green-manure legume.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Horticulture", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Dhaincha (Sesbania)', true, 1), ('B', 'Sugarcane', false, 2), ('C', 'Perilla', false, 3), ('D', 'Stevia', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is a variety of potato?', null, 'Desiree is a potato variety (Dasheri - mango, Fuyu - persimmon, IR64 - rice).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Horticulture", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Dasheri', false, 1), ('B', 'IR64', false, 2), ('C', 'Fuyu', false, 3), ('D', 'Desiree', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '‘Short internodes may cause rosetting appearance in trees and the younger leaves are usually affected first, showing signs of yellowing between the veins’. Which nutrient deficiency is best described above?', null, 'Zinc deficiency gives short internodes (rosette, little leaf) and interveinal chlorosis of young leaves.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Horticulture", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Zinc', true, 1), ('B', 'Nitrogen', false, 2), ('C', 'Calcium', false, 3), ('D', 'Potassium', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which one of the following is a major disease in Horticultural crops in Bhutan causing huge economic losses to the farmers?', null, 'Huanglongbing (citrus greening) causes major losses in Bhutan''s mandarin orchards.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Horticulture", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Huanglongbing (HLB)', true, 1), ('B', 'Stripe rust', false, 2), ('C', 'Loranthus', false, 3), ('D', 'Blast', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'All of the following are branches of horticulture EXCEPT:', null, 'Apiculture is bee-keeping; olericulture, pomology and floriculture are branches of horticulture.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Horticulture", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Pomology', false, 1), ('B', 'Apiculture', true, 2), ('C', 'Floriculture', false, 3), ('D', 'Olericulture', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Chlorosis is defined as', null, 'Chlorosis is the loss of normal green colour (chlorophyll) of leaves.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Horticulture", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Chronic primary pigment in leaves.', false, 1), ('B', 'Loss of normal green coloration of leaves.', true, 2), ('C', 'Loss of anthocyanin in leaves.', false, 3), ('D', 'Chronic Nitrogen in leaves.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following statement is not true?', null, 'Mango is propagated mainly by grafting (e.g. veneer, stone/epicotyl grafting), not by cuttings.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Horticulture", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Mango is propagated through cuttings', true, 1), ('B', 'Chilli is propagated through seeds', false, 2), ('C', 'Pineapple is propagated through suckers', false, 3), ('D', 'Ginger is propagated through rhizomes', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The vase life of flowers can be increased using one of the important technologies called:', null, 'Pulsing - a short treatment with sugar and germicide solution - extends the vase life of cut flowers.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Horticulture", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Freezing', false, 1), ('B', 'Salinizing', false, 2), ('C', 'Cryopreservation', false, 3), ('D', 'Pulsing', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'What is training in horticulture? Enlist different methods of training fruit trees. Explain the advantages of training fruit trees. (5 marks)', 'Training is the practice of guiding the growth of a young plant into a desired shape and form by selecting, positioning, tying, bending or removing shoots, so that it develops a strong and well-balanced framework of scaffold branches. (Pruning removes plant parts; training shapes the framework.)
Methods of training fruit trees: 1. Central leader - one main trunk with tiers of branches (tall, strong; used for high-density apple, e.g. spindle). 2. Open centre (vase) - the leader is removed and 3-4 scaffold branches form a bowl (peach, plum, mandarin). 3. Modified central leader - a compromise of the two (apple, pear). 4. Spindle/ slender spindle and tall spindle for dwarf apples. 5. Trellis or espalier, bower/ pergola (T-bar) for kiwi and grape, cordon and kniffin systems.
Advantages: a strong framework able to carry heavy crops without breaking; good sunlight and air penetration, so better fruit colour, size and quality and less disease; early and regular bearing; balanced growth and fruiting; easier spraying, pruning, thinning and harvesting; allows high-density planting and mechanisation; less damage from wind and snow.', null, '[{"point": "Definition: shaping the young plant/ framework by guiding and tying, and removing parts, to give a strong, balanced structure", "marks": 1}, {"point": "Methods: central leader, open centre (vase), modified central leader, spindle/ slender spindle, trellis/ espalier, bower/ pergola (kiwi, grape), cordon, kniffin", "marks": 2}, {"point": "Advantages: strong framework that bears crop load, good light and air penetration, early and regular bearing, better fruit quality, easier spraying/ pruning/ harvesting, high-density planting, less wind damage", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Horticulture", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'S1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'S1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Dormancy in horticultural crops can be broken through different means. Define what dormancy is and explain in brief the different methods of breaking dormancy in horticultural crops. (5 marks)', 'Dormancy is a state of suspended growth in which a living seed, bud, tuber or bulb does not germinate or sprout even when external conditions (moisture, temperature, oxygen) are favourable, because of internal causes such as a hard seed coat, an immature embryo or growth inhibitors (abscisic acid). It is broken in the following ways:
1. Scarification - breaking or softening a hard seed coat by rubbing with sandpaper, nicking, hot water or soaking in concentrated sulphuric acid (e.g. legumes, rose, beans).
2. Stratification - keeping seeds in moist sand or peat at low temperature (about 0-10 °C) for weeks (cold stratification, e.g. apple, pear, peach, walnut seeds); warm stratification for some species.
3. Soaking and leaching - soaking seeds in running water to wash out inhibitors.
4. Chemicals and growth regulators - gibberellic acid (GA3), potassium nitrate, thiourea, ethylene/ ethrel; in potato tubers GA3, thiourea or carbon disulphide/ ethylene chlorohydrin.
5. Bud dormancy of temperate fruit trees - meeting the chilling requirement; where winters are mild, hydrogen cyanamide (Dormex) or mineral oil sprays (apple, grape, kiwi), and defoliation.
6. Light/ temperature treatment - exposure to red light or alternating temperatures for light-sensitive seeds (e.g. lettuce).', null, '[{"point": "Definition: a state in which viable seeds, buds or storage organs do not grow even under favourable conditions (internal causes)", "marks": 1}, {"point": "Methods for seeds: scarification (mechanical, acid, hot water), stratification (cold moist/ warm), soaking/ leaching of inhibitors, growth regulators (GA3, KNO3, thiourea, ethylene), light", "marks": 2.5}, {"point": "Methods for buds/ tubers/ bulbs: chilling, hydrogen cyanamide (Dormex) in apple/ grape/ kiwi, GA3/ thiourea/ ethylene chlorohydrin in potato, defoliation, mineral oil", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Horticulture", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'S2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'S2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Describe the deficiency symptoms of plant nutrients, focusing on nitrogen, phosphorus, potassium and copper. (5 marks)', '1. Nitrogen (mobile): general pale green to yellow colour (chlorosis) starting on the older, lower leaves and moving upward; stunted, thin, spindly growth; small leaves; early leaf fall and premature flowering or maturity; poor yield and small fruits.
2. Phosphorus (mobile): older leaves dark green, often with purple or reddish tints (anthocyanin) especially on the underside and veins; stunted growth and poor root development; delayed flowering and maturity, poor fruit set and seed formation.
3. Potassium (mobile): yellowing then browning and scorching (necrosis) along the margins and tips of older leaves; weak stems and lodging; small, poorly coloured fruits with low sugar and poor keeping quality; plants more susceptible to disease, frost and drought.
4. Copper (immobile, so young tissue first): young leaves wilt, curl or twist, with pale or bleached tips; dieback of shoot tips and rosetting; in citrus, ''exanthema'' - gum pockets on twigs, multiple buds and fruit with brown gummy spots and splitting; in vegetables such as onion, thin pale bulb scales; poor flowering.', null, '[{"point": "Nitrogen: uniform yellowing (chlorosis) of older/ lower leaves first, stunted spindly growth, small leaves, early maturity, low yield", "marks": 1.25}, {"point": "Phosphorus: dark green or purple/ reddish leaves (older first), stunted growth, poor root development, delayed flowering and maturity", "marks": 1.25}, {"point": "Potassium: scorching/ necrosis of margins and tips of older leaves, weak stems/ lodging, poor fruit quality and size, low disease resistance", "marks": 1.25}, {"point": "Copper: young leaves wilt, twist, pale/ bleached tips, dieback of shoots, exanthema (gum pockets, multiple buds) in citrus; immobile so young tissue first", "marks": 1.25}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Horticulture", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'S3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'S3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Describe in brief at least five different types of propagation through specialised vegetative structures, with an example of each. (5 marks)', '1. Bulb - a short underground stem with fleshy scale leaves storing food; new bulbs or bulblets form from axillary buds: onion, garlic, tulip, lily.
2. Corm - a swollen, solid underground stem base covered by dry scale leaves; it produces new corms and small cormels: gladiolus, colocasia (taro), saffron.
3. Tuber - an enlarged tip of an underground stem (stolon) with ''eyes'' (buds); cut pieces with eyes are planted: potato.
4. Tuberous root - a swollen root that produces shoots: sweet potato, dahlia, cassava.
5. Rhizome - a horizontal underground stem with nodes and buds; pieces (setts) are planted: ginger, turmeric, large cardamom, canna.
6. Runner/ stolon - a slender stem growing along the ground that roots at nodes to form daughter plants: strawberry.
7. Sucker - a shoot arising from an underground bud of the stem or root: banana, pineapple, chrysanthemum, raspberry.
8. Offset - a short, thick lateral shoot from the base of the plant: date palm, pineapple slips.
9. Crown - the leafy top of the fruit or the root crown: pineapple, asparagus.
(Any five with examples.)', null, '[{"point": "Any five, 1 each, with a correct example: bulb (onion, garlic, tulip), corm (gladiolus, colocasia, saffron), tuber (potato), tuberous root (sweet potato, dahlia), rhizome (ginger, turmeric, cardamom), runner/ stolon (strawberry), sucker (pineapple, banana, chrysanthemum), offset (date palm, pineapple slips), crown (pineapple, asparagus), bulbil (garlic, yam)", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Horticulture", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'S4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'S4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I: Horticulture and climate change in Bhutan
''The Kingdom of Bhutan is nestled in the Himalayas, sharing borders with India to the south and China to the north. The country is a net carbon sink and has committed to ensuring that 60% of its total land area will remain as forest. Despite efforts to encourage sustainable economic growth at the national level, the impacts of climate change, driven partly by global greenhouse gas emissions, will continue to affect Bhutan. The agriculture sector, which employs about 69% of the total population, is the most vulnerable to climate change'' (CGIAR).

1. Write in detail the challenges faced in promoting horticulture production in the face of a changing world climate. (15 marks)', 'Climate change makes horticulture in Bhutan''s mountains harder in several ways:
1. Rising temperatures - suitable growing zones move to higher altitudes; temperate fruits such as apple may not receive enough winter chilling, giving poor and irregular flowering and fruit set; heat stress lowers fruit size, colour and quality; early bud break exposes flowers to late frost.
2. Erratic rainfall - delayed or weak monsoon and dry winters cause water shortages, since most horticulture is rain-fed and irrigation canals dry up; on the other hand intense rainfall brings floods, landslides and soil erosion on steep slopes, washing away orchards, terraces and nutrients.
3. Extreme weather - hailstorms, windstorms, untimely frost and flash floods damage crops and orchards and also roads and markets, disrupting supply chains.
4. Pests and diseases - warmer and wetter conditions favour pests and diseases and let them spread to new altitudes (citrus greening/ HLB and its psyllid, fruit flies, fall armyworm, late blight, powdery mildew); new invasive pests appear; pollinator activity changes.
5. Socio-economic and institutional challenges - most farms are small, subsistence, on steep and fragmented land; labour shortage from rural-urban migration; human-wildlife conflict; limited irrigation, protected cultivation and mechanisation; limited access to credit and crop insurance; poor access to markets and cold storage; weak weather forecasting and climate information for farmers; limited research on climate-resilient varieties; high costs of adaptation for poor farmers.', null, '[{"point": "Rising temperature: shift of suitable zones upward, inadequate chilling for apple/ temperate fruits, heat stress, poor fruit set and quality", "marks": 3}, {"point": "Erratic rainfall: drought, delayed monsoon, water shortage for irrigation in dry season; heavy rain, floods, landslides, soil erosion on steep slopes", "marks": 3}, {"point": "Extreme events: hailstorms, windstorms, frost, flash floods damaging orchards, crops and infrastructure (roads, markets)", "marks": 2}, {"point": "Pests and diseases: new and more severe outbreaks (HLB, fall armyworm, fruit fly, late blight), weeds; changes in pollinators", "marks": 3}, {"point": "Socio-economic: smallholder, subsistence farms on steep land, labour shortage/ rural-urban migration, wildlife damage, limited irrigation, technology, finance, insurance, market access, weak climate information/ research", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Horticulture", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-horti2018-case1', 1, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I: Horticulture and climate change in Bhutan
''The Kingdom of Bhutan is nestled in the Himalayas, sharing borders with India to the south and China to the north. The country is a net carbon sink and has committed to ensuring that 60% of its total land area will remain as forest. Despite efforts to encourage sustainable economic growth at the national level, the impacts of climate change, driven partly by global greenhouse gas emissions, will continue to affect Bhutan. The agriculture sector, which employs about 69% of the total population, is the most vulnerable to climate change'' (CGIAR).

2. What could be the possible climate change adaptation and mitigation measures in horticulture production? (15 marks)', 'Adaptation (living with the change):
1. Crops and varieties - climate-resilient, heat- and drought-tolerant and low-chill varieties and rootstocks; crop diversification and mixed cropping to spread risk; shifting crops to suitable altitudes (e.g. apple to higher elevations, mandarin, avocado or other subtropical crops at mid-hills); adjusting sowing and planting dates.
2. Water management - drip and sprinkler irrigation, rainwater harvesting ponds and tanks, spring-shed protection, mulching and moisture conservation.
3. Soil and land - terracing, contour hedgerows, cover crops and agroforestry to reduce erosion and landslides; adding organic matter to improve water holding.
4. Protection - polyhouses, net houses, hail nets and windbreaks; IPM, pest and disease surveillance and quarantine.
5. Support services - weather forecasts and early warning for farmers, crop insurance, credit, research on resilient technologies, training and extension.
Mitigation (reducing emissions or storing carbon):
1. Perennial fruit trees, agroforestry and orchards store carbon in biomass and soil.
2. Composting, farmyard manure, green manure and reduced use of synthetic nitrogen fertiliser (lower nitrous oxide and manufacturing emissions); organic farming.
3. No burning of crop residues; conservation tillage.
4. Energy-efficient practices - solar pumps and dryers, efficient irrigation, renewable energy for cold stores.
5. Reducing postharvest losses and food waste, and local production and marketing to cut transport emissions.', null, '[{"point": "Adaptation - crops and varieties: climate-resilient, heat/ drought tolerant, low-chill varieties, diversification, shifting crops/ altitude, changing sowing/ planting times", "marks": 4}, {"point": "Adaptation - water and soil: drip/ sprinkler, rainwater harvesting, mulching, terracing, soil conservation, agroforestry", "marks": 4}, {"point": "Adaptation - protection and support: protected cultivation (polyhouse, net house, hail nets), IPM and pest surveillance, early warning/ climate information, crop insurance, research and extension", "marks": 3}, {"point": "Mitigation: organic matter/ composting, reduced chemical fertiliser, efficient use of energy/ solar pumps, tree crops and agroforestry as carbon sinks, reduced burning, reduced postharvest losses, renewable energy, local markets", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Horticulture", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-horti2018-case1', 2, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I: Horticulture and climate change in Bhutan
''The Kingdom of Bhutan is nestled in the Himalayas, sharing borders with India to the south and China to the north. The country is a net carbon sink and has committed to ensuring that 60% of its total land area will remain as forest. Despite efforts to encourage sustainable economic growth at the national level, the impacts of climate change, driven partly by global greenhouse gas emissions, will continue to affect Bhutan. The agriculture sector, which employs about 69% of the total population, is the most vulnerable to climate change'' (CGIAR).

3. How could climate change affect food security in the country? (10 marks)', 'Climate change affects all four pillars of food security:
1. Availability - erratic rainfall, drought, heat, hail, floods and landslides reduce and destabilise yields of rice, maize, potato, vegetables and fruits; land and irrigation channels are damaged; new pest and disease outbreaks cause crop losses; the country must import more food (Bhutan already imports much of its rice and vegetables).
2. Access - crop losses reduce farm income, while food prices rise when local supply falls and imports cost more; poor, rural and subsistence households are hit hardest; landslides and floods block roads and cut supply to markets.
3. Utilisation (nutrition) - reduced production of fruits and vegetables lowers diet diversity and micronutrient intake; heat and humidity increase spoilage, mycotoxins and food safety risks; water shortages and water-borne diseases affect health and nutrient absorption.
4. Stability - more frequent extreme events make food supply unstable from year to year; dependence on imports exposes the country to price shocks and border closures (as seen during disruptions).
Together these threaten the national goal of food self-sufficiency and nutrition security.', null, '[{"point": "Availability: lower and unstable yields, crop failure, loss of land to floods/ landslides, pest outbreaks; more dependence on imports", "marks": 3}, {"point": "Access: lower farm income, higher food prices, poor households hit hardest; road blocks cut supply", "marks": 3}, {"point": "Utilisation and nutrition: less diverse diet, lower fruit and vegetable quality, food safety problems, water-borne disease", "marks": 2}, {"point": "Stability: year-to-year fluctuations, extreme events, import dependence (border closures, price shocks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Horticulture", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-horti2018-case1', 3, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I: Horticulture and climate change in Bhutan
''The Kingdom of Bhutan is nestled in the Himalayas, sharing borders with India to the south and China to the north. The country is a net carbon sink and has committed to ensuring that 60% of its total land area will remain as forest. Despite efforts to encourage sustainable economic growth at the national level, the impacts of climate change, driven partly by global greenhouse gas emissions, will continue to affect Bhutan. The agriculture sector, which employs about 69% of the total population, is the most vulnerable to climate change'' (CGIAR).

4. What could be your policy recommendations to uplift horticulture production in the face of climate change? (10 marks)', '1. Research and planting material - invest in research on climate-resilient, low-chill, heat- and drought-tolerant varieties and rootstocks; strengthen nurseries and certified, disease-free planting material; conserve local germplasm.
2. Water and infrastructure - expand irrigation (drip, sprinkler) and rainwater harvesting; subsidise polyhouses, net houses and hail nets; build farm roads, cold stores, pack houses and processing units to reduce losses.
3. Risk management - introduce crop and orchard insurance; give farmers weather forecasts and agro-advisories by SMS/ radio; strengthen pest and disease surveillance, quarantine and IPM; provide disaster relief and rehabilitation.
4. Farmers and markets - strong extension and training on climate-smart practices; support cooperatives and group farming; easy credit and inputs; farm mechanisation suited to slopes; assured markets (buy-back, contract farming, export promotion); attract youth into commercial horticulture.
5. Mainstream climate change - include horticulture adaptation in national adaptation plans and five-year plans; access climate finance (e.g. GCF, Adaptation Fund); promote organic and sustainable land management; coordinate agriculture, environment, water and disaster agencies; monitor and evaluate results.', null, '[{"point": "Research and seeds: climate-resilient varieties, quality planting material, nurseries, germplasm conservation", "marks": 2}, {"point": "Irrigation and infrastructure: irrigation, water harvesting, protected cultivation subsidies, farm roads, cold storage, postharvest/ processing", "marks": 2}, {"point": "Risk management: crop insurance, early warning/ agro-met advisories, disaster relief, pest surveillance", "marks": 2}, {"point": "Farmers and markets: extension and training, cooperatives/ group farming, credit, mechanisation, buy-back/ market access, youth in agriculture, land use", "marks": 2}, {"point": "Mainstreaming: climate in plans (NAP/ NDC), climate finance, organic/ sustainable practices, coordination among agencies", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Horticulture", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-horti2018-case1', 4, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II: Organic agriculture in Bhutan
''The Government of Bhutan, a poor rugged mountainous kingdom in the Himalayas, aims to convert the whole agricultural area to Organic Agriculture (OA) by 2020 in an effort to provoke a substantial increase of productivity and farmers'' income while preserving the environment. Currently less than 10% of the agricultural area of Bhutan is in OA production. According to our estimates, farmer incomes after conversion will increase only if organic crops out-yield conventional crops or if farmers can realise higher market prices. Organic yields may partly increase beyond current productivity but may not become as high as in systems using agrochemicals. Integrating more strategies of OA into Bhutanese agriculture is expected to have positive ecological effects'' (Neuhoff et al.).

1. Write in detail the differences between organic agriculture and conventional agriculture systems. (10 marks)', '1. Inputs - organic agriculture prohibits synthetic fertilisers, synthetic pesticides, herbicides, growth regulators and genetically modified organisms; conventional agriculture relies on these agrochemicals and allows GMOs.
2. Soil fertility - organic farming feeds the soil through compost, farmyard manure, green manures, crop residues, legumes and crop rotation; conventional farming feeds the crop mainly with soluble chemical fertilisers.
3. Pest, disease and weed control - organic uses prevention: crop rotation, resistant varieties, biological control, botanical pesticides, traps, mechanical weeding and mulching; conventional uses synthetic pesticides and herbicides.
4. Yield, cost and market - organic yields are often lower, especially during conversion, and more labour is needed, but produce earns premium prices and needs certification; conventional gives higher yields per area but depends on purchased inputs.
5. Environment and philosophy - organic follows the principles of health, ecology, fairness and care, aims at a closed, holistic system, high biodiversity, soil health, no residues and less pollution; conventional often uses monocultures and may cause pesticide residues, water pollution, soil degradation and biodiversity loss.
6. Livestock - organic requires organic feed, outdoor access and restricts antibiotics and hormones; conventional allows them.', null, '[{"point": "Inputs: organic - no synthetic fertilisers, pesticides, GMOs, growth hormones; conventional - uses agrochemicals and GMOs", "marks": 2}, {"point": "Soil fertility: organic - compost, FYM, green manure, crop rotation, legumes; conventional - mainly chemical fertilisers", "marks": 2}, {"point": "Pest and weed management: organic - cultural, biological, botanicals, resistant varieties; conventional - synthetic pesticides/ herbicides", "marks": 2}, {"point": "Yield, cost and price: organic - often lower yields, higher labour, premium price, certification; conventional - higher yields, external input costs", "marks": 2}, {"point": "Environment and approach: organic - holistic, biodiversity, soil health, less pollution, animal welfare; conventional - monoculture, risk of pollution, residues, soil degradation", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Horticulture", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-horti2018-case2', 1, null, null, (select id from public.specialisations where code = 'horticulture'), null)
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
  values ('ME', 'passage', 'Case II: Organic agriculture in Bhutan
''The Government of Bhutan, a poor rugged mountainous kingdom in the Himalayas, aims to convert the whole agricultural area to Organic Agriculture (OA) by 2020 in an effort to provoke a substantial increase of productivity and farmers'' income while preserving the environment. Currently less than 10% of the agricultural area of Bhutan is in OA production. According to our estimates, farmer incomes after conversion will increase only if organic crops out-yield conventional crops or if farmers can realise higher market prices. Organic yields may partly increase beyond current productivity but may not become as high as in systems using agrochemicals. Integrating more strategies of OA into Bhutanese agriculture is expected to have positive ecological effects'' (Neuhoff et al.).

2. Write down in detail the social, environmental and economic impact of organic agriculture in Bhutan. (15 marks)', 'Social impacts: safer food and better health for consumers and farmers, who are no longer exposed to pesticides; revival of traditional farming knowledge and local crop varieties; it fits the Gross National Happiness philosophy and Buddhist values of not harming life; encourages community and group work (compost making, certification groups); but may need more labour, which is scarce as young people leave farms, and lower yields can threaten household food supply.
Environmental impacts: improved soil health, organic matter and water holding; protection of biodiversity, beneficial insects and pollinators; no pesticide or fertiliser pollution of rivers and springs; lower greenhouse gas emissions from fertiliser and more carbon stored in soil; protection of the fragile mountain ecosystem and Bhutan''s image as a carbon-neutral, green country. Risks: more pressure on forests for leaf litter and manure, and pest outbreaks if control is weak.
Economic impacts: opportunity for premium prices and niche export markets (e.g. organic lemongrass oil, cardamom, ginger, mandarin, red rice) under ''Brand Bhutan''; lower spending on imported agrochemicals; links with high-value tourism (farm stays, organic produce for hotels). But yields may fall, especially during conversion, so incomes rise only if prices are higher or yields improve (as the case says); certification, inspection and labour costs are high; small, scattered farms make marketing hard; and the country''s import bill for food may rise if production drops.', null, '[{"point": "Social: health of farmers and consumers (no pesticide exposure/ residues), safe food, revival of traditional knowledge and local varieties, GNH, community cooperation, labour demand", "marks": 5}, {"point": "Environmental: soil health and organic matter, biodiversity and pollinators, clean water, less pollution, climate benefits, conservation of fragile mountain ecosystem and forests", "marks": 5}, {"point": "Economic: premium prices/ niche exports and ''Brand Bhutan'', lower input costs and less import of agrochemicals, tourism links; but lower yields during conversion, certification costs, labour, risk to income and food self-sufficiency", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Horticulture", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-horti2018-case2', 2, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II: Organic agriculture in Bhutan
''The Government of Bhutan, a poor rugged mountainous kingdom in the Himalayas, aims to convert the whole agricultural area to Organic Agriculture (OA) by 2020 in an effort to provoke a substantial increase of productivity and farmers'' income while preserving the environment. Currently less than 10% of the agricultural area of Bhutan is in OA production. According to our estimates, farmer incomes after conversion will increase only if organic crops out-yield conventional crops or if farmers can realise higher market prices. Organic yields may partly increase beyond current productivity but may not become as high as in systems using agrochemicals. Integrating more strategies of OA into Bhutanese agriculture is expected to have positive ecological effects'' (Neuhoff et al.).

3. Why do you think organic agriculture is important? (10 marks)', 'Organic agriculture is important because:
1. Health - it gives safe food free from pesticide residues and protects farmers from pesticide poisoning; organic food is valued by consumers.
2. Soil and environment - it builds soil fertility and organic matter, prevents erosion and degradation, protects biodiversity, pollinators and natural enemies, and keeps water free from chemical pollution.
3. Climate - it lowers emissions from synthetic fertilisers, stores carbon in soils, and diversified organic systems are more resilient to drought and erratic weather.
4. Economy - farmers depend less on expensive imported inputs; organic produce fetches premium prices in niche markets; it supports sustainable rural livelihoods.
5. Fit with Bhutan - it matches Gross National Happiness, the constitutional duty to conserve the environment and Buddhist values; much of Bhutan''s farming is already traditional and low-input, so conversion is easier; it strengthens ''Brand Bhutan'' for exports and tourism.
6. Long-term sustainability - it keeps land productive for future generations.', null, '[{"point": "Health: safe, residue-free, nutritious food for consumers and farmers", "marks": 2}, {"point": "Environment: soil fertility, biodiversity, clean water, climate change mitigation/ resilience", "marks": 3}, {"point": "Economy: premium markets, less dependence on costly external inputs, income, sustainable livelihoods", "marks": 3}, {"point": "Bhutan fit: GNH, constitution/ conservation, mostly traditional low-input farming already, brand value", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Horticulture", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-horti2018-case2', 3, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II: Organic agriculture in Bhutan
''The Government of Bhutan, a poor rugged mountainous kingdom in the Himalayas, aims to convert the whole agricultural area to Organic Agriculture (OA) by 2020 in an effort to provoke a substantial increase of productivity and farmers'' income while preserving the environment. Currently less than 10% of the agricultural area of Bhutan is in OA production. According to our estimates, farmer incomes after conversion will increase only if organic crops out-yield conventional crops or if farmers can realise higher market prices. Organic yields may partly increase beyond current productivity but may not become as high as in systems using agrochemicals. Integrating more strategies of OA into Bhutanese agriculture is expected to have positive ecological effects'' (Neuhoff et al.).

4. Do you think Bhutan can become 100% organic? What opportunities and challenges do you foresee? (15 marks)', 'Position: Bhutan can move a long way towards organic farming, and some crops and areas can become fully organic, but becoming 100% organic in a short time is difficult without harming yields, farm incomes and food self-sufficiency. A gradual, crop-by-crop and area-by-area approach (''organic by default'' in suitable areas) is more realistic, keeping food security first. (The 2020 target in the case was not met.)
Opportunities: 1. Much of Bhutan''s farming is already traditional and low-input, with low agrochemical use, so conversion is easier. 2. Strong policy support - GNH, the national organic programme, a constitutional commitment to the environment. 3. ''Brand Bhutan'' - a clean, green image to sell organic niche products (red rice, mandarin, cardamom, ginger, lemongrass oil, buckwheat, mushrooms) at premium prices in regional and international markets. 4. Links with high-value tourism and local institutional markets (schools, hotels). 5. Rich biodiversity and forests providing organic matter; possible donor and climate finance support; local organic standards and group certification.
Challenges: 1. Lower yields during conversion threaten food self-sufficiency in a country that already imports much of its food. 2. Serious pests and diseases (citrus HLB, potato late blight, fall armyworm, fruit flies) are hard to control without chemicals. 3. Shortage of organic inputs - manure, compost, biofertilisers and biopesticides - and limited production capacity. 4. Labour shortage due to rural-urban migration; organic farming is labour-intensive. 5. Small, scattered, steep farms; high cost of certification, testing and marketing; weak market links and price premiums not always realised. 6. Human-wildlife conflict and climate change. 7. Limited research, extension staff and farmer knowledge. 8. Imported conventional food and inputs crossing the open border make enforcement hard.
So Bhutan should pursue organic farming step by step with research, organic input production, training, certification and market development, while protecting food security.', null, '[{"point": "A reasoned position (e.g. possible gradually/ for selected crops and areas, not all at once; food security must come first)", "marks": 3}, {"point": "Opportunities: low current chemical use/ traditional farming, GNH policy and political will, Brand Bhutan and niche export markets, tourism, clean environment, local organic certification/ standards, donor support", "marks": 6}, {"point": "Challenges: lower yields and food self-sufficiency, pests and diseases (HLB, potato late blight, fall armyworm), shortage of organic inputs (manure, compost, biopesticides), labour shortage, certification and market costs, small fragmented farms, wildlife damage, lack of research/ extension, import of non-organic food", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Horticulture", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-horti2018-case2', 4, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Commercial apple varieties such as Red Delicious need pollinizer varieties in the orchard mainly because they are', null, 'Most apple varieties cannot set fruit with their own pollen, so compatible pollinizer varieties flowering at the same time are interplanted.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'cleistogamous', false, 1), ('B', 'apomictic', false, 2), ('C', 'parthenocarpic', false, 3), ('D', 'self-incompatible (self-unfruitful)', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The pungency (heat) of chilli fruits is due to', null, 'Capsaicin (a capsaicinoid) makes chilli hot; lycopene is the red pigment of tomato, allicin the flavour compound of garlic.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Anthocyanin', false, 1), ('B', 'Lycopene', false, 2), ('C', 'Capsaicin', true, 3), ('D', 'Allicin', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The main purpose of waxing fruits such as apples and citrus after harvest is to', null, 'A wax coating reduces water loss and shrivelling and gives a glossy appearance; it does not ripen, sweeten or colour the fruit.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'develop the skin colour', false, 1), ('B', 'increase sugar content', false, 2), ('C', 'hasten ripening', false, 3), ('D', 'reduce moisture loss and improve shine', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In T-budding (shield budding), the scion consists of', null, 'In budding a single bud (with a shield of bark) is inserted under the bark of the rootstock.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'a piece of root', false, 1), ('B', 'a single bud with a piece of bark', true, 2), ('C', 'a whole seedling', false, 3), ('D', 'a shoot with several buds', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'How many plants are needed for one acre (about 4,047 m²) planted in a square system at 6 m x 6 m?', null, 'Each plant occupies 6 x 6 = 36 m²; 4,047 / 36 = about 112 plants per acre.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'About 225', false, 1), ('B', 'About 160', false, 2), ('C', 'About 112', true, 3), ('D', 'About 450', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Tuber formation in potato is favoured by', null, 'Potato tuberisation is promoted by short photoperiods and cool night temperatures; long days and warm nights favour haulm growth.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'N6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'short days and cool nights', true, 1), ('B', 'continuous light', false, 2), ('C', 'long days and warm nights', false, 3), ('D', 'high night temperature', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N6';
commit;

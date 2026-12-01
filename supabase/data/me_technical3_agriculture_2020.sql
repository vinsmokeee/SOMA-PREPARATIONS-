-- ME Paper III (Technical, Agriculture): BCSE 2020, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'agriculture', 'Agriculture' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'agriculture') is null then raise exception 'unknown specialisation agriculture'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following central tendency should be used to represent the soil type of any locality?', null, 'Soil type is a categorical (nominal) variable, so the most frequent type - the mode - represents it; mean and median need numbers or order.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Agriculture", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Mode', true, 1), ('B', 'Median', false, 2), ('C', 'All of the above', false, 3), ('D', 'Mean', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Self-pollination is a form of', null, 'Self-pollination is the extreme form of inbreeding (mating of related individuals), which increases homozygosity.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Agriculture", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Random mating', false, 1), ('B', 'None of the above', false, 2), ('C', 'Outbreeding', false, 3), ('D', 'Inbreeding', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The scientific study of fungi is known as', null, 'Mycology is the study of fungi (phycology - algae; parasitology - parasites; myology - muscles).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Agriculture", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Parasitology', false, 1), ('B', 'Mycology', true, 2), ('C', 'Myology', false, 3), ('D', 'Phycology', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The alternative form of a gene is known as', null, 'Alleles are alternative forms of the same gene at the same locus.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Agriculture", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Pseudogene', false, 1), ('B', 'Alleles', true, 2), ('C', 'Transgene', false, 3), ('D', 'Mixed gene', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Whiptail in cauliflower is caused due to', null, 'Whiptail of cauliflower is caused by molybdenum deficiency, common in acid soils; boron deficiency causes browning and hollow stem.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Agriculture", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'excess of boron.', false, 1), ('B', 'excess of molybdenum.', false, 2), ('C', 'deficiency of molybdenum.', true, 3), ('D', 'deficiency of boron.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Powdery mildew disease is caused by', null, 'Powdery mildews are caused by fungi (order Erysiphales).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Agriculture", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Bacteria', false, 1), ('B', 'Fungus', true, 2), ('C', 'Virus', false, 3), ('D', 'None of the above', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is not an essential micronutrient for plant growth?', null, 'Magnesium is a secondary macronutrient; iron, zinc and manganese are micronutrients.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Agriculture", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Iron', false, 1), ('B', 'Manganese', false, 2), ('C', 'Zinc', false, 3), ('D', 'Magnesium', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'When we say maize belongs to Poaceae, we are referring to its', null, 'Poaceae (Gramineae, the grass family) is a family.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Agriculture", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Genus', false, 1), ('B', 'Sub-family', false, 2), ('C', 'Order', false, 3), ('D', 'Family', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Organic carbon is a measure of', null, 'In routine soil testing (e.g. Walkley-Black method in South Asia), organic carbon is used as an index of available nitrogen, since most soil N is in organic matter.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Agriculture", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Available N in soil', true, 1), ('B', 'Available K in soil', false, 2), ('C', 'Available Mg in soil', false, 3), ('D', 'Available P in soil', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'UG-99 is a serious disease of the', null, 'Ug99 is a virulent race of wheat stem (black) rust, Puccinia graminis f. sp. tritici, first found in Uganda in 1999.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Agriculture", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Rice', false, 1), ('B', 'Wheat', true, 2), ('C', 'Chilli', false, 3), ('D', 'Buckwheat', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the role of Rhizobium bacteria found in the nodules on the legume plants?', null, 'Rhizobium fixes atmospheric nitrogen into ammonia in the root nodules, supplying nitrogen to the legume.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Agriculture", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'They provide an available source of nitrogen to the plant.', true, 1), ('B', 'They provide resistance to plant pathogens.', false, 2), ('C', 'They assist in absorbing water and plant nutrients.', false, 3), ('D', 'They provide energy for root growth.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'When is the World Soil day celebrated?', null, 'World Soil Day is 5 December (16 October is World Food Day, 5 June World Environment Day, 17 June the day to combat desertification and drought).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Agriculture", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'December 5', true, 1), ('B', 'June 17', false, 2), ('C', 'June 5', false, 3), ('D', 'October 16', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A farmer decides to stop growing a crop A and instead use the land to grow crop B. The amount of potential profit lost by not growing crop A represent the farmer’s', null, 'Opportunity cost is the value of the best alternative given up.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Agriculture", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Marginal cost', false, 1), ('B', 'Variable costs', false, 2), ('C', 'Opportunity costs', true, 3), ('D', 'Fixed costs', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Cropping pattern is defined as', null, 'Cropping pattern is the proportion of area under various crops at a point of time; growing crops in a recurrent succession is crop rotation.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Agriculture", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'growing different crops in a recurrent succession.', false, 1), ('B', 'a method of growing different crops.', false, 2), ('C', 'the proportion of area under different crops.', false, 3), ('D', 'the proportion of area under different crops at a particular point of time.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is not an essential amino acid?', null, 'Proline is non-essential (the body makes it); histidine, leucine and methionine are essential amino acids.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Agriculture", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Leucine', false, 1), ('B', 'Proline', true, 2), ('C', 'Histidine', false, 3), ('D', 'Methionine', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Hybrid is also known as', null, 'A hybrid (F1) from two different parents is heterozygous at many loci.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Agriculture", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Heterozygous', true, 1), ('B', 'None of the above', false, 2), ('C', 'Homozygous', false, 3), ('D', 'Often homozygous', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A farmer in Punakha planted rice as first crop and after harvesting it, he introduced potato as second crop in the field. This type of cropping pattern is known as', null, 'Growing two crops one after the other in the same field in a year (after the first is harvested) is sequential cropping; relay cropping sows the second crop before the first is harvested.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Agriculture", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Differential', false, 1), ('B', 'Mix', false, 2), ('C', 'Relay', false, 3), ('D', 'Sequential', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'At low pH or acidic condition, _________ gets fixed in the soil.', null, 'In acid soils phosphorus is fixed as insoluble iron and aluminium phosphates.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Agriculture", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'nitrogen', false, 1), ('B', 'potassium', false, 2), ('C', 'phosphorus', true, 3), ('D', 'hydrogen', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Potato is propagated through', null, 'Potato is grown from seed tubers, micro-tubers (from tissue culture) and true potato seed (TPS).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Agriculture", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Tuber', false, 1), ('B', 'All of the above', true, 2), ('C', 'Micro tuber', false, 3), ('D', 'TPS (True Potato Seed)', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Foundation seed is produced from', null, 'Foundation seed is the progeny of breeder seed; certified seed is produced from foundation seed.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Agriculture", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Nucleus seeds', false, 1), ('B', 'Quality seeds', false, 2), ('C', 'Breeder seeds', true, 3), ('D', 'Certified seeds', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on composting.

a) What is composting? (2 marks)', 'a) Composting is the controlled, mainly aerobic decomposition of organic materials - crop residues, weeds, leaves, animal manure and kitchen waste - by bacteria, fungi and other organisms into a stable, dark, crumbly, humus-like product called compost. It needs the right mix of materials (C:N ratio of about 25-30:1 at the start), moisture, air (turning) and heat, which also kills many weed seeds and pathogens.', null, '[{"point": "Controlled aerobic decomposition (biological breakdown) of organic wastes - crop residues, leaves, manure, kitchen waste - by microorganisms into a stable, dark, humus-like material (compost); needs moisture, air, a suitable C:N ratio and heat", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Agriculture", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-agriculture2020-s1', 1, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'S1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on composting.

b) Briefly explain how compost improves the soil. (3 marks)', 'b) Compost improves the soil in several ways: (1) it adds organic matter and humus, which bind soil particles into stable aggregates, improving structure, aeration and drainage in clay soils and reducing crusting and erosion; (2) it increases the water-holding capacity, especially of sandy soils; (3) it supplies nitrogen, phosphorus, potassium and micronutrients that are released slowly, and raises the cation exchange capacity so nutrients are held against leaching, while buffering soil pH; (4) it feeds earthworms and beneficial microorganisms, increases biological activity and can suppress some soil-borne diseases. As a result crops grow better and less chemical fertiliser is needed.', null, '[{"point": "Any three effects explained (1 each): adds organic matter/ humus; supplies nutrients (N, P, K and micronutrients) released slowly; improves soil structure and aggregation (better aeration, drainage, less crusting/ erosion); increases water-holding capacity (sandy soils); increases CEC and buffers pH; increases beneficial soil organisms and can suppress some diseases; reduces need for chemical fertilisers", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Agriculture", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-agriculture2020-s1', 2, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'S1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on agro-forestry.

a) What do you mean by agro-forestry? (1 mark)', 'a) Agro-forestry is a land use system in which trees or shrubs are deliberately grown together with crops and/ or livestock on the same piece of land, either at the same time or in sequence, so that they interact ecologically and economically - for example fodder trees on terrace risers, fruit trees in fields, or cardamom under shade trees.', null, '[{"point": "A land use system in which trees or shrubs are deliberately grown on the same land with crops and/ or livestock, in a spatial or time arrangement, with ecological and economic interaction between them", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Agriculture", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-agriculture2020-s2', 1, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'S2a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S2a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on agro-forestry.

b) Briefly discuss its ecological and economic benefits in the Bhutanese farming system. (4 marks)', 'b) Ecological benefits: tree roots and hedgerows hold the soil and reduce erosion and landslides on Bhutan''s steep terraces; leaf litter and nitrogen-fixing trees (e.g. alder) improve soil fertility and organic matter; trees regulate water flow, protect springs and improve the microclimate (shade, windbreaks); they store carbon and help mitigate climate change; and they provide habitat for birds, pollinators and natural enemies while reducing pressure on natural forests for fodder and fuelwood.
Economic benefits: fodder trees supply green fodder for cattle in the lean winter season, supporting the integrated crop-livestock system; trees give fuelwood, poles and timber for the household; fruit and nut trees (citrus, areca nut, walnut, pear) and shade-loving cash crops such as cardamom bring cash income; and growing several products on the same land diversifies income, spreads risk from crop failure or price falls, and reduces spending on fertiliser and feed.', null, '[{"point": "Ecological (about 2): soil conservation on steep slopes (roots, hedgerows), soil fertility (leaf litter, nitrogen-fixing trees), water regulation, carbon sequestration/ climate mitigation, biodiversity and habitat, microclimate/ windbreak, reduced pressure on natural forests. Economic (about 2): fodder for livestock, fuelwood and timber, fruits/ nuts (citrus, areca, walnut), cash crops (cardamom under shade), diversified and more stable income, less risk, less spending on inputs", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Agriculture", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-agriculture2020-s2', 2, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'S2b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S2b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'S2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Briefly describe the following terms.

a) Saprophyte (1.5 marks)', 'a) A saprophyte is an organism, such as many fungi (e.g. mushrooms, moulds) and bacteria, that gets its food from dead and decaying organic matter. It secretes enzymes to digest the material outside its body and absorbs the products. Saprophytes are important decomposers that recycle nutrients in soil and compost.', null, '[{"point": "An organism (many fungi and bacteria) that obtains its food from dead and decaying organic matter, breaking it down by secreting enzymes; important decomposers that recycle nutrients", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Agriculture", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-agriculture2020-s3', 1, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'S3a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S3a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S3a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Briefly describe the following terms.

b) Carbon sink (1.5 marks)', 'b) A carbon sink is any natural or man-made reservoir that absorbs and stores more carbon (mainly carbon dioxide from the atmosphere) than it releases - for example forests, soils rich in organic matter, peatlands and oceans. Carbon sinks reduce greenhouse gas concentrations and help mitigate climate change; Bhutan''s large forest cover acts as a major carbon sink.', null, '[{"point": "A natural or artificial reservoir that absorbs and stores more carbon (CO2) from the atmosphere than it releases - e.g. forests, soils, oceans; helps reduce greenhouse gases", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Agriculture", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-agriculture2020-s3', 2, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'S3b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S3b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S3b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Briefly describe the following terms.

c) Backcross breeding (2 marks)', 'c) Backcross breeding is a plant breeding method used to transfer one or a few desirable genes (for example disease resistance) from a donor parent into an otherwise excellent, adapted variety (the recurrent parent). The F1 hybrid is crossed back repeatedly (usually 5-6 times) to the recurrent parent, and in each generation plants carrying the desired trait are selected. The result is a variety almost identical to the recurrent parent but with the added trait.', null, '[{"point": "A breeding method in which a hybrid is crossed repeatedly back to one of its parents (the recurrent parent), selecting each generation for a desired trait from the donor parent, so that one or a few genes (e.g. disease resistance) are transferred into an otherwise good variety", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Agriculture", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-agriculture2020-s3', 3, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'S3c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S3c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S3c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on organic farming.

a) What do you mean by Organic Standards in the context of organic farming? (1 mark)', 'a) Organic standards are the written rules that set out how products must be grown, processed, handled and labelled to be called organic - for example the conversion period, permitted and prohibited inputs (no synthetic fertilisers, pesticides or GMOs), soil fertility and pest management practices, animal welfare, record keeping and labelling. Examples are national organic standards, the IFOAM norms and the Codex guidelines.', null, '[{"point": "Organic standards: the documented set of rules and requirements for producing, processing, labelling and handling products as organic (allowed and prohibited inputs and practices, conversion period, record keeping) - e.g. national organic standards, IFOAM, Codex", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Agriculture", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-agriculture2020-s4', 1, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'S4a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S4a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on organic farming.

b) What do you mean by Certified Organic? (1 mark)', 'b) Certified organic means that a farm, product or operation has been inspected and verified by an authorised certification system as complying with an organic standard, and is therefore allowed to use the organic label or logo; consumers can trust the claim.', null, '[{"point": "Certified organic: a product or farm that an authorised certification system has inspected and verified as meeting the organic standard, so it may carry the organic label/ logo", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Agriculture", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-agriculture2020-s4', 2, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'S4b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S4b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on organic farming.

c) Describe briefly the LOAS and the third-party organic certification system available in Bhutan. (3 marks)', 'c) Bhutan uses two assurance routes. The Local Organic Assurance System (LOAS) is a simple, low-cost system meant for smallholder farmers and the domestic market: farmers, usually organised in groups, follow the national organic standard, keep simple records and are checked through group/ peer and official verification by the national organic programme and the agriculture authorities, after which their produce can be sold locally under a national organic label. It makes organic assurance affordable and builds trust in local markets. Third-party certification is done by an independent, accredited certification body (in Bhutan, the competent authority BAFRA) that inspects the farm or processing unit, checks records and may test samples, and certifies it against the standard; it is more rigorous and costly, and is needed for export and premium markets where buyers require internationally recognised certification.', null, '[{"point": "LOAS (Local Organic Assurance System): a low-cost, domestic assurance system for small farmers and local markets, based on the national organic standard, with group/ community participation and checking by the national organic programme/ authorities, products sold with a local organic label (about 1.5); third-party certification: inspection and certification by an independent accredited certification body (in Bhutan the competent authority, BAFRA) against the standard, needed for export and premium markets, more rigorous and costly (about 1.5)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Agriculture", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-agriculture2020-s4', 3, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'S4c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S4c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S4c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S4c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Climate change is a global concern and food and agriculture is often considered as the cause of and solution for climate change. Bhutan is not spared from its impact too. Over the years, we have observed changing patterns of climate and many extreme weather events. In this context:

1. Briefly define climate change and global warming and describe why the food and agricultural sector is considered a cause of climate change. (10 marks)', 'Climate change is a long-term change in the average pattern of weather - temperature, rainfall, wind and the frequency of extreme events - over decades or longer. The UNFCCC uses the term for change that is attributed directly or indirectly to human activity that alters the composition of the global atmosphere, in addition to natural variability.
Global warming is the long-term rise in the Earth''s average surface temperature, caused mainly by increasing concentrations of greenhouse gases (carbon dioxide, methane, nitrous oxide) that trap heat in the atmosphere. It is the main driver of current climate change.
Why the food and agriculture sector is a cause: (1) Livestock produce methane through enteric fermentation in ruminants (cattle, yak, sheep) and from manure. (2) Flooded rice fields release methane from anaerobic decomposition. (3) Nitrogen fertilisers and manure release nitrous oxide, a very powerful greenhouse gas. (4) Clearing forests and grasslands for farming and grazing releases stored carbon as CO2, and burning crop residues and shifting cultivation add more. (5) Ploughing and poor soil management oxidise soil organic matter. (6) Fossil fuels are used for machinery, irrigation pumps, fertiliser manufacture, processing, refrigeration and transport, and food waste in landfills releases methane. Together, the whole food system accounts for roughly a quarter to a third of global greenhouse gas emissions - but agriculture can also be part of the solution through carbon sequestration and lower-emission practices.', null, '[{"point": "Climate change: long-term change in the average weather (temperature, rainfall, extremes) over decades or longer, mainly due to human greenhouse gas emissions (UNFCCC: attributed directly or indirectly to human activity)", "marks": 2}, {"point": "Global warming: the long-term rise in Earth''s average surface temperature due to increasing greenhouse gases trapping heat", "marks": 2}, {"point": "Agriculture as a cause: methane from livestock enteric fermentation and manure, and from flooded rice; nitrous oxide from nitrogen fertilisers and manure; CO2 from deforestation/ land clearing for farming, burning of residues, soil organic matter loss from tillage, fossil fuels for machinery, fertiliser manufacture, transport, processing, food waste - the food system gives roughly a quarter to a third of global emissions", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Agriculture", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-agriculture2020-case1', 1, null, null, (select id from public.specialisations where code = 'agriculture'), null)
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
  values ('ME', 'passage', 'CASE I
Climate change is a global concern and food and agriculture is often considered as the cause of and solution for climate change. Bhutan is not spared from its impact too. Over the years, we have observed changing patterns of climate and many extreme weather events. In this context:

2. Discuss the effects of climate change on the four pillars of food security. (20 marks)', 'Food security rests on four pillars - availability, access, utilisation and stability - and climate change affects all of them.
(1) Availability: rising temperatures, drought, erratic and intense rainfall, floods, hailstorms and windstorms lower and destabilise crop yields; warmer conditions allow new pests and diseases to spread and multiply (e.g. fall armyworm, blast, late blight); crop zones shift upward in altitude; glacier and spring decline reduce water for irrigation; livestock suffer heat stress and fodder shortages; and floods and landslides damage fields, irrigation channels, storage and roads. Global production of staple crops may fall in many tropical regions.
(2) Access: crop and livestock losses reduce farmers'' incomes and rural jobs; lower supply raises and destabilises food prices; landslides and floods cut roads and markets so remote households cannot buy or sell food; and when major exporting countries are hit, imports become costly or restricted. Poor households and smallholders, who spend much of their income on food, are hit hardest.
(3) Utilisation: higher CO2 reduces the protein, zinc and iron content of cereals; heat and humidity increase spoilage, mycotoxins (e.g. aflatoxin) and food-borne disease; water shortages and floods harm drinking water and sanitation, increasing diarrhoea and other diseases that reduce the body''s use of nutrients; and lost crops reduce dietary diversity, worsening malnutrition.
(4) Stability: more frequent and severe extreme events make food supplies, prices and incomes fluctuate from season to season and year to year; repeated shocks wear down households'' savings, assets and coping capacity, so even food-secure people may become food insecure at times.
Therefore adaptation (climate-resilient varieties, irrigation, early warning, crop insurance, diversification, food reserves) is essential to protect all four pillars.', null, '[{"point": "Availability: lower or more variable yields from heat, drought, erratic rainfall, floods, hail; new/ more pests and diseases; shifts in crop zones; water shortages for irrigation; livestock heat stress and fodder loss; damage to stores and infrastructure", "marks": 5}, {"point": "Access: lower farm incomes and jobs, higher and more volatile food prices, damaged roads and markets cut off remote areas, import disruptions when other producers are hit; poor and smallholders most affected", "marks": 5}, {"point": "Utilisation: lower nutritional quality (e.g. less protein/ zinc/ iron under high CO2), food safety (mycotoxins, spoilage in heat/ humidity), water and sanitation problems and disease (diarrhoea, vector-borne) reducing nutrient absorption, less dietary diversity", "marks": 5}, {"point": "Stability: more frequent extreme events and shocks make supply, prices and incomes unstable over time; seasonal shortages; repeated disasters erode coping capacity", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Agriculture", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-agriculture2020-case1', 2, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Climate change is a global concern and food and agriculture is often considered as the cause of and solution for climate change. Bhutan is not spared from its impact too. Over the years, we have observed changing patterns of climate and many extreme weather events. In this context:

3. Explain how Bhutanese agriculture is vulnerable to climate change. (20 marks)', 'Bhutanese agriculture is highly vulnerable because of high exposure, high sensitivity and limited adaptive capacity.
Exposure: farming takes place across a very wide range of altitude in fragile mountain terrain, where warming is felt strongly. Most farming depends on the summer monsoon, which is becoming more erratic, with late onset, long dry spells and intense downpours. Farmers face flash floods, landslides, hailstorms and windstorms that flatten crops, and the retreat of glaciers and drying of springs threatens water for irrigation and drinking in the long term.
Sensitivity: most farms are small, fragmented, on steep slopes and largely rainfed, so yields depend directly on rainfall and temperature. Farming is still largely subsistence-oriented and relies on a few staples (rice, maize, potato) and cash crops (e.g. citrus, cardamom, areca nut), so one bad season hits food and income. Warmer temperatures are helping pests and diseases spread to new areas and altitudes (for example fall armyworm in maize, rice blast, citrus and cardamom diseases), and livestock face heat stress and fodder shortages. Heavy rain on steep land increases soil erosion and loss of fertility.
Low adaptive capacity: irrigation covers only part of the farmland and many channels are damaged by floods and landslides; there is a shortage of farm labour, with ageing farmers and youth migrating to towns, leaving land fallow; farmers have limited access to credit, crop insurance, climate-resilient varieties, mechanisation and timely weather and agro-met advice; remote villages have poor roads and market access; crop losses to wildlife add to the risk; and the country already imports much of its food, so domestic shortfalls cannot easily be absorbed.
Together these factors mean that climate change threatens yields, rural incomes and national food self-sufficiency, so adaptation through climate-smart agriculture, irrigation and water harvesting, resilient varieties, diversification, early warning and insurance is a priority.', null, '[{"point": "Exposure: mountain terrain and wide altitude range sensitive to warming; monsoon dependence and erratic rainfall, dry spells, heavy rain, floods, flash floods, landslides, hailstorms and windstorms; glacier and spring decline; recorded crop losses from such events", "marks": 6}, {"point": "Sensitivity: mostly rainfed, small, fragmented and steep farms; subsistence farming; heavy dependence on rice, maize, potato and few cash crops; new and spreading pests and diseases (e.g. fall armyworm, blast); livestock heat stress and fodder shortage; soil erosion", "marks": 7}, {"point": "Low adaptive capacity: limited irrigation and water storage, labour shortage and ageing farmers, limited access to finance, insurance, technology, climate information and extension, poor roads and markets in remote areas, wildlife damage adding to losses, heavy food import dependence", "marks": 7}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Agriculture", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-agriculture2020-case1', 3, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Despite decades of plans to promote food self-sufficiency, Bhutan still remains hugely dependent on food import to meet the demand of the population. The urgency to enhance self-sufficiency in food production is felt even greater due to events like the Covid-19 pandemic and its impact. In view of the above scenario and the country''s desire to attain food self-sufficiency, discuss the major issues leading to continued import of food, with focus on rice and vegetables.

1. Discuss the major issues leading to the continued import of rice. (25 marks)', 'Rice is the main staple, but Bhutan meets a large share of its demand through imports. The main reasons are:
(1) Limited and shrinking land: wetland suitable for paddy is small and concentrated in a few valleys; good paddy land near towns and roads is being converted to houses, roads and other uses; much farmland lies fallow; and terraces are small, fragmented and steep, which limits production.
(2) Low productivity and water: many farmers grow traditional, low-yielding varieties; irrigation is unreliable in many areas, with channels damaged by floods and landslides and many fields depending on monsoon rain; and fertiliser and improved practices are used unevenly.
(3) Labour shortage and high cost: rice is very labour-intensive (nursery, transplanting, weeding, harvesting, threshing); youth migration to towns and an ageing farm population have created a severe labour shortage; mechanisation on small terraces is limited; so the cost of producing local rice is high.
(4) Competition with imports: imported rice from India is cheap, readily available and convenient, so local rice cannot compete on price; low returns encourage farmers to shift to cash crops, off-farm work or to leave land fallow.
(5) Wildlife and climate: wild pigs, deer, monkeys and birds destroy crops and force families to guard fields at night; diseases such as blast and pests reduce yields; and erratic monsoon, drought, floods and hail add risk.
(6) Demand and market factors: a growing and urbanising population buys more rice; consumers increasingly prefer polished white rice over local red rice; local milling, storage, branding and marketing are weak; and price support or assured markets for local rice are limited.
(7) Institutional factors: limited supply of quality seed, extension and credit, and weak coordination of irrigation, land and market policies. Together these keep domestic rice production well below demand.', null, '[{"point": "Land and production issues: limited and shrinking wetland/ paddy area, conversion of paddy land to buildings and roads, fallow land, small fragmented terraces, low yields of traditional varieties, rainfed/ unreliable irrigation and damaged channels", "marks": 7}, {"point": "Labour and cost issues: rice is labour-intensive; farm labour shortage from rural-urban migration and ageing; limited mechanisation on terraces; high cost of local production compared with cheap (subsidised) imported rice; low returns make farmers shift to cash crops or leave land", "marks": 7}, {"point": "Other production constraints: wildlife damage (wild pigs, birds, deer), pests and diseases (blast), climate risks (drought, erratic monsoon, floods, hail), limited quality seed and inputs, weak extension", "marks": 5}, {"point": "Market and demand issues: growing population and urban demand, change in consumer preference to polished white rice, cheap and easily available imports through open trade with India, weak milling, storage, marketing and price support for local rice, limited value addition", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 25,
    2700, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Agriculture", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-agriculture2020-case2', 1, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 15.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 6.0, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 4.0, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Despite decades of plans to promote food self-sufficiency, Bhutan still remains hugely dependent on food import to meet the demand of the population. The urgency to enhance self-sufficiency in food production is felt even greater due to events like the Covid-19 pandemic and its impact. In view of the above scenario and the country''s desire to attain food self-sufficiency, discuss the major issues leading to continued import of food, with focus on rice and vegetables.

2. Discuss the major issues leading to the continued import of vegetables. (25 marks)', 'Vegetables are imported in large quantities, especially in winter, for these main reasons:
(1) Seasonality and climate: most vegetables are grown in the summer and monsoon; in winter, cold, frost and dry weather at mid and high altitudes sharply reduce production, so supply falls and imports fill the gap. Erratic rainfall, hailstorms and heavy monsoon rain also damage crops.
(2) Small and scattered production: most farmers grow vegetables on a small scale, mainly for home use, in scattered locations, so the marketable surplus is small and irregular. Commercial, cluster-based production is still limited.
(3) Production constraints: labour shortage from rural-urban migration; limited irrigation for dry-season growing; limited use of greenhouses, poly-tunnels and other protected cultivation for off-season production; limited availability of quality seed, seedlings and inputs; pests and diseases; and heavy crop damage by wildlife.
(4) Post-harvest and marketing problems: vegetables are perishable; poor farm roads, transport, aggregation points and cold storage cause high post-harvest losses; in the peak season local markets have a glut and low prices, while off-season they face shortages; middlemen take much of the margin; and market information and contracts with buyers (hotels, schools, institutions) are weak, so supply is inconsistent.
(5) Competition and demand: cheaper vegetables from India come in easily across the open border, are available all year and in steady volumes; demand is rising with urbanisation, tourism and changing diets (onions, tomatoes, potatoes, chillies, cauliflower and others in all seasons); and there is little processing (drying, pickling) to store produce for the lean season.
Together, seasonality, small-scale production, weak post-harvest and market systems and cheaper imports keep Bhutan dependent on vegetable imports, especially in the lean winter months.', null, '[{"point": "Seasonal and climate issues: production mainly in summer; winter cold/ frost and dry season limit supply, leading to lean-season imports; erratic rainfall, hail, heavy monsoon damage", "marks": 6}, {"point": "Production constraints: small-scale, scattered, mostly subsistence production; labour shortage; limited irrigation; limited protected cultivation (greenhouses); limited quality seed and inputs; pests and diseases; wildlife damage", "marks": 7}, {"point": "Post-harvest and market issues: perishability; poor roads, transport, aggregation and cold storage; high post-harvest losses; glut and low prices in season, shortage off-season; middlemen; weak market information; inconsistent supply to hotels/ institutions", "marks": 7}, {"point": "Competition and demand: cheaper vegetables from India with open border; rising urban and tourist demand and diverse diets (onion, tomato, chilli etc.); weak processing and value addition", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 25,
    2700, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Agriculture", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-agriculture2020-case2', 2, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 15.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 6.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 4.0, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A farm household owns 4 acres of agricultural land, of which 1.5 acres is left fallow. The share of its land left fallow is', null, '1.5 / 4 = 0.375, i.e. 37.5% of the land is fallow.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '37.5%', true, 1), ('B', '60%', false, 2), ('C', '26.7%', false, 3), ('D', '15%', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'IR64, an improved variety developed by the International Rice Research Institute (IRRI) and widely grown in Asia, is a variety of', null, 'IR64 is a high-yielding indica rice variety released by IRRI in 1985.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'potato', false, 1), ('B', 'wheat', false, 2), ('C', 'rice', true, 3), ('D', 'maize', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a labour force survey, the unemployment rate is', null, 'The labour force is the employed plus the unemployed; the unemployment rate = unemployed / labour force x 100.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'persons outside the labour force as a percentage of the population', false, 1), ('B', 'employed persons as a percentage of the labour force', false, 2), ('C', 'unemployed persons as a percentage of the labour force', true, 3), ('D', 'unemployed persons as a percentage of the total population', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
commit;

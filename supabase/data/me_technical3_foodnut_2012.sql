-- ME Paper III (Technical, Food & Nutrition): BCSE 2012, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'food-nutrition', 'Food & Nutrition' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'food-and-nutrition') is null then raise exception 'unknown specialisation food-and-nutrition'; end if; end $$;
delete from public.paper_blueprint_sections where paper_id = (select id from public.exam_papers where code = 'me-technical-3') and subject_group_id is not distinct from null and specialisation_id is not distinct from (select id from public.specialisations where code = 'food-and-nutrition');
insert into public.paper_blueprint_sections (paper_id, subject_group_id, specialisation_id, topic_slug, sort_order, title, question_type, question_count, marks_each, answer_any, source) values ((select id from public.exam_papers where code = 'me-technical-3'), null, (select id from public.specialisations where code = 'food-and-nutrition'), null, 1, 'Section A Part I: Multiple choice questions', 'mcq', 30, 1, null, 'BCSE 2012 Main Examination, Technical Paper III, Food and Nutrition');
insert into public.paper_blueprint_sections (paper_id, subject_group_id, specialisation_id, topic_slug, sort_order, title, question_type, question_count, marks_each, answer_any, source) values ((select id from public.exam_papers where code = 'me-technical-3'), null, (select id from public.specialisations where code = 'food-and-nutrition'), null, 2, 'Section A Part II: Short answer questions', 'short_answer', 4, 5, null, 'BCSE 2012 Main Examination, Technical Paper III, Food and Nutrition');
insert into public.paper_blueprint_sections (paper_id, subject_group_id, specialisation_id, topic_slug, sort_order, title, question_type, question_count, marks_each, answer_any, source) values ((select id from public.exam_papers where code = 'me-technical-3'), null, (select id from public.specialisations where code = 'food-and-nutrition'), null, 3, 'Section B: Case study (answer either Case I or Case II)', 'passage', 2, 50, 1, 'BCSE 2012 Main Examination, Technical Paper III, Food and Nutrition');
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which one of the following groups of nutrients do products in the Dairy group primarily provide?', null, 'Dairy foods mainly supply calcium, potassium and vitamin D (with protein); fibre, vitamin C and iron come from other groups.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-nutrition'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food & Nutrition): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Food and Nutrition", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-and-nutrition'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'folate, dietary fibre, vitamin C', false, 1), ('B', 'dietary fibre, vitamin A, vitamin E', false, 2), ('C', 'calcium, potassium, vitamin D', true, 3), ('D', 'protein, B vitamins, iron', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'When treating a patient who has been diagnosed with milk allergy, which one of the following should be done FIRST?', null, 'Milk allergy is an immune reaction to milk protein: remove all dairy and replace the calcium (gradual lactose trials are for lactose intolerance).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-nutrition'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food & Nutrition): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Food and Nutrition", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-and-nutrition'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Try small amounts of lactose-containing foods, and gradually increase them.', false, 1), ('B', 'Have the patient consume dairy foods separately from other foods.', false, 2), ('C', 'Prescribe only fat-free dairy products.', false, 3), ('D', 'Eliminate all dairy products from the patient''s diet, and add a calcium supplement.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A tube feeding with 1.2 kcal/cc is to run at 100 cc q hr at full strength for 12 hours. How many calories will it provide?', null, '100 ml/h x 12 h = 1200 ml; 1200 x 1.2 kcal/ml = 1440 kcal.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-nutrition'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food & Nutrition): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Food and Nutrition", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-and-nutrition'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1640', false, 1), ('B', '1800', false, 2), ('C', '1440', true, 3), ('D', '1200', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A patient with type 2 diabetes is obese and has persistent hyperglycemia. The priority for nutrition counseling should be:', null, 'For obese type 2 diabetes, modest weight loss (at least 5%) improves insulin resistance and glucose control - the counselling priority.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-nutrition'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food & Nutrition): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Food and Nutrition", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-and-nutrition'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'control of serum glucose levels', false, 1), ('B', 'consumption of a low-protein diet', false, 2), ('C', 'consumption of a low-fat diet', false, 3), ('D', 'weight loss', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is NOT a contraindication for enteral nutrition?', null, 'Poor oral intake with a working gut is an indication for enteral feeding; obstruction, intractable vomiting/ GI bleeding and total malabsorption are contraindications.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-nutrition'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food & Nutrition): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Food and Nutrition", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-and-nutrition'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Complete inability to absorb nutrients through the GI tract', false, 1), ('B', 'Inadequate oral intake', true, 2), ('C', 'Intractable vomiting or major UGI hemorrhage', false, 3), ('D', 'Complete bowel obstruction or severe bowel ileus', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Fat in the intestine triggers the release of _____, which then signals the gallbladder to send bile.', null, 'Fat and protein in the duodenum release cholecystokinin, which contracts the gallbladder to release bile.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-nutrition'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food & Nutrition): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Food and Nutrition", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-and-nutrition'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Glucagon', false, 1), ('B', 'Citric acid', false, 2), ('C', 'Glucose 6 phosphate', false, 3), ('D', 'Cholecystokinin (CCK)', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A deficiency of thiamine (vitamin B1) in the diet causes:', null, 'Thiamine deficiency causes beriberi (dry - neuropathy; wet - heart failure).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-nutrition'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food & Nutrition): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Food and Nutrition", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-and-nutrition'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Osteopenia', false, 1), ('B', 'Beri-beri', true, 2), ('C', 'Scurvy', false, 3), ('D', 'Protein malnutrition', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'All of the following statements about omega-3 fatty acids are true EXCEPT:', null, 'Omega-3 fatty acids lower triglycerides and support infant brain and eye development and eicosanoid production; they did not cause the obesity epidemic.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-nutrition'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food & Nutrition): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Food and Nutrition", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-and-nutrition'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'They help to maintain healthy triglyceride and high-density lipoprotein', false, 1), ('B', 'They have significantly contributed to the obesity epidemic', true, 2), ('C', 'They are necessary for healthy infant growth and development', false, 3), ('D', 'They play an important role in the production of hormones that govern numerous metabolic and biological processes', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Plant foods: fruits, vegetables and cereals are potent sources of:', null, 'Plant foods supply antioxidants: vitamin C, carotenoids, vitamin E, polyphenols.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-nutrition'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food & Nutrition): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Food and Nutrition", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-and-nutrition'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Antioxidants', true, 1), ('B', 'Unsaturated fat', false, 2), ('C', 'Free radicals', false, 3), ('D', 'Saturated fat', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Products that contain live microorganisms in sufficient numbers to alter intestinal microflora and promote intestinal microbial balance are known as:', null, 'Probiotics are live micro-organisms that, in adequate amounts, benefit the host''s gut flora.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-nutrition'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food & Nutrition): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Food and Nutrition", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-and-nutrition'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Digestive enzymes', false, 1), ('B', 'Fruits and vegetables', false, 2), ('C', 'Probiotics', true, 3), ('D', 'Antibiotics', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'To improve the absorption of calcium you should have all the following except:', null, 'Oxalic acid binds calcium as insoluble calcium oxalate and reduces absorption; acid, lactose and taking it with food help.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-nutrition'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food & Nutrition): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Food and Nutrition", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-and-nutrition'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'include oxalic acid', true, 1), ('B', 'take calcium supplement with a meal', false, 2), ('C', 'include lactose', false, 3), ('D', 'acid medium', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a 2000 kcal diet with an energy distribution of carbohydrate 50%, fat 30% and protein 20%, the total amount of the carbohydrate, fat and protein you will get is:', null, 'Carbohydrate 1000 kcal / 4 = 250 g; fat 600 / 9 = 66.7 g; protein 400 / 4 = 100 g.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-nutrition'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food & Nutrition): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Food and Nutrition", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-and-nutrition'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '250 g, 66.7 g, 100 g', true, 1), ('B', '130.3 g, 56.5 g, 25 g', false, 2), ('C', '200 g, 65 g, 96.8 g', false, 3), ('D', '100 g, 70 g, 20 g', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A dietary deficiency of the following factor can lead to Wernicke-Korsakoff syndrome:', null, 'Wernicke-Korsakoff syndrome is caused by thiamine deficiency (often with alcoholism).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-nutrition'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food & Nutrition): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Food and Nutrition", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-and-nutrition'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Biotin', false, 1), ('B', 'Thiamine', true, 2), ('C', 'Niacin', false, 3), ('D', 'Riboflavin', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A 5-year-old child develops gradual loss of vision over the past 2 years resulting in blindness. On physical examination there is bilateral keratomalacia and corneal scarring. This child''s blindness is most likely to have been prevented by adequate dietary intake of which of the following vitamins?', null, 'Keratomalacia and corneal scarring are late signs of vitamin A deficiency (xerophthalmia).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-nutrition'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food & Nutrition): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Food and Nutrition", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-and-nutrition'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'K', false, 1), ('B', 'B12', false, 2), ('C', 'B6', false, 3), ('D', 'A', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A food contains 5 grams of carbohydrate, 10 grams of fat and 5 grams of protein. How many Calories (kcal) does this food provide?', null, '5 x 4 + 10 x 9 + 5 x 4 = 20 + 90 + 20 = 130 kcal.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-nutrition'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food & Nutrition): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Food and Nutrition", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-and-nutrition'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '130', true, 1), ('B', '200', false, 2), ('C', '150', false, 3), ('D', '20', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Dietary fibre:', null, 'Fibre is not digested by human enzymes, comes from plants, adds bulk and speeds transit through the intestine.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-nutrition'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food & Nutrition): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Food and Nutrition", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-and-nutrition'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Is found primarily in animal products', false, 1), ('B', 'Is digested in similar fashion to that of dietary carbohydrates', false, 2), ('C', 'Enhances triglyceride formation in the liver', false, 3), ('D', 'Enhances the rate at which chyme moves through the intestine', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'All are true EXCEPT:', null, 'Saturated fat should NOT predominate - it should be under 10% of energy and replaced by unsaturated fat; a and c are true statements.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-nutrition'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food & Nutrition): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Food and Nutrition", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-and-nutrition'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'All of the above', false, 1), ('B', 'Saturated fat should predominate over unsaturated fat in diet', true, 2), ('C', 'Arachidonic acid can be synthesized from linoleic acid', false, 3), ('D', 'Dietary cholesterol intake should be less than 300 mg/day', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which one of the following fatty acids is considered essential from a nutritional point of view?', null, 'Linoleic acid (omega-6, 18:2) cannot be made by humans and is essential (with alpha-linolenic acid).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-nutrition'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food & Nutrition): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Food and Nutrition", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-and-nutrition'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'docosahexaenoic acid (22:6)', false, 1), ('B', 'palmitoleic acid (16:1)', false, 2), ('C', 'linoleic acid (18:2)', true, 3), ('D', 'palmitic acid (16:0)', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Morbidly obese people are characterized by:', null, 'Morbid (class III) obesity is a BMI of 40 or more (the printed range 40-49.9; 50+ is ''super obesity'').', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-nutrition'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food & Nutrition): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Food and Nutrition", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-and-nutrition'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'a body mass index of 40-49.9', true, 1), ('B', 'less lean body mass and more fat mass than people at ideal body weight', false, 2), ('C', 'a body weight which is less than 120% of the ideal body weight', false, 3), ('D', 'a thyroid disorder', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'An essential amino acid:', null, 'Essential amino acids cannot be made by the body in sufficient amounts and must come from food.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-nutrition'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food & Nutrition): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Food and Nutrition", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-and-nutrition'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Is needed only by growing infants and children.', false, 1), ('B', 'May prevent dermatitis.', false, 2), ('C', 'Cannot be synthesized by the body in sufficient amounts to meet the body''s needs.', true, 3), ('D', 'Forms a complete protein.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is common in the management of patients with cardiac, renal & hepatic failure?', null, 'Heart, kidney and liver failure all cause fluid retention, so sodium and fluid are restricted in all three.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-nutrition'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food & Nutrition): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Food and Nutrition", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-and-nutrition'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Protein and fluid restriction', false, 1), ('B', 'Na and fluid restriction', true, 2), ('C', 'Na and K restriction', false, 3), ('D', 'K and fluid restriction', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'BMR is elevated in which of the following conditions?', null, 'Excess thyroid hormone raises BMR; hypothyroidism and starvation lower it.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-nutrition'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food & Nutrition): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Food and Nutrition", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-and-nutrition'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Hyperthyroidism', true, 1), ('B', 'Starvation', false, 2), ('C', 'Hypothyroidism', false, 3), ('D', 'ESRD', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Aspartame is NOT SAFE for:', null, 'Aspartame releases phenylalanine, which people with phenylketonuria cannot metabolise.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-nutrition'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food & Nutrition): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Food and Nutrition", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-and-nutrition'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'T2DM', false, 1), ('B', 'Phenylketonurics', true, 2), ('C', 'Bulimics', false, 3), ('D', 'T1DM', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Explain the following diets.

a) Fad diet (1 mark)', 'a) A fad diet is a popular diet that promises rapid weight loss or health benefits with little scientific evidence, often by cutting out whole food groups or using one ''magic'' food (cabbage soup, grapefruit, detox diets); it is nutritionally unbalanced, hard to follow and the weight is usually regained.', null, '[{"point": "Fad diet: popular, short-lived diet promising quick weight loss, often cutting out food groups; little scientific support, unbalanced, weight regained", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-nutrition'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food & Nutrition): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Food and Nutrition", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-foodnut2012-s1', 1, null, null, (select id from public.specialisations where code = 'food-and-nutrition'), null)
  returning id
)
insert into me_q select 'S1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'S1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Explain the following diets.

b) DASH diet (1 mark)', 'b) The DASH diet (Dietary Approaches to Stop Hypertension) is rich in fruits, vegetables, whole grains, low-fat dairy, fish, poultry, nuts and pulses, and low in sodium (1500-2300 mg/day), saturated fat, red meat and sugar; it is high in potassium, calcium, magnesium and fibre and lowers blood pressure.', null, '[{"point": "DASH (Dietary Approaches to Stop Hypertension): rich in fruits, vegetables, low-fat dairy, whole grains, nuts; low in sodium, saturated fat and sugar; lowers blood pressure", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-nutrition'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food & Nutrition): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Food and Nutrition", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-foodnut2012-s1', 2, null, null, (select id from public.specialisations where code = 'food-and-nutrition'), null)
  returning id
)
insert into me_q select 'S1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'S1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Explain the following diets.

c) Atkins diet (1 mark)', 'c) The Atkins diet is a very low-carbohydrate, high-protein and high-fat diet (about 20 g carbohydrate a day in the induction phase, slowly increased) that causes ketosis and weight loss.', null, '[{"point": "Atkins: very low-carbohydrate, high-protein, high-fat diet (induction ~20 g carbohydrate/day) causing ketosis and weight loss", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-nutrition'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food & Nutrition): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Food and Nutrition", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-foodnut2012-s1', 3, null, null, (select id from public.specialisations where code = 'food-and-nutrition'), null)
  returning id
)
insert into me_q select 'S1c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'S1c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Explain the following diets.

d) Renal diet (1 mark)', 'd) A renal diet is used in kidney disease: adequate energy with controlled protein (low before dialysis, higher on dialysis) and restricted sodium, potassium, phosphorus and fluid, according to blood results and urine output.', null, '[{"point": "Renal diet: diet for kidney disease - controlled protein, restricted sodium, potassium, phosphorus and fluid, adequate energy", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-nutrition'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food & Nutrition): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Food and Nutrition", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-foodnut2012-s1', 4, null, null, (select id from public.specialisations where code = 'food-and-nutrition'), null)
  returning id
)
insert into me_q select 'S1d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'S1d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Explain the following diets.

e) Carbohydrate restricted diet (1 mark)', 'e) A carbohydrate-restricted diet limits the amount of carbohydrate (counted by grams or exchanges, e.g. under about 130 g a day) and favours complex, high-fibre, low-glycaemic-index carbohydrates; it is used in diabetes, weight reduction and dumping syndrome.', null, '[{"point": "Carbohydrate restricted diet: limits total carbohydrate (e.g. < 130 g/day, or counted/ exchanged) - for diabetes, weight loss, dumping syndrome; emphasises low-GI, complex carbohydrates", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-nutrition'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food & Nutrition): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Food and Nutrition", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-foodnut2012-s1', 5, null, null, (select id from public.specialisations where code = 'food-and-nutrition'), null)
  returning id
)
insert into me_q select 'S1e', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'S1e' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following.

a) Give two benefits of consuming omega-3 fatty acids in the diet. (2 marks)', 'a) Benefits of omega-3 fatty acids (EPA, DHA, alpha-linolenic acid): (1) they lower blood triglycerides and reduce the risk of heart disease and sudden cardiac death (anti-arrhythmic, less clotting, slight fall in blood pressure); (2) DHA is needed for the development of the brain and retina in the fetus and infant; they also have anti-inflammatory effects (helpful in arthritis).', null, '[{"point": "Any two: lower triglycerides/ heart disease risk, anti-inflammatory, brain and retina development (DHA) in infants, lower blood pressure, reduce clotting/ arrhythmias", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-nutrition'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food & Nutrition): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Food and Nutrition", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-foodnut2012-s2', 1, null, null, (select id from public.specialisations where code = 'food-and-nutrition'), null)
  returning id
)
insert into me_q select 'S2a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'S2a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following.

b) Differentiate between a regular and a soft diet. Give examples. (3 marks)', 'b) A regular (normal/ general) diet is a balanced diet with no restriction of type of food, texture or seasoning, given to patients who need no therapeutic change - e.g. rice, dal, meat or fish curry, vegetables, salad, fruit. A soft diet is a modification of texture: foods that are soft, easy to chew and digest, low in fibre and mildly seasoned, without fried, raw, tough or highly spiced foods; it is used after surgery or acute illness, for weak, elderly or patients with chewing or swallowing problems, as a step between liquid and regular diet - e.g. porridge, khichdi, soft rice with dal, mashed potato, boiled or scrambled eggs, steamed fish, custard, stewed fruit, bread with milk.', null, '[{"point": "Regular: normal balanced diet with no restriction of foods or texture (rice, curries, meat, salads) for patients without special needs; soft: soft-textured, low-fibre, easily chewed and digested, mildly spiced, no fried/ raw/ hard foods (porridge, khichdi, mashed potato, soft eggs, custard) - used after surgery, illness, chewing problems", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-nutrition'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food & Nutrition): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Food and Nutrition", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-foodnut2012-s2', 2, null, null, (select id from public.specialisations where code = 'food-and-nutrition'), null)
  returning id
)
insert into me_q select 'S2b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'S2b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on COPD.

a) Explain COPD. (2 marks)', 'a) Chronic obstructive pulmonary disease (COPD) is a chronic, progressive lung disease with airflow limitation that is not fully reversible, including chronic bronchitis and emphysema. It is caused mainly by tobacco smoke and indoor smoke from cooking fires and dust. Patients have breathlessness, cough and sputum; the work of breathing raises energy needs, while breathlessness and fatigue reduce intake, so many lose weight and muscle (pulmonary cachexia), which worsens outcomes.', null, '[{"point": "COPD: chronic, progressive, not fully reversible airflow limitation (chronic bronchitis, emphysema), mainly from smoking/ indoor smoke; breathlessness, cough, high energy cost of breathing, weight loss/ muscle wasting", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-nutrition'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food & Nutrition): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Food and Nutrition", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-foodnut2012-s3', 1, null, null, (select id from public.specialisations where code = 'food-and-nutrition'), null)
  returning id
)
insert into me_q select 'S3a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'S3a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on COPD.

b) Give the nutrition care guidelines for a patient with COPD. (3 marks)', 'b) Nutrition care: assess weight, BMI and muscle mass regularly; provide enough energy to reach and keep a healthy weight (often 1.2-1.4 x REE; avoid overfeeding, which raises CO2 production) and high protein (about 1.2-1.5 g/kg) to preserve respiratory and skeletal muscle; give small, frequent, energy-dense meals and oral supplements, rest before meals and use oxygen during meals; moderate carbohydrate and relatively more fat if CO2 retention is a problem; adequate fluid to thin secretions (unless restricted), enough calcium and vitamin D (steroid use, osteoporosis), and fruits and vegetables for antioxidants; avoid gas-forming foods and large meals that press on the diaphragm; stop smoking.', null, '[{"point": "Guidelines: adequate energy (avoid both under- and overweight) and high protein (1.2-1.5 g/kg) to keep muscle; small frequent energy-dense meals, rest before meals, use oxygen while eating; moderate carbohydrate/ higher fat if CO2 retention; calcium, vitamin D, antioxidants; adequate fluids; avoid gas-forming foods; oral supplements", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-nutrition'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food & Nutrition): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Food and Nutrition", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-foodnut2012-s3', 2, null, null, (select id from public.specialisations where code = 'food-and-nutrition'), null)
  returning id
)
insert into me_q select 'S3b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'S3b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following.

a) What is metabolic syndrome? (3 marks)', 'a) Metabolic syndrome is a cluster of related metabolic risk factors, linked to insulin resistance and abdominal (central) obesity, that greatly raises the risk of cardiovascular disease and type 2 diabetes. By the harmonised (IDF/AHA) criteria it is present when any three of these five occur: raised waist circumference (population-specific, e.g. 90 cm or more in Asian men, 80 cm or more in Asian women); triglycerides 150 mg/dl or more; low HDL cholesterol (under 40 mg/dl in men, under 50 mg/dl in women); blood pressure 130/85 mmHg or more; fasting blood glucose 100 mg/dl or more (or treatment for any of these).', null, '[{"point": "A cluster of risk factors for heart disease and type 2 diabetes, with insulin resistance and central obesity; diagnosed when 3 of 5 are present: raised waist circumference, triglycerides >= 150 mg/dl, low HDL (< 40 men, < 50 women), BP >= 130/85, fasting glucose >= 100 mg/dl", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-nutrition'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food & Nutrition): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Food and Nutrition", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-foodnut2012-s4', 1, null, null, (select id from public.specialisations where code = 'food-and-nutrition'), null)
  returning id
)
insert into me_q select 'S4a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'S4a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S4a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following.

b) Define obesity. (2 marks)', 'b) Obesity is a chronic condition of abnormal or excessive accumulation of body fat that may impair health (WHO). In adults it is defined as a body mass index (weight in kg / height in m²) of 30 or more (overweight 25-29.9); lower cut-offs are suggested for Asian populations (public-health action points 27.5, or 25 in some guidelines). It is also described as body weight more than 20% above ideal body weight.', null, '[{"point": "Obesity: abnormal or excessive fat accumulation that may impair health; adults BMI >= 30 kg/m² (WHO; lower Asian cut-offs, BMI >= 25 or 27.5); or > 120% of ideal body weight", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-nutrition'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food & Nutrition): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Food and Nutrition", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-foodnut2012-s4', 2, null, null, (select id from public.specialisations where code = 'food-and-nutrition'), null)
  returning id
)
insert into me_q select 'S4b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'S4b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S4b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'QUESTION 1
Answer the questions on the two patients below.
(i) Mr Tenzin had accidental second-degree burns due to a gas cylinder burst. He has not been able to eat orally for the past 8 days, so a nasogastric (NG) tube has been passed. Age: 35 years; weight: 57 kg; height: 157 cm. Total protein: 4.8 g%; albumin: 1.5 g%; RBS: 156 mg/dl.
(ii) 48-year-old Mr Sonam was admitted with uraemic symptoms with fluid overload. His caloric intake was approximately 235 kcal/day, which continued to deteriorate. His urine output is 700 ml/day. Height 168 cm; BUN 77 mg/dl; serum creatinine 6.9 mg/dl; serum albumin 2.2 g/dl; serum sodium 148 mEq/l; serum potassium 5.8 mEq/l; eGFR < 15 ml/min; blood pressure 180/110 mmHg.
Food Exchange Table (per exchange: CHO g, protein g, fat g, kcal): Starch 15, 2, 0, 80; Vegetable 5, 2, 0, 25; Fruit 15, 0, 0, 60; Milk - skim 12, 8, 0-3, 90; low-fat 12, 8, 5, 120; whole 12, 8, 8, 150; Meat - very lean 0, 7, 0-1, 35; lean 0, 7, 3, 55; medium fat 0, 7, 5, 75; high fat 0, 7, 8, 100; Egg 0, 6, 6, 75; Fat 5, 0, 0, 20 [as printed; the standard fat exchange is 0 g CHO, 0 g protein, 5 g fat, 45 kcal].

Plan an NG feed for Mr Tenzin. You can use kitchen feed alone or in combination with a suitable formula. (20 marks)', 'Assessment: BMI = 57 / 1.57² = 23.1 kg/m² (normal), but serum albumin 1.5 g% and total protein 4.8 g% show severe protein depletion caused by the hypermetabolism and protein losses of burns and 8 days without food; RBS 156 mg/dl is mild stress hyperglycaemia. Aims: meet the raised energy and protein needs, promote wound healing, prevent infection and muscle loss, correct fluid losses and keep blood glucose controlled.
Requirements: energy about 35-40 kcal/kg = 2000-2300 kcal (if the % body surface burnt is known, Curreri: 25 x 57 + 40 x %TBSA); protein 1.5-2.0 g/kg = about 90-115 g (about 20% of energy); fluid about 2-2.5 litres a day plus extra for burn losses (as advised by the doctor); extra vitamin C (about 500 mg), zinc and vitamin A for healing; carbohydrate mainly complex, little added sugar because of the high RBS.
Plan (about 2,050 kcal and 97 g protein, 1.7 g/kg) - kitchen feed with formula:
- Kitchen blend: whole milk 1000 ml (670 kcal, 32 g protein); skimmed milk powder 40 g (143 kcal, 15 g); rice/ wheat flour cooked as gruel 60 g (207 kcal, 4 g); dal, well cooked and strained, 40 g (134 kcal, 9 g); vegetable oil 20 g (180 kcal); sugar 20 g (80 kcal); ripe banana or strained fruit juice 100 g (about 90 kcal, 1 g) - about 1,500 kcal and 61 g protein.
- Plus a high-protein polymeric formula 500 ml (1 kcal/ml, about 500 kcal and 22-25 g protein) and protein (whey) powder 15 g (57 kcal, 12 g).
Administration: total volume about 2 litres given as 8 feeds of about 250 ml every 2 hours from 6 am to 8 pm (or by pump), starting with about 100 ml per feed (or half strength) and increasing over 2-3 days as tolerated; patient''s head raised 30-45° during and for 30 minutes after feeds; flush with 30 ml clean boiled water before and after each feed and medicines; check tube position and gastric residuals. Hygiene: prepare fresh, blend and strain well so it passes the tube, keep covered in the refrigerator and use within 4-6 hours (never raw egg). Give a multivitamin-mineral supplement with vitamin C and zinc. Monitor: daily weight, intake/output, blood glucose (aim 140-180 mg/dl in hospital), albumin/ prealbumin weekly, electrolytes, diarrhoea or distension, and wound healing; start oral feeds as soon as he can swallow.', null, '[{"point": "Assessment: BMI 23.1 (normal), severe hypoalbuminaemia (1.5 g%) and low total protein - protein depletion from burns hypermetabolism and 8 days without food; mild stress hyperglycaemia (RBS 156)", "marks": 4}, {"point": "Requirements with reasons: energy ~ 2000-2300 kcal (35-40 kcal/kg, or Curreri if %TBSA known); protein 1.5-2 g/kg ~ 90-115 g; fluid ~ 2-2.5 l plus burn losses; vitamin C, zinc, vitamin A; moderate simple sugars, monitor glucose", "marks": 5}, {"point": "Feed composition: kitchen blend (milk, skim milk powder, cereal flour, dal, oil, sugar, fruit) with/without high-protein formula/ protein powder; calculated kcal and protein close to requirements", "marks": 6}, {"point": "Administration: volume ~ 2 l in 6-8 feeds of 200-250 ml every 2-3 h (or continuous), start slowly and build up over 2-3 days, head raised 30-45°, flush with water, check residuals, hygiene (fresh, strained, used within hours); monitoring weight, glucose, albumin, wound healing, tolerance", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-nutrition'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food & Nutrition): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Food and Nutrition", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-foodnut2012-case1', 1, null, null, (select id from public.specialisations where code = 'food-and-nutrition'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'QUESTION 1
Answer the questions on the two patients below.
(i) Mr Tenzin had accidental second-degree burns due to a gas cylinder burst. He has not been able to eat orally for the past 8 days, so a nasogastric (NG) tube has been passed. Age: 35 years; weight: 57 kg; height: 157 cm. Total protein: 4.8 g%; albumin: 1.5 g%; RBS: 156 mg/dl.
(ii) 48-year-old Mr Sonam was admitted with uraemic symptoms with fluid overload. His caloric intake was approximately 235 kcal/day, which continued to deteriorate. His urine output is 700 ml/day. Height 168 cm; BUN 77 mg/dl; serum creatinine 6.9 mg/dl; serum albumin 2.2 g/dl; serum sodium 148 mEq/l; serum potassium 5.8 mEq/l; eGFR < 15 ml/min; blood pressure 180/110 mmHg.
Food Exchange Table (per exchange: CHO g, protein g, fat g, kcal): Starch 15, 2, 0, 80; Vegetable 5, 2, 0, 25; Fruit 15, 0, 0, 60; Milk - skim 12, 8, 0-3, 90; low-fat 12, 8, 5, 120; whole 12, 8, 8, 150; Meat - very lean 0, 7, 0-1, 35; lean 0, 7, 3, 55; medium fat 0, 7, 5, 75; high fat 0, 7, 8, 100; Egg 0, 6, 6, 75; Fat 5, 0, 0, 20 [as printed; the standard fat exchange is 0 g CHO, 0 g protein, 5 g fat, 45 kcal].

For Mr Sonam: (i) Write the diagnosis. (1 mark) (ii) Write the normal values. (3 marks) (iii) How will you prevent tissue catabolism? (1 mark) (iv) How will you correct the fluid overload through MNT? (2 marks) (v) Write the nutritional management and objectives. (3 marks) (10 marks)', '(i) Diagnosis: chronic kidney disease stage 5 (end-stage renal disease, eGFR < 15 ml/min) with uraemia, fluid overload, hyperkalaemia, hypernatraemia, hypoalbuminaemia/ protein-energy wasting (very poor intake) and severe hypertension - he needs dialysis.
(ii) Normal values: BUN 7-20 mg/dl; serum creatinine 0.6-1.2 mg/dl; serum albumin 3.5-5.0 g/dl; serum sodium 135-145 mEq/l; serum potassium 3.5-5.0 mEq/l; eGFR 90 ml/min/1.73 m² or more; blood pressure below 120/80 mmHg; urine output about 1-1.5 l/day.
(iii) Tissue catabolism is prevented by giving enough energy (30-35 kcal/kg/day) from carbohydrates and fats - sugar, glucose, honey, low-protein cereals, oils - so that body and dietary protein are spared for tissue repair, together with the prescribed amount of high-biological-value protein and small, frequent meals.
(iv) Fluid overload: restrict fluid to the previous day''s urine output plus about 500 ml for insensible loss = about 1,200 ml/day, counting all drinks, milk, tea, soups, dal water and juicy foods; restrict sodium to under 2 g/day (no added salt, pickles, papad, processed or canned foods, salty cheese, ezay with salt) to reduce thirst and fluid retention; use small cups, ice chips or sour sweets for thirst; weigh daily.
(v) Objectives: maintain good nutritional status and prevent protein-energy wasting; reduce the build-up of urea and other waste products (fewer uraemic symptoms); control fluid, sodium, potassium and phosphorus and blood pressure; slow progression and prepare him for dialysis or transplant. Management: energy 30-35 kcal/kg ideal weight (about 1,900-2,100 kcal for about 62 kg); protein 0.6-0.8 g/kg (about 40-50 g) before dialysis, at least half of high biological value (egg, milk, meat, fish), increased to 1.0-1.2 g/kg once dialysis starts; sodium under 2 g; potassium about 2 g (40-50 mEq) - leach vegetables, avoid potassium-rich fruits, dried fruits and salt substitutes; phosphorus 800-1000 mg (limit milk, cola, processed foods; binders as prescribed); fluid about 1,200 ml; water-soluble vitamin supplement (B complex, vitamin C), iron/ EPO as prescribed; small frequent meals and monitoring of weight, BUN, creatinine, electrolytes and albumin.', null, '[{"point": "(i) Chronic kidney disease stage 5/ end-stage renal disease with uraemia, fluid overload, hyperkalaemia, hypernatraemia, hypoalbuminaemia and severe hypertension", "marks": 1}, {"point": "(ii) Normal values: BUN 7-20 mg/dl; creatinine 0.6-1.2 mg/dl; albumin 3.5-5.0 g/dl; sodium 135-145 mEq/l; potassium 3.5-5.0 mEq/l; eGFR > 90 ml/min; BP < 120/80 mmHg", "marks": 3}, {"point": "(iii) Adequate energy (30-35 kcal/kg) from carbohydrate and fat so protein is not burnt for energy; protein of high biological value in prescribed amount", "marks": 1}, {"point": "(iv) Fluid = urine output + 500 ml (~1200 ml/day, counting all liquids and liquid foods); sodium < 2 g/day, no added salt/ pickles/ processed foods; daily weight", "marks": 2}, {"point": "(v) Objectives: maintain nutrition, minimise uraemia, control fluid/ electrolytes and BP, delay progression, prepare for dialysis; management: energy 30-35 kcal/kg, protein 0.6-0.8 g/kg (1.0-1.2 g/kg once on dialysis) mostly HBV, Na < 2 g, K ~ 2 g (40-50 mEq), phosphorus 800-1000 mg, fluid restriction, vitamin supplements", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-nutrition'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food & Nutrition): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Food and Nutrition", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-foodnut2012-case1', 2, null, null, (select id from public.specialisations where code = 'food-and-nutrition'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'QUESTION 1
Answer the questions on the two patients below.
(i) Mr Tenzin had accidental second-degree burns due to a gas cylinder burst. He has not been able to eat orally for the past 8 days, so a nasogastric (NG) tube has been passed. Age: 35 years; weight: 57 kg; height: 157 cm. Total protein: 4.8 g%; albumin: 1.5 g%; RBS: 156 mg/dl.
(ii) 48-year-old Mr Sonam was admitted with uraemic symptoms with fluid overload. His caloric intake was approximately 235 kcal/day, which continued to deteriorate. His urine output is 700 ml/day. Height 168 cm; BUN 77 mg/dl; serum creatinine 6.9 mg/dl; serum albumin 2.2 g/dl; serum sodium 148 mEq/l; serum potassium 5.8 mEq/l; eGFR < 15 ml/min; blood pressure 180/110 mmHg.
Food Exchange Table (per exchange: CHO g, protein g, fat g, kcal): Starch 15, 2, 0, 80; Vegetable 5, 2, 0, 25; Fruit 15, 0, 0, 60; Milk - skim 12, 8, 0-3, 90; low-fat 12, 8, 5, 120; whole 12, 8, 8, 150; Meat - very lean 0, 7, 0-1, 35; lean 0, 7, 3, 55; medium fat 0, 7, 5, 75; high fat 0, 7, 8, 100; Egg 0, 6, 6, 75; Fat 5, 0, 0, 20 [as printed; the standard fat exchange is 0 g CHO, 0 g protein, 5 g fat, 45 kcal].

Plan and calculate a day''s diet for Mr Sonam. Use the Food Exchange Table to plan the meals. (20 marks)', 'Prescription: ideal body weight about 62 kg (BMI 22 at 168 cm); energy about 30 kcal/kg = about 1,900 kcal; protein 0.7-0.8 g/kg = about 48 g (more than half from egg, milk and meat); sodium under 2 g; potassium about 2 g; phosphorus 800-1000 mg; fluid about 1,200 ml.
Exchange calculation (fat exchange taken as 5 g fat, 45 kcal):
- Starch 7: CHO 105 g, protein 14 g, 560 kcal
- Vegetables (low-potassium, leached) 3: CHO 15 g, protein 6 g, 75 kcal
- Fruit (low-potassium: apple, pear, pineapple, guava) 2: CHO 30 g, 120 kcal
- Skim milk 1 (200 ml): CHO 12 g, protein 8 g, fat about 1 g, 90 kcal
- Lean meat/ fish/ chicken 2: protein 14 g, fat 6 g, 110 kcal
- Egg 1: protein 6 g, fat 6 g, 75 kcal
- Fat (oil, unsalted butter) 13: fat 65 g, 585 kcal
- Sugar, glucose, honey, jaggery-free sweets 70 g (free energy): CHO 70 g, 280 kcal
Totals: CHO 232 g, protein 48 g (28 g high biological value), fat 78 g, energy about 1,895 kcal by exchanges (about 1,820 kcal from 4/4/9 factors) - CHO about 50%, protein about 10%, fat about 37-38% of energy.
Meal plan (no added salt; all liquids counted within 1,200 ml):
- Early morning (6 am): tea with a little skim milk and sugar (100 ml).
- Breakfast (8 am): 2 starch (2 slices bread or 1 cup cooked rice/ porridge), 1 egg (boiled or scrambled in 1 tsp oil), 2 fat, 1 tbsp honey/ jam.
- Mid-morning (10.30 am): 1 fruit (1 small apple), glucose biscuits or sugar-boiled sweets.
- Lunch (1 pm): 2 starch (1 cup rice), 1 meat exchange (30 g chicken or fish), 1.5 vegetables (leached cabbage or beans cooked without salt), 3 fat, sugar in a dessert (e.g. sago or semolina pudding made with water and part of the milk).
- Tea (4 pm): rest of the skim milk as tea, 1 starch (2 plain biscuits/ 1 roti), 1 fat, sugar.
- Dinner (7.30 pm): 2 starch (rice), 1 meat exchange, 1.5 vegetables (leached), 3 fat.
- Bedtime: 1 fruit (pear or pineapple slices), glucose/ sugar drink within the fluid allowance.
Notes: leach vegetables and potatoes (peel, cut, soak in warm water for 2 hours, discard water, boil in fresh water); avoid potassium-rich foods (bananas, oranges, dried fruits, tomatoes, potatoes unless leached, coconut water, salt substitutes) and high-phosphorus foods (extra milk, cheese/ datshi, cola, processed meats); no added salt, pickles, ezay with salt or stock cubes; use herbs, lemon, garlic and onion for flavour; weigh daily; when dialysis starts, protein is raised to 1.0-1.2 g/kg and fluid and potassium are adjusted to the dialysis schedule.', null, '[{"point": "Prescription stated: about 1,850-2,000 kcal (30 kcal/kg of ~62 kg IBW), protein ~ 45-50 g (0.7-0.8 g/kg) with > 50% HBV, Na < 2 g, K ~ 2 g, fluid ~ 1,200 ml", "marks": 5}, {"point": "Exchange calculation table correct (e.g. starch 7, vegetable 3, fruit 2, skim milk 1, lean meat 2, egg 1, fat 13, sugar/ glucose 70 g) with totals of CHO, protein, fat and kcal", "marks": 8}, {"point": "Distribution into meals (breakfast, mid-morning, lunch, tea, dinner, bedtime) with suitable low-potassium, low-salt Bhutanese foods and portion sizes; fluid counted", "marks": 5}, {"point": "Notes: leaching of vegetables, no added salt, avoid high-K/ high-P foods, adjust protein when dialysis starts", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-nutrition'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food & Nutrition): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Food and Nutrition", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-foodnut2012-case1', 3, null, null, (select id from public.specialisations where code = 'food-and-nutrition'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'QUESTION 2
In December 2011, 23 boarding students from Orong Higher Secondary School had been hospitalised. Two had died and the rest were admitted with an illness characterised by acute onset of peripheral oedema, tingling sensation and numbness of the feet, and difficulty in walking. On medical examination, all the patients were found to have lower-extremity oedema and paraesthesia, weakness, and some in addition complained of dyspnoea, chest pain, difficulty walking and tachycardia. It was assumed that the probable cause of their hospitalisation could be multi-vitamin deficiency.
School meals: Breakfast: ''channa fried rice'' - rice (160 g), channa (80 g), oil (15 g). Lunch and Dinner (each): ''rice and potato curry with dal'' - rice (240 g), potatoes (120 g), oil (10 g), dal (60 g), cheese (15 g).
Food Composition Table (per 100 g: iron mg, B1 mg, B6 mg, folate µg, B12 µg, vitamin A IU):
RDA 8, 1.2, 1.3, 400, 2.4, 900; Lentils 3.33, 0.12, 0.18, 181, 0.00, 8; Maize 7, 0.39, 0.62, 19, 0.00, 214; Polished rice 0.14, 0.02, 0.03, 1, 0.00, 0; Parboiled rice 1.81, 0.212, 0.16, 81, 0.00, 0; Potatoes 0.31, 0.01, 0.027, 9, 0.00, 3; Beef 2.81, 0.07, 0.3, 11, 2.24, 0; Pork 1.97, 0.74, 0.34, 4, 1.77, 0; Dry fish 1.91, 0.09, 0.14, 17, 2.31, 115; Eggs 1.19, 0.07, 0.12, 44, 1.11, 520; Cheese 0.14, 0.02, 0.07, 12, 0.63, 41; Sac (saag, leafy greens) 3.57, 0.09, 0.2, 146, 0.00, 10481; Cabbage 0.17, 0.06, 0.11, 30, 0.00, 80; Dal 3.33, 0.17, 0.18, 181, 0.00, 8; Channa 2.89, 0.12, 0.14, 172, 0.00, 27; Vegetable oil 0.05, 0.00, 0.00, 0.00, 0.00, 0.00.

a. Estimate and compare with the RDA the amount of iron, B1, B6, B12, vitamin A and folate from their school meals by using the food composition table provided. (15 marks)', 'Daily intake per student (breakfast + 2 x lunch/dinner): polished rice 160 + 480 = 640 g; channa 80 g; potatoes 240 g; dal 120 g; cheese 30 g; oil 35 g.
Calculation (amount/100 x value):
- Rice 640 g: iron 0.90 mg, B1 0.13 mg, B6 0.19 mg, folate 6.4 µg, B12 0, vitamin A 0
- Channa 80 g: iron 2.31, B1 0.10, B6 0.11, folate 137.6, B12 0, vitamin A 21.6 IU
- Potatoes 240 g: iron 0.74, B1 0.02, B6 0.06, folate 21.6, B12 0, vitamin A 7.2
- Dal 120 g: iron 4.00, B1 0.20, B6 0.22, folate 217.2, B12 0, vitamin A 9.6
- Cheese 30 g: iron 0.04, B1 0.01, B6 0.02, folate 3.6, B12 0.19, vitamin A 12.3
- Oil 35 g: iron 0.02, others 0
Totals vs RDA: iron 8.0 mg vs 8 (about 100%); thiamine (B1) 0.46 mg vs 1.2 (38%); B6 0.61 mg vs 1.3 (47%); folate 386 µg vs 400 (97%); B12 0.19 µg vs 2.4 (8%); vitamin A 51 IU vs 900 (6%).
Interpretation: the diet is monotonous and based on polished rice, with almost no animal foods, fruits or green leafy vegetables. Thiamine is severely deficient (about one third of the RDA) - and actual intake is even lower because washing rice and discarding cooking water, and long cooking, destroy thiamine; B6, B12 and vitamin A are also grossly deficient; iron and folate appear just adequate on paper but the iron is non-haem iron from pulses with poor absorption. (If parboiled rice had been used, the rice alone would give about 1.36 mg thiamine.)', null, '[{"point": "Daily food totals: rice 640 g (polished), channa 80 g, potatoes 240 g, dal 120 g, cheese 30 g, oil 35 g", "marks": 3}, {"point": "Correct calculation per food (amount x value / 100) for each nutrient", "marks": 6}, {"point": "Totals and % RDA: iron ~ 8.0 mg (100%), B1 ~ 0.46 mg (38%), B6 ~ 0.61 mg (47%), folate ~ 386 µg (97%), B12 ~ 0.19 µg (8%), vitamin A ~ 51 IU (6%)", "marks": 4}, {"point": "Interpretation: severe shortfall of thiamine, B6, B12 and vitamin A; iron and folate only just adequate (non-haem, poorly absorbed); diet based on polished rice", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-nutrition'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food & Nutrition): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Food and Nutrition", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-foodnut2012-case2', 1, null, null, (select id from public.specialisations where code = 'food-and-nutrition'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'QUESTION 2
In December 2011, 23 boarding students from Orong Higher Secondary School had been hospitalised. Two had died and the rest were admitted with an illness characterised by acute onset of peripheral oedema, tingling sensation and numbness of the feet, and difficulty in walking. On medical examination, all the patients were found to have lower-extremity oedema and paraesthesia, weakness, and some in addition complained of dyspnoea, chest pain, difficulty walking and tachycardia. It was assumed that the probable cause of their hospitalisation could be multi-vitamin deficiency.
School meals: Breakfast: ''channa fried rice'' - rice (160 g), channa (80 g), oil (15 g). Lunch and Dinner (each): ''rice and potato curry with dal'' - rice (240 g), potatoes (120 g), oil (10 g), dal (60 g), cheese (15 g).
Food Composition Table (per 100 g: iron mg, B1 mg, B6 mg, folate µg, B12 µg, vitamin A IU):
RDA 8, 1.2, 1.3, 400, 2.4, 900; Lentils 3.33, 0.12, 0.18, 181, 0.00, 8; Maize 7, 0.39, 0.62, 19, 0.00, 214; Polished rice 0.14, 0.02, 0.03, 1, 0.00, 0; Parboiled rice 1.81, 0.212, 0.16, 81, 0.00, 0; Potatoes 0.31, 0.01, 0.027, 9, 0.00, 3; Beef 2.81, 0.07, 0.3, 11, 2.24, 0; Pork 1.97, 0.74, 0.34, 4, 1.77, 0; Dry fish 1.91, 0.09, 0.14, 17, 2.31, 115; Eggs 1.19, 0.07, 0.12, 44, 1.11, 520; Cheese 0.14, 0.02, 0.07, 12, 0.63, 41; Sac (saag, leafy greens) 3.57, 0.09, 0.2, 146, 0.00, 10481; Cabbage 0.17, 0.06, 0.11, 30, 0.00, 80; Dal 3.33, 0.17, 0.18, 181, 0.00, 8; Channa 2.89, 0.12, 0.14, 172, 0.00, 27; Vegetable oil 0.05, 0.00, 0.00, 0.00, 0.00, 0.00.

b. What is the most probable cause of the two deaths? Explain. (10 marks)', 'The most probable cause is thiamine (vitamin B1) deficiency - beriberi - and the two deaths were most likely due to wet (cardiac) beriberi, possibly the acute fulminant form (shoshin beriberi), which causes heart failure and death if thiamine is not given quickly.
Explanation: (1) The signs fit beriberi: peripheral oedema, tingling, numbness, weakness and difficulty in walking are the peripheral neuropathy of dry beriberi; breathlessness, chest pain, tachycardia and oedema are signs of the high-output heart failure of wet beriberi. (2) The school diet supplied only about 0.46 mg thiamine a day (38% of the RDA of 1.2 mg), because it was based on highly polished rice, which loses the thiamine-rich bran and germ; washing the rice and discarding the cooking water and long cooking destroy even more. (3) Thiamine, as thiamine pyrophosphate, is a coenzyme for pyruvate dehydrogenase and alpha-ketoglutarate dehydrogenase in carbohydrate metabolism; a high-carbohydrate (rice) diet increases the need, so nerves and heart muscle, which depend on glucose energy, fail first. (4) Adolescents in boarding schools have high needs and no other food sources. The investigation at the time reported vitamin B1 deficiency as the cause of the deaths. Thiamine injections bring rapid improvement, which also confirms the diagnosis.', null, '[{"point": "Cause: thiamine (vitamin B1) deficiency - wet (cardiac) beriberi, possibly acute fulminant (shoshin) beriberi, leading to heart failure", "marks": 4}, {"point": "Explanation: symptoms match - oedema, paraesthesia/ numbness and weakness (dry beriberi/ peripheral neuropathy), dyspnoea, chest pain, tachycardia (high-output heart failure); diet gives only ~0.46 mg B1 (38% RDA) from polished rice; thiamine needed for carbohydrate metabolism (TPP); high-carbohydrate diet raises need; losses in washing/ cooking; reported cause of the Orong outbreak", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-nutrition'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food & Nutrition): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Food and Nutrition", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-foodnut2012-case2', 2, null, null, (select id from public.specialisations where code = 'food-and-nutrition'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'QUESTION 2
In December 2011, 23 boarding students from Orong Higher Secondary School had been hospitalised. Two had died and the rest were admitted with an illness characterised by acute onset of peripheral oedema, tingling sensation and numbness of the feet, and difficulty in walking. On medical examination, all the patients were found to have lower-extremity oedema and paraesthesia, weakness, and some in addition complained of dyspnoea, chest pain, difficulty walking and tachycardia. It was assumed that the probable cause of their hospitalisation could be multi-vitamin deficiency.
School meals: Breakfast: ''channa fried rice'' - rice (160 g), channa (80 g), oil (15 g). Lunch and Dinner (each): ''rice and potato curry with dal'' - rice (240 g), potatoes (120 g), oil (10 g), dal (60 g), cheese (15 g).
Food Composition Table (per 100 g: iron mg, B1 mg, B6 mg, folate µg, B12 µg, vitamin A IU):
RDA 8, 1.2, 1.3, 400, 2.4, 900; Lentils 3.33, 0.12, 0.18, 181, 0.00, 8; Maize 7, 0.39, 0.62, 19, 0.00, 214; Polished rice 0.14, 0.02, 0.03, 1, 0.00, 0; Parboiled rice 1.81, 0.212, 0.16, 81, 0.00, 0; Potatoes 0.31, 0.01, 0.027, 9, 0.00, 3; Beef 2.81, 0.07, 0.3, 11, 2.24, 0; Pork 1.97, 0.74, 0.34, 4, 1.77, 0; Dry fish 1.91, 0.09, 0.14, 17, 2.31, 115; Eggs 1.19, 0.07, 0.12, 44, 1.11, 520; Cheese 0.14, 0.02, 0.07, 12, 0.63, 41; Sac (saag, leafy greens) 3.57, 0.09, 0.2, 146, 0.00, 10481; Cabbage 0.17, 0.06, 0.11, 30, 0.00, 80; Dal 3.33, 0.17, 0.18, 181, 0.00, 8; Channa 2.89, 0.12, 0.14, 172, 0.00, 27; Vegetable oil 0.05, 0.00, 0.00, 0.00, 0.00, 0.00.

c. Plan a diet for the school correcting the micronutrient deficiencies that you found in your calculation. (15 marks)', 'Principles: (1) replace polished rice with parboiled rice (or vitamin-fortified rice) and add maize; (2) keep pulses (dal, channa) daily; (3) add animal foods - eggs, dry fish, meat (pork is very rich in thiamine) - for B1, B12 and vitamin A; (4) add green leafy vegetables (saag) and other vegetables daily for vitamin A and folate, and fruits for vitamin C (better iron absorption); (5) cook correctly - do not over-wash rice, cook with just enough water (do not drain the starch water), avoid baking soda, cook vegetables briefly.
Day''s plan per student:
- Breakfast: maize/ parboiled-rice porridge or kharang (maize 50 g, parboiled rice 100 g) with 1 boiled egg; channa curry 40 g; tea.
- Lunch: parboiled rice 175 g; dal 30 g; saag (leafy greens) curry 100 g; potato and cabbage curry (potato 50 g, cabbage 50 g) with 7 g cheese; 1 boiled egg.
- Dinner: parboiled rice 175 g; dal 30 g; pork curry 50 g or dry-fish curry 30 g (rotate, or small amounts of both); cabbage and potato curry (50 g each) with 8 g cheese.
- A seasonal fruit (orange, guava, banana) when available.
Calculation from the table (parboiled rice 450 g, maize 50 g, dal 60 g, channa 40 g, eggs 100 g, dry fish 30 g, saag 100 g, pork 50 g, cabbage 100 g, potato 100 g, cheese 15 g): iron about 21.6 mg (270% RDA); B1 about 1.93 mg (160%); B6 about 1.87 mg (144%); folate about 790 µg (197%); B12 about 2.8 µg (116%); vitamin A about 11,250 IU (well above the RDA). All deficiencies are corrected; where pork or fish is not served every day, give eggs daily and use fortified rice, and give thiamine supplements as advised by the health ministry.', null, '[{"point": "Principles: replace polished with parboiled/ fortified rice or add maize; daily pulses; add animal foods (egg, dry fish, meat) for B12/ B1; green leafy vegetables (saag) and yellow vegetables/ fruits for vitamin A/ folate; vitamin C for iron absorption; correct cooking (don''t discard rice water, don''t overwash)", "marks": 5}, {"point": "Day''s menu for three meals (and snack) with quantities using the table foods", "marks": 6}, {"point": "Calculation showing RDA met: e.g. parboiled rice 450 g, maize 50 g, dal 60 g, channa 40 g, 2 eggs, dry fish 30 g, saag 100 g, pork 50 g, cabbage 100 g, potato 100 g, cheese 15 g -> iron ~ 22 mg, B1 ~ 1.9 mg, B6 ~ 1.9 mg, folate ~ 790 µg, B12 ~ 2.8 µg, vitamin A > 11,000 IU", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-nutrition'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food & Nutrition): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Food and Nutrition", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-foodnut2012-case2', 3, null, null, (select id from public.specialisations where code = 'food-and-nutrition'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'QUESTION 2
In December 2011, 23 boarding students from Orong Higher Secondary School had been hospitalised. Two had died and the rest were admitted with an illness characterised by acute onset of peripheral oedema, tingling sensation and numbness of the feet, and difficulty in walking. On medical examination, all the patients were found to have lower-extremity oedema and paraesthesia, weakness, and some in addition complained of dyspnoea, chest pain, difficulty walking and tachycardia. It was assumed that the probable cause of their hospitalisation could be multi-vitamin deficiency.
School meals: Breakfast: ''channa fried rice'' - rice (160 g), channa (80 g), oil (15 g). Lunch and Dinner (each): ''rice and potato curry with dal'' - rice (240 g), potatoes (120 g), oil (10 g), dal (60 g), cheese (15 g).
Food Composition Table (per 100 g: iron mg, B1 mg, B6 mg, folate µg, B12 µg, vitamin A IU):
RDA 8, 1.2, 1.3, 400, 2.4, 900; Lentils 3.33, 0.12, 0.18, 181, 0.00, 8; Maize 7, 0.39, 0.62, 19, 0.00, 214; Polished rice 0.14, 0.02, 0.03, 1, 0.00, 0; Parboiled rice 1.81, 0.212, 0.16, 81, 0.00, 0; Potatoes 0.31, 0.01, 0.027, 9, 0.00, 3; Beef 2.81, 0.07, 0.3, 11, 2.24, 0; Pork 1.97, 0.74, 0.34, 4, 1.77, 0; Dry fish 1.91, 0.09, 0.14, 17, 2.31, 115; Eggs 1.19, 0.07, 0.12, 44, 1.11, 520; Cheese 0.14, 0.02, 0.07, 12, 0.63, 41; Sac (saag, leafy greens) 3.57, 0.09, 0.2, 146, 0.00, 10481; Cabbage 0.17, 0.06, 0.11, 30, 0.00, 80; Dal 3.33, 0.17, 0.18, 181, 0.00, 8; Channa 2.89, 0.12, 0.14, 172, 0.00, 27; Vegetable oil 0.05, 0.00, 0.00, 0.00, 0.00, 0.00.

d. Explain the government programmes we have for some of the micronutrients. (10 marks)', 'Bhutan''s main micronutrient programmes (Ministry of Health Nutrition Programme, with the Ministry of Education, WFP and UNICEF):
1. Iodine deficiency disorders control - universal salt iodisation since the 1980s (only iodised salt is allowed for sale), with monitoring of salt iodine at production, shops and households and urinary iodine surveys; goitre fell sharply as a result.
2. Vitamin A - supplementation of children aged 6-59 months every six months and of mothers after delivery, with promotion of vitamin A-rich foods (green leafy vegetables, eggs, yellow fruits).
3. Anaemia control - iron and folic acid tablets for pregnant and lactating women, weekly iron-folic acid supplementation for adolescent schoolchildren, and regular deworming in schools and communities.
4. School nutrition - the school feeding programme with menus and guidelines for boarding schools; fortified rice (vitamins and minerals, including B1) introduced in school meals from 2017, and fortified oil (vitamins A and D); following the peripheral neuropathy outbreaks, vitamin B1 (thiamine) supplementation was given in affected boarding schools and cooking practices were corrected [FLAGGED - expert to confirm current scheme].
5. Young children - micronutrient powders (multiple micronutrient sachets) for children 6-23 months, breastfeeding and complementary feeding promotion, growth monitoring.
6. Nutrition education and support for school agriculture and kitchen gardens to diversify diets.', null, '[{"point": "Iodine: universal salt iodisation (since the 1980s), monitoring of iodised salt and urinary iodine - IDD control", "marks": 2}, {"point": "Vitamin A: supplementation of children (6-59 months) and post-partum mothers; promotion of vitamin A-rich foods", "marks": 2}, {"point": "Iron/ folic acid: IFA tablets for pregnant and lactating women, weekly IFA for adolescents/ schoolchildren, deworming; anaemia control", "marks": 2}, {"point": "School and child nutrition: school feeding programme guidelines/ menus, fortified rice (from 2017) and fortified oil in school meals, vitamin B1/ B-complex supplementation in boarding schools after the neuropathy outbreaks, micronutrient powders for 6-23 month-old children", "marks": 2}, {"point": "Nutrition education, kitchen gardens and growth monitoring; programme run by the Ministry of Health (Nutrition Programme) with Ministry of Education, partners WFP/ UNICEF", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-nutrition'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food & Nutrition): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Food and Nutrition", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-foodnut2012-case2', 4, null, null, (select id from public.specialisations where code = 'food-and-nutrition'), null)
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
  values ('ME', 'mcq', 'Which vitamin is needed for the active absorption of calcium from the intestine?', null, 'Calcitriol (active vitamin D) increases the intestinal calcium-binding protein and calcium absorption.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-nutrition'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food & Nutrition): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-and-nutrition'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Vitamin E', false, 1), ('B', 'Vitamin B12', false, 2), ('C', 'Vitamin D', true, 3), ('D', 'Vitamin C', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Chronic kidney disease stage 5 (kidney failure), when dialysis or a transplant is usually needed, is defined by an eGFR below', null, 'KDIGO staging: G5 (kidney failure) is an eGFR below 15 ml/min/1.73 m².', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-nutrition'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food & Nutrition): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-and-nutrition'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '90 ml/min/1.73 m²', false, 1), ('B', '30 ml/min/1.73 m²', false, 2), ('C', '60 ml/min/1.73 m²', false, 3), ('D', '15 ml/min/1.73 m²', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A very low-carbohydrate diet that leaves out fruits, whole grains and pulses is most likely to be low in', null, 'Fibre comes from fruits, vegetables, whole grains and pulses; protein, saturated fat and B12 come with the meat and cheese such diets favour.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-nutrition'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food & Nutrition): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-and-nutrition'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'dietary fibre', true, 1), ('B', 'vitamin B12', false, 2), ('C', 'saturated fat', false, 3), ('D', 'protein', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which cells depend entirely on glucose for energy because they have no mitochondria?', null, 'Mature red blood cells lack mitochondria, so they cannot use fatty acids or ketones and rely on anaerobic glycolysis.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-nutrition'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food & Nutrition): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-and-nutrition'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Skeletal muscle cells', false, 1), ('B', 'Heart muscle cells', false, 2), ('C', 'Red blood cells', true, 3), ('D', 'Liver cells', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'MyPlate (USDA, 2011), which replaced the Food Guide Pyramid, advises filling half of the plate with', null, 'MyPlate: half the plate fruits and vegetables, the other half grains and protein foods, with dairy on the side.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-nutrition'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food & Nutrition): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-and-nutrition'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'grains', false, 1), ('B', 'protein foods', false, 2), ('C', 'dairy foods', false, 3), ('D', 'fruits and vegetables', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'For most non-pregnant adults with diabetes, the commonly recommended HbA1c target is', null, 'ADA Standards of Care: an HbA1c below 7% for most adults, individualised for each patient.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-nutrition'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food & Nutrition): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-and-nutrition'), null)
  returning id
)
insert into me_q select 'N6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'less than 5%', false, 1), ('B', 'less than 7%', true, 2), ('C', 'less than 9%', false, 3), ('D', 'less than 10%', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which feature is typical of anorexia nervosa?', null, 'Anorexia nervosa (DSM-5): restriction of intake leading to significantly low weight, intense fear of weight gain and distorted body image.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-nutrition'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food & Nutrition): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-and-nutrition'), null)
  returning id
)
insert into me_q select 'N7', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Intense fear of gaining weight with a significantly low body weight', true, 1), ('B', 'A raised basal metabolic rate', false, 2), ('C', 'Recurrent binge eating at normal body weight as the main feature', false, 3), ('D', 'A BMI above 30', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N7';
commit;

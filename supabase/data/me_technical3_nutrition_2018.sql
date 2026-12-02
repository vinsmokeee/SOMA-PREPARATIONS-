-- ME Paper III (Technical, Nutrition and Dietetics): BCSE 2018, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'nutrition-and-dietetics', 'Nutrition and Dietetics' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'nutrition-dietetics') is null then raise exception 'unknown specialisation nutrition-dietetics'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The primary organ of nutrient and water absorption is', null, 'The small intestine (with its villi) absorbs most nutrients and most of the water.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Small intestine', true, 1), ('B', 'Large Intestine', false, 2), ('C', 'Kidneys', false, 3), ('D', 'Stomach', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The process of adding micronutrients (essential trace elements and vitamins) to food is called', null, 'Adding vitamins and minerals to food is food fortification.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Food Fortification', true, 1), ('B', 'Food Purification', false, 2), ('C', 'Food Adulteration', false, 3), ('D', 'Food Nourishment', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A fatty acid with the first double bond located at the third carbon from the methyl end (e.g., eicosapentaenoic acid) is', null, 'A first double bond at carbon 3 from the methyl (omega) end defines omega-3 fatty acids such as EPA; ''polyunsaturated'' is the broader class, not this definition.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Omega-6-Fatty Acids', false, 1), ('B', 'Polyunsaturated Fatty Acids', false, 2), ('C', 'Omega-3-Fatty Acids', true, 3), ('D', 'Oligosaccharides', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Consumption of Bracken Fern Pteridium aquilinum is known to be carcinogenic. The carcinogen present is', null, 'Ptaquiloside, a norsesquiterpene glycoside in bracken fern, is the carcinogen.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Dichlorodiphenyltrichloroethane (DDT)', false, 1), ('B', 'Ptaquilosides', true, 2), ('C', 'Acetaldehyde', false, 3), ('D', 'Aflatoxins', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The BRAT diet was once a staple of most pediatricians'' recommendations for children with an upset stomach. This diet comprises of', null, 'BRAT = Bananas, Rice, Applesauce, Toast (no longer routinely recommended).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '(Bread, Raisins, Apple, Tea)', false, 1), ('B', '(Buckwheat, Raisins, Applesauce, Toast)', false, 2), ('C', '(Bananas, Rice, Applesauce, Toast)', true, 3), ('D', '(Bananas, Rice, Apricot, Toast)', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'If a product is said to be “Sugar Free”, it contains how much sugar?', null, '''Sugar free'' means less than 0.5 g of sugars per serving (US FDA labelling rule).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'None', false, 1), ('B', 'Less than 0.5g', true, 2), ('C', 'Less than 5 mg', false, 3), ('D', 'Less than 2 mg', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Hormone that is secreted by the proximal small bowel, which stimulates the pancreas to secrete enzymes, stimulates gallbladder contraction, slows gastric emptying, stimulates colonic activity, and may regulate appetite is', null, 'Cholecystokinin from the duodenum/jejunum stimulates pancreatic enzymes and gallbladder contraction and slows gastric emptying.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Cholecystokinin (CCK)', true, 1), ('B', 'Thyroxine', false, 2), ('C', 'Pepsin', false, 3), ('D', 'Gastrin', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Iron supplements are frequently recommended for all of the following EXCEPT:', null, 'Post-menopausal women no longer lose menstrual iron, so routine iron supplements are not recommended.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Teenage girls', false, 1), ('B', 'Women who are pregnant', false, 2), ('C', 'Post-menopausal women', true, 3), ('D', 'Infants and toddlers', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which vitamin is needed to prevent a birth defect called Spina Bifida?', null, 'Folate (folic acid) before conception and in early pregnancy prevents neural tube defects such as spina bifida.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Folate', true, 1), ('B', 'Vitamin A', false, 2), ('C', 'Vitamin D', false, 3), ('D', 'Vitamin E', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is/are symptom(s) of toxicity from excessive intake of iron supplements?', null, 'Iron supplements commonly cause gastrointestinal effects such as constipation and nausea; anaemia is what iron treats.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Constipation', false, 1), ('B', 'Both a and b', true, 2), ('C', 'Nausea', false, 3), ('D', 'Anemia', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Aum Zekom, 68y/female is admitted in Oncology Ward, diagnosed with Laryngeal Cancer. Her anthropometric assessment concludes that she is severely malnourished (BMI < 18.5 kg/m²). She cannot eat orally but has a functional GUT. Which is the best nutrition support for Aum Zekom?', null, 'With a working gut, enteral feeding is preferred; she cannot eat by mouth, so nasogastric (gastric) tube feeding is the first choice over parenteral or jejunal feeding.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Parenteral Feeding', false, 1), ('B', 'All of the above', false, 2), ('C', 'Jejunal Enteral Feeding', false, 3), ('D', 'Naso-gastric Enteral Feeding', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'For a patient with Chronic Kidney Disease (CKD on HD), a diet prescription of 2000 kcal was made with 40g Protein allotment. What percentage of the total energy makes up the protein distribution?', null, '40 g x 4 kcal = 160 kcal; 160/2000 = 8%. (In practice haemodialysis patients need more protein, about 1.0-1.2 g/kg/day.)', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '16%', false, 1), ('B', '8%', true, 2), ('C', '20%', false, 3), ('D', '10%', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Condition resulting from alteration, removal or bypass of pyloric sphincter is', null, 'Altering, removing or bypassing the pylorus lets food enter the small bowel rapidly: dumping syndrome.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Metabolic syndrome', false, 1), ('B', 'Gastric Outlet Obstruction', false, 2), ('C', 'Gastrectomy', false, 3), ('D', 'Dumping Syndrome', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The presence of gallstones in the common bile duct that obstructs the flow of bile from the gall bladder to the intestine is known as', null, 'Choledocholithiasis = stones in the common bile duct.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Cholangitis', false, 1), ('B', 'Cholecystolithiasis', false, 2), ('C', 'Cholecystitis', false, 3), ('D', 'Choledocholithiasis', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a normal diet, the total Protein intake should be', null, 'WHO/FAO: protein about 10-15% of total energy in a normal diet.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '30-45% of total calories', false, 1), ('B', '15-25% of total calories', false, 2), ('C', '10-15 % of total calories', true, 3), ('D', '20-30% of total calories', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'All of the following are needed for strong bones EXCEPT:', null, 'Thiamine is not a bone nutrient; calcium, magnesium and vitamin D are.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Vitamin D', false, 1), ('B', 'Magnesium', false, 2), ('C', 'Calcium', false, 3), ('D', 'Thiamine', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Yeast cells prefer aerobic conditions to multiply in number?', null, 'Yeasts multiply (bud) best with oxygen; without oxygen they ferment and grow slowly.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'All of the above', false, 1), ('B', 'True', true, 2), ('C', 'False', false, 3), ('D', 'None of the above', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Primary Milk carbohydrate is', null, 'Lactose is the main carbohydrate of milk.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Arginine', false, 1), ('B', 'Leucine', false, 2), ('C', 'Sucrose', false, 3), ('D', 'Lactose', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What happens to the excess carbohydrates when the body meets its need for energy?', null, 'Once glycogen stores are full, excess carbohydrate is converted to fat (lipogenesis) and stored.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Remain as carbohydrate', false, 1), ('B', 'None of the above', false, 2), ('C', 'Converted to Fat', true, 3), ('D', 'Converted to Protein', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which vitamins can be destroyed by heat?', null, 'Vitamin C and several B vitamins (thiamine, folate) are destroyed by heat.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Vitamin D', false, 1), ('B', 'Vitamin C & Vitamin B', true, 2), ('C', 'Vitamin B', false, 3), ('D', 'Vitamin K', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What percentage of calories should come from fat?', null, 'WHO/FAO: total fat 15-30% of energy.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '15-30%', true, 1), ('B', '20-30%', false, 2), ('C', '40-50%', false, 3), ('D', '10-20%', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'All of the following are true about dietary fiber EXCEPT:', null, 'Dietary fibre is not digested by human enzymes, so ''digestible'' is false.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Digestible', true, 1), ('B', 'Not digestible', false, 2), ('C', 'Remains undigested in the GI tract and provides bulk to diet', false, 3), ('D', 'Cellulose', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What state are polyunsaturated fats in at room temperature?', null, 'Polyunsaturated fats (vegetable oils) are liquid at room temperature.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Viscous', false, 1), ('B', 'Semi-solid', false, 2), ('C', 'Solid', false, 3), ('D', 'Liquid', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which description of marasmus is the most accurate?', null, 'Marasmus: severe energy deficiency with loss of subcutaneous fat and muscle wasting; no oedema.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A form of malnutrition mainly seen in the United States, due to limited access to food.', false, 1), ('B', 'Protein deprivation, with adequate calories from carbohydrates and depletion of visceral protein stores, but preservation of somatic stores.', false, 2), ('C', 'Severe malnutrition, with loss of subcutaneous fat and depletion of muscle mass, followed by a breakdown in lean body mass.', true, 3), ('D', 'Starvation from food deprivation, with a decrease in somatic and visceral proteins stores, but subcutaneous fat stores are preserved.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 1. Give the full name and definition of the following:

a) DRV (2.5 marks)', 'a) DRV = Dietary Reference Values. They are a set of estimates of the energy and nutrient intakes needed by healthy groups of people, by age, sex and physiological state (e.g. pregnancy). In the UK (COMA 1991) and EU (EFSA) system they include the Estimated Average Requirement (meets the needs of half the group), the Reference Nutrient Intake/ Population Reference Intake (mean + 2 SD, enough for about 97.5% of people), the Lower Reference Nutrient Intake (enough only for 2.5%) and safe intakes. They are used to plan diets and food supplies, assess the adequacy of intakes and set nutrition labelling values.', null, '[{"point": "a) Full name: Dietary Reference Values", "marks": 1}, {"point": "a) Definition: a set of reference values for energy and nutrient intakes of healthy population groups (e.g. EAR/ average requirement, RNI/ population reference intake, LRNI, safe intake), used to plan and assess diets", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2018-part2', 1, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'S1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'S1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 1. Give the full name and definition of the following:

b) FTT (2.5 marks)', 'b) FTT = Failure to Thrive (now often called faltering growth). It describes an infant or young child whose weight gain (and later height) is significantly less than expected for age and sex - for example weight below the 3rd-5th centile on a growth chart, weight-for-length below the 5th centile, or weight dropping across two or more major centile lines. It results from inadequate energy intake (feeding problems, poverty, neglect), poor absorption (e.g. coeliac disease, cystic fibrosis) or increased needs (chronic infection, heart disease).', null, '[{"point": "b) Full name: Failure to Thrive (faltering growth)", "marks": 1}, {"point": "b) Definition: inadequate weight gain/ growth in an infant or young child for age and sex - e.g. weight below the 3rd-5th centile or crossing down two major centile lines; due to inadequate intake, absorption or increased needs (organic/ non-organic causes)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2018-part2', 2, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'S1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'S1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 2. What is Nutrition Support? List the types of nutrition support with proper description for each. (5 marks)', 'Nutrition support is the provision of nutrients by special means - fortified food, oral supplements, tube feeding or intravenous feeding - to people who cannot meet their nutritional needs from their usual diet, in order to prevent or correct malnutrition and support recovery.
Types:
1. Oral nutrition support - the first step when the patient can eat: food fortification (adding milk powder, oil, eggs to porridge or dal), extra snacks, small frequent meals, texture-modified diets, and oral nutritional supplements (sip feeds).
2. Enteral (tube) nutrition - when the gut works but oral intake is inadequate or unsafe (unconsciousness, dysphagia after stroke, head and neck cancer): feeds are given through a nasogastric or nasoduodenal/nasojejunal tube for short-term use, or a gastrostomy (PEG) or jejunostomy for long-term use, as bolus, intermittent or continuous feeds of standard, blenderised or special formulas.
3. Parenteral nutrition - when the gut cannot be used or cannot absorb enough (obstruction, ileus, short bowel, severe malabsorption): sterile solutions of dextrose, amino acids, lipid emulsion, electrolytes, vitamins and trace elements given into a peripheral vein (PPN, short-term, lower concentration) or a central vein (TPN, complete nutrition).', null, '[{"point": "Definition: providing nutrients (food, supplements, tube or intravenous feeds) to patients who cannot meet their needs by usual diet, to prevent or treat malnutrition", "marks": 1}, {"point": "Oral nutrition support: modified/ fortified diet, extra snacks, oral nutritional supplements (sip feeds), texture modification", "marks": 1.5}, {"point": "Enteral tube feeding: into the gut via nasogastric, nasoduodenal/ nasojejunal tube, or gastrostomy (PEG)/ jejunostomy; for functioning gut but inadequate oral intake", "marks": 1.5}, {"point": "Parenteral nutrition: intravenous nutrients (dextrose, amino acids, lipid, electrolytes, vitamins, trace elements) via peripheral (PPN) or central vein (TPN) when the gut cannot be used", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2018-part2', 3, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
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
  values ('ME', 'short_answer', 'Part II, question 3. What are the complications associated with enteral feeding? (5 marks)', '1. Mechanical: blocked tube (thick feeds, crushed medicines, poor flushing); tube displacement or misplacement into the airway; nasal, pharyngeal or oesophageal irritation and erosion; sinusitis; leakage, irritation or infection at a gastrostomy site.
2. Gastrointestinal: diarrhoea (fast infusion, hyperosmolar feed, contamination, antibiotics), nausea and vomiting, abdominal distension and cramps, high gastric residual volumes, constipation (low fibre, poor fluid).
3. Metabolic: refeeding syndrome in starved patients (falls in phosphate, potassium and magnesium), hyperglycaemia, dehydration or fluid overload, electrolyte imbalances, and drug-nutrient interactions (e.g. phenytoin, warfarin).
4. Infective and pulmonary: aspiration of feed causing aspiration pneumonia, and infection from contaminated feeds or equipment.
Prevention: check tube position before feeding, keep the head raised 30-45°, start slowly and build up, flush the tube regularly, prepare feeds hygienically, and monitor fluids, glucose and electrolytes.', null, '[{"point": "Mechanical: tube blockage, displacement/ misplacement (into lungs), nasal/ oesophageal erosion, sinusitis, tube site leakage/ infection", "marks": 1.5}, {"point": "Gastrointestinal: diarrhoea, nausea, vomiting, abdominal distension, cramps, high gastric residuals, constipation", "marks": 1.5}, {"point": "Metabolic: refeeding syndrome (low phosphate, potassium, magnesium), hyperglycaemia, dehydration/ fluid overload, electrolyte imbalance, drug-nutrient interactions", "marks": 1.5}, {"point": "Infective/ pulmonary: aspiration pneumonia, contaminated feeds (prevent by head elevation 30-45°, hygiene)", "marks": 0.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2018-part2', 4, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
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
  values ('ME', 'short_answer', 'Part II, question 4. Cheychey, a 34-year-old male, has been admitted in the medical ward with Chronic Kidney Disease. His renal function test reveals serum creatinine 4.0 mg/dL. He weighs about 50 kg and stands at 163 cm height. Calculate the following:

a) eGFR (3 marks)', 'a) Using the Cockcroft-Gault equation (body weight is given): eGFR (creatinine clearance) = (140 - age) x weight in kg / (72 x serum creatinine in mg/dL) = (140 - 34) x 50 / (72 x 4.0) = 5300 / 288 ≈ 18.4 mL/min (about 21 mL/min/1.73 m² when corrected for his body surface area of about 1.5 m²). Check with other equations: CKD-EPI 2021 gives about 19 mL/min/1.73 m² and MDRD about 17 mL/min/1.73 m² - all in the same range.', null, '[{"point": "a) Correct formula stated, e.g. Cockcroft-Gault: (140 - age) x weight (kg) / (72 x serum creatinine mg/dL) (x 0.85 for women)", "marks": 1}, {"point": "a) Working: (140 - 34) x 50 / (72 x 4.0) = 5300 / 288", "marks": 1}, {"point": "a) Answer: about 18 mL/min (CKD-EPI 2021 about 19, MDRD about 17 mL/min/1.73 m² also accepted)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2018-part2', 5, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'S4a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'S4a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S4a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 4. Cheychey, a 34-year-old male, has been admitted in the medical ward with Chronic Kidney Disease. His renal function test reveals serum creatinine 4.0 mg/dL. He weighs about 50 kg and stands at 163 cm height. Calculate the following:

b) Stage (2 marks)', 'b) An eGFR of about 18 mL/min falls in the 15-29 range, so Cheychey has CKD stage 4 (severely decreased kidney function) under the KDIGO classification (stage 1 ≥ 90, stage 2 60-89, stage 3a 45-59, stage 3b 30-44, stage 4 15-29, stage 5 < 15). At this stage he needs preparation for dialysis or transplant and a renal diet: protein about 0.6-0.8 g/kg with mostly high biological value protein, adequate energy, and control of sodium, potassium, phosphate and fluid as his results require.', null, '[{"point": "b) Stage 4 CKD (GFR 15-29 mL/min/1.73 m²)", "marks": 1}, {"point": "b) Meaning: severely decreased kidney function; prepare for renal replacement therapy; low-protein diet (0.6-0.8 g/kg), control sodium, potassium, phosphate", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2018-part2', 6, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'S4b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'S4b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S4b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 1: Infant and young child feeding
According to the World Health Organization (WHO), adequate nutrition during infancy is essential for lifelong health and wellbeing. Infants should be exclusively breastfed to achieve optimal growth, development and health. Thereafter, to meet their evolving nutritional requirements, infants should receive nutritionally adequate and safe complementary foods, while continuing to breastfeed. Virtually all mothers can breastfeed, provided they have accurate information, and the support of their family, the health care system and society at large.

1. What is this yellowish, sticky breast milk produced at the end of pregnancy recommended by WHO? Why is it important? (2.5 marks)', 'It is colostrum, the first milk, which WHO recommends giving by starting breastfeeding within one hour of birth (no prelacteal feeds). It is important because it is rich in antibodies (especially secretory IgA), white blood cells and other anti-infective factors, so it acts as the baby''s first immunisation against infections such as diarrhoea and pneumonia; it is high in protein, vitamin A and zinc; its mild laxative effect helps pass meconium and reduces neonatal jaundice; its growth factors help the gut mature and prevent allergy; and its small volume matches the newborn''s small stomach.', null, '[{"point": "Colostrum (first milk), given by early initiation of breastfeeding within 1 hour of birth", "marks": 1}, {"point": "Importance: rich in antibodies (secretory IgA), white cells and anti-infective factors - ''first immunisation''; high protein, vitamin A, zinc; laxative - passes meconium, reduces jaundice; growth factors mature the gut; small volume suits the newborn", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2018-case1', 1, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 1: Infant and young child feeding
According to the World Health Organization (WHO), adequate nutrition during infancy is essential for lifelong health and wellbeing. Infants should be exclusively breastfed to achieve optimal growth, development and health. Thereafter, to meet their evolving nutritional requirements, infants should receive nutritionally adequate and safe complementary foods, while continuing to breastfeed. Virtually all mothers can breastfeed, provided they have accurate information, and the support of their family, the health care system and society at large.

2. What is the importance of optimal infant and young child feeding? (5 marks)', 'Optimal infant and young child feeding (IYCF) means early initiation of breastfeeding within one hour of birth, exclusive breastfeeding for the first six months, then nutritionally adequate and safe complementary foods from six months, with continued breastfeeding up to two years or beyond, given responsively.
Importance: (1) Survival - it protects against diarrhoea, pneumonia and other infections and is one of the most effective ways to reduce infant and under-five deaths. (2) Growth - the first 1000 days are the window when stunting, wasting, underweight and micronutrient deficiencies (iron, vitamin A, iodine, zinc) are prevented; damage after this is largely irreversible. (3) Development - good nutrition supports brain growth, cognitive and motor development, school performance and later earning capacity. (4) Long-term health - breastfed and well-fed children have lower risk of overweight, obesity, type 2 diabetes and other NCDs later in life. (5) Mothers and families - breastfeeding protects the mother''s health, spaces births and saves money. (6) Society - healthier, more productive people, lower health costs and breaking the intergenerational cycle of malnutrition (as targeted in Bhutan''s maternal and child health programmes).', null, '[{"point": "Optimal IYCF practices (WHO): early initiation within 1 hour, exclusive breastfeeding for 6 months, adequate safe complementary foods from 6 months, continued breastfeeding to 2 years or beyond, responsive feeding", "marks": 1.5}, {"point": "Child survival: prevents infections (diarrhoea, pneumonia) and reduces infant and under-five deaths", "marks": 1.5}, {"point": "Growth and development: prevents stunting, wasting, underweight and micronutrient deficiencies; supports brain and cognitive development, school performance", "marks": 1}, {"point": "Long term and society: lower risk of overweight/ obesity and NCDs later; benefits for mothers; economic productivity and national development; breaks intergenerational malnutrition", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2018-case1', 2, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 1: Infant and young child feeding
According to the World Health Organization (WHO), adequate nutrition during infancy is essential for lifelong health and wellbeing. Infants should be exclusively breastfed to achieve optimal growth, development and health. Thereafter, to meet their evolving nutritional requirements, infants should receive nutritionally adequate and safe complementary foods, while continuing to breastfeed. Virtually all mothers can breastfeed, provided they have accurate information, and the support of their family, the health care system and society at large.

3. What are the benefits of breastfeeding for mothers? (2.5 marks)', 'Breastfeeding releases oxytocin, which contracts the uterus, reducing postpartum bleeding and helping it return to normal size; exclusive breastfeeding delays the return of ovulation (lactational amenorrhoea), which helps space births; it lowers the mother''s long-term risk of breast and ovarian cancer, type 2 diabetes and heart disease; it uses about 500 kcal a day and helps her lose pregnancy weight; it strengthens mother-baby bonding and may reduce postnatal depression; and it is free, always available at the right temperature and needs no preparation, saving the family money and time.', null, '[{"point": "Health benefits: oxytocin contracts the uterus - less postpartum bleeding, faster involution; lactational amenorrhoea - birth spacing; lower risk of breast and ovarian cancer, type 2 diabetes, CVD", "marks": 1.5}, {"point": "Other: helps return to pre-pregnancy weight; bonding and emotional wellbeing; convenient, free, always at the right temperature; saves family money", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2018-case1', 3, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 1: Infant and young child feeding
According to the World Health Organization (WHO), adequate nutrition during infancy is essential for lifelong health and wellbeing. Infants should be exclusively breastfed to achieve optimal growth, development and health. Thereafter, to meet their evolving nutritional requirements, infants should receive nutritionally adequate and safe complementary foods, while continuing to breastfeed. Virtually all mothers can breastfeed, provided they have accurate information, and the support of their family, the health care system and society at large.

4. When breast milk is no longer enough to meet the nutritional needs of the infant, complementary foods should be added to the diet of the child. What factors should be considered in the preparation of complementary feeding? What are the risks of poor complementary food? (5 marks)', 'Factors in preparing complementary foods:
- Timely: start at six months - not earlier (risk of infection, displacing breast milk) and not later (growth faltering).
- Adequate: enough energy, protein and micronutrients - iron, zinc, vitamin A, calcium; a diverse diet with at least five of the eight food groups, including animal-source foods (egg, meat, fish, milk), pulses, and vitamin-A-rich fruits and vegetables; thick consistency (porridge that stays on the spoon), adding a little oil or butter for energy.
- Frequency and amount by age: about 2-3 meals a day at 6-8 months, 3-4 meals at 9-23 months, plus 1-2 snacks, increasing the amount and texture (mashed, then finely chopped, then family foods).
- Safe: wash hands and utensils, use clean water, prepare fresh food, store safely, avoid feeding bottles.
- Responsive feeding, patience and encouragement; continue breastfeeding on demand; use local affordable foods (e.g. rice or maize porridge with egg, dal and mashed vegetables); avoid added salt, sugar, sweets and junk foods.
Risks of poor complementary feeding: introduced too early - more diarrhoea and infections, less breast milk; too late, too little or poor quality - growth faltering, stunting, wasting, underweight and micronutrient deficiencies such as iron-deficiency anaemia and vitamin A deficiency, delayed brain and motor development; unhygienic food - diarrhoea and infections, starting the malnutrition-infection cycle that increases the risk of death.', null, '[{"point": "Factors: timely (from 6 months, not before); adequate - energy, protein and micronutrients (iron, zinc, vitamin A), dietary diversity (at least 5 of 8 food groups, animal-source foods), thick consistency, correct amount and frequency for age (2-3 meals at 6-8 months, 3-4 at 9-23 months plus snacks)", "marks": 1.5}, {"point": "Safe and hygienic preparation and storage (clean hands, utensils, boiled water, fresh food, no bottles); responsive feeding; continue breastfeeding; local, affordable foods; no added salt/ sugar", "marks": 1.5}, {"point": "Risks of poor complementary food: too early - diarrhoea, less breast milk; too late/ poor quality - growth faltering, stunting, wasting, underweight, micronutrient deficiencies (iron-deficiency anaemia, vitamin A), poor brain development; contaminated - diarrhoea and infections; malnutrition-infection cycle, death", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2018-case1', 4, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 1: Infant and young child feeding
According to the World Health Organization (WHO), adequate nutrition during infancy is essential for lifelong health and wellbeing. Infants should be exclusively breastfed to achieve optimal growth, development and health. Thereafter, to meet their evolving nutritional requirements, infants should receive nutritionally adequate and safe complementary foods, while continuing to breastfeed. Virtually all mothers can breastfeed, provided they have accurate information, and the support of their family, the health care system and society at large.

5. Define malnutrition. Explain the three types of malnutrition. (5 marks)', 'Malnutrition (WHO) refers to deficiencies, excesses or imbalances in a person''s intake of energy and/or nutrients.
The three broad groups are:
1. Undernutrition - wasting (low weight-for-height), stunting (low height-for-age) and underweight (low weight-for-age), caused by inadequate food intake and/or repeated infections.
2. Micronutrient-related malnutrition - deficiency of important vitamins and minerals (e.g. iodine, vitamin A, iron, zinc, folate) or, less often, excess of them.
3. Overweight, obesity and diet-related noncommunicable diseases - excess body fat from energy intake above expenditure, and the related heart disease, stroke, type 2 diabetes and some cancers.
Several forms can exist together in one country, household or person (the double burden of malnutrition).', null, '[{"point": "Definition (WHO): deficiencies, excesses or imbalances in a person''s intake of energy and/ or nutrients", "marks": 2}, {"point": "Undernutrition: wasting, stunting, underweight", "marks": 1}, {"point": "Micronutrient-related malnutrition: deficiencies (iodine, vitamin A, iron) or excess of vitamins and minerals", "marks": 1}, {"point": "Overweight, obesity and diet-related noncommunicable diseases (heart disease, stroke, diabetes, some cancers)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2018-case1', 5, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'C1Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C1Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 1: Infant and young child feeding
According to the World Health Organization (WHO), adequate nutrition during infancy is essential for lifelong health and wellbeing. Infants should be exclusively breastfed to achieve optimal growth, development and health. Thereafter, to meet their evolving nutritional requirements, infants should receive nutritionally adequate and safe complementary foods, while continuing to breastfeed. Virtually all mothers can breastfeed, provided they have accurate information, and the support of their family, the health care system and society at large.

6. There are four broad sub-forms of undernutrition. List and explain each form of undernutrition. (5 marks)', '1. Wasting - low weight-for-height (below -2 SD of the WHO standard; severe below -3 SD, MUAC below 115 mm or bilateral oedema). It shows recent and severe weight loss because of acute food shortage and/or illness such as diarrhoea; a severely wasted child has a high risk of death but can recover with treatment.
2. Stunting - low height-for-age (below -2 SD). It results from chronic or recurrent undernutrition, usually linked to poor maternal health and nutrition, poor infant feeding and frequent infections in the first 1000 days; it keeps children from reaching their physical and cognitive potential.
3. Underweight - low weight-for-age (below -2 SD). An underweight child may be stunted, wasted or both, so it is a composite indicator.
4. Micronutrient deficiencies (hidden hunger) - inadequate intake of vitamins and minerals needed for growth and development: iodine (goitre, cretinism, poor brain development), vitamin A (night blindness, xerophthalmia, poor immunity) and iron (anaemia, poor cognition and work capacity), also zinc and folate.', null, '[{"point": "Wasting: low weight-for-height (< -2 SD); recent, severe weight loss from acute food shortage or illness (e.g. diarrhoea); high risk of death; SAM < -3 SD/ MUAC < 115 mm/ oedema", "marks": 1.25}, {"point": "Stunting: low height-for-age (< -2 SD); chronic or recurrent undernutrition from poor maternal nutrition, poor IYCF and infections; holds back physical and cognitive potential", "marks": 1.25}, {"point": "Underweight: low weight-for-age (< -2 SD); may be stunted, wasted or both", "marks": 1.25}, {"point": "Micronutrient deficiencies: lack of vitamins and minerals (iodine, vitamin A, iron, zinc) - goitre/ cretinism, night blindness, anaemia, poor immunity", "marks": 1.25}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2018-case1', 6, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'C1Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C1Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 2: Gallstones, gout and obesity
Mrs Dorji Choden, a 40-year-old office receptionist, is admitted in the surgical ward following a cholecystectomy procedure. Upon being assessed by the ER physician, she showed symptoms of epigastric pain in the right upper quadrant of her abdomen and hence was referred to a surgeon. She was diagnosed with cholelithiasis. Her usual food intake comprises high-fat food and she lacks physical activity. Her medical history states that she often gets headaches. According to her post-operation reports, her wounds show normal healing. However, she has been complaining about swelling and pain in the joints of her foot, particularly her big toe. After assessing her laboratory results, the cause of swelling is detected to be due to high uric acid (formation of urate crystals). She is bound for discharge. As her dietitian, investigate and plan her nutrition management accordingly.
Laboratory report: lipid profile - total cholesterol 350 mg/dL, triglyceride 300 mg/dL, LDL 180 mg/dL, HDL 30 mg/dL. BP 144/95 mmHg. Renal function test - urea 18 mg/dL, creatinine 1.0 mg/dL, sodium 148 mEq/L, chloride 112 mEq/L, uric acid 9 mg/dL.
Reminders: height 155 cm; weight 85 kg; physical activity = 30 (kcal/kg); BMI used for the ideal body weight (IBW) standard = 22. Round off protein, carbohydrate and fat to the nearest 5 g, calories to the nearest 50 kcal, and weight to the nearest whole kg.

1. Which organ is removed in the operation? What is the function of the organ? (2.5 marks)', 'The gallbladder is removed (cholecystectomy). It stores bile made by the liver and concentrates it 5-10 times by absorbing water. When fatty food enters the duodenum, cholecystokinin makes the gallbladder contract and release bile through the common bile duct; bile salts emulsify fat for digestion by lipase and help absorb fat and fat-soluble vitamins (A, D, E, K). Bile also excretes cholesterol and bilirubin. After removal, bile drips continuously from the liver into the intestine.', null, '[{"point": "Gallbladder (cholecystectomy)", "marks": 1}, {"point": "Function: stores and concentrates bile made by the liver; contracts (CCK stimulated by fat in the duodenum) to release bile into the duodenum to emulsify fats and help absorb fat and fat-soluble vitamins", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2018-case2', 1, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 2: Gallstones, gout and obesity
Mrs Dorji Choden, a 40-year-old office receptionist, is admitted in the surgical ward following a cholecystectomy procedure. Upon being assessed by the ER physician, she showed symptoms of epigastric pain in the right upper quadrant of her abdomen and hence was referred to a surgeon. She was diagnosed with cholelithiasis. Her usual food intake comprises high-fat food and she lacks physical activity. Her medical history states that she often gets headaches. According to her post-operation reports, her wounds show normal healing. However, she has been complaining about swelling and pain in the joints of her foot, particularly her big toe. After assessing her laboratory results, the cause of swelling is detected to be due to high uric acid (formation of urate crystals). She is bound for discharge. As her dietitian, investigate and plan her nutrition management accordingly.
Laboratory report: lipid profile - total cholesterol 350 mg/dL, triglyceride 300 mg/dL, LDL 180 mg/dL, HDL 30 mg/dL. BP 144/95 mmHg. Renal function test - urea 18 mg/dL, creatinine 1.0 mg/dL, sodium 148 mEq/L, chloride 112 mEq/L, uric acid 9 mg/dL.
Reminders: height 155 cm; weight 85 kg; physical activity = 30 (kcal/kg); BMI used for the ideal body weight (IBW) standard = 22. Round off protein, carbohydrate and fat to the nearest 5 g, calories to the nearest 50 kcal, and weight to the nearest whole kg.

2. What is cholelithiasis? List some of the causes of cholelithiasis. (2.5 marks)', 'Cholelithiasis is the formation or presence of stones (calculi) in the gallbladder - mostly cholesterol stones, also pigment (bilirubin) or mixed stones. Causes and risk factors: bile supersaturated with cholesterol with poor gallbladder emptying (stasis); female sex, age over 40, obesity, pregnancy and multiple pregnancies, oestrogen or contraceptive pills (the classic ''fat, female, forty, fertile''); a diet high in fat and refined carbohydrate and low in fibre; rapid weight loss or prolonged fasting; diabetes and high triglycerides; haemolytic disorders and cirrhosis (pigment stones); and family history.', null, '[{"point": "Definition: formation/ presence of stones (cholesterol, pigment or mixed) in the gallbladder", "marks": 1}, {"point": "Causes/ risk factors: bile supersaturated with cholesterol; female sex, age > 40, obesity, multiparity/ pregnancy, oestrogen/ contraceptive pills (''fat, female, forty, fertile''); high-fat, low-fibre diet; rapid weight loss/ fasting; gallbladder stasis; diabetes, dyslipidaemia; haemolysis (pigment stones), cirrhosis; family history", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2018-case2', 2, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 2: Gallstones, gout and obesity
Mrs Dorji Choden, a 40-year-old office receptionist, is admitted in the surgical ward following a cholecystectomy procedure. Upon being assessed by the ER physician, she showed symptoms of epigastric pain in the right upper quadrant of her abdomen and hence was referred to a surgeon. She was diagnosed with cholelithiasis. Her usual food intake comprises high-fat food and she lacks physical activity. Her medical history states that she often gets headaches. According to her post-operation reports, her wounds show normal healing. However, she has been complaining about swelling and pain in the joints of her foot, particularly her big toe. After assessing her laboratory results, the cause of swelling is detected to be due to high uric acid (formation of urate crystals). She is bound for discharge. As her dietitian, investigate and plan her nutrition management accordingly.
Laboratory report: lipid profile - total cholesterol 350 mg/dL, triglyceride 300 mg/dL, LDL 180 mg/dL, HDL 30 mg/dL. BP 144/95 mmHg. Renal function test - urea 18 mg/dL, creatinine 1.0 mg/dL, sodium 148 mEq/L, chloride 112 mEq/L, uric acid 9 mg/dL.
Reminders: height 155 cm; weight 85 kg; physical activity = 30 (kcal/kg); BMI used for the ideal body weight (IBW) standard = 22. Round off protein, carbohydrate and fat to the nearest 5 g, calories to the nearest 50 kcal, and weight to the nearest whole kg.

3. What are the underlying complications? (2.5 marks)', 'Mrs Dorji Choden has: (1) obesity - BMI 35.4 kg/m² (obese class II), with a sedentary lifestyle and a high-fat diet; (2) mixed dyslipidaemia - total cholesterol 350 mg/dL (desirable < 200), triglycerides 300 mg/dL (< 150), LDL 180 mg/dL (< 100-130) and low HDL 30 mg/dL (women > 50), increasing the risk of atherosclerosis, heart attack and stroke; (3) hypertension - 144/95 mmHg (stage 1 by JNC 7 or WHO; stage 2 by ACC/AHA 2017), which may explain her frequent headaches; (4) hyperuricaemia (9 mg/dL; normal for women about 2.4-6.0) with gout; (5) mildly raised sodium (148 mEq/L) and chloride (112 mEq/L), suggesting low fluid intake/ dehydration (and a high-salt diet should be reviewed). Together these features (central obesity, high triglycerides, low HDL, high BP) suggest metabolic syndrome and a high cardiovascular risk. Urea and creatinine are normal.', null, '[{"point": "Obesity (BMI 35.4, class II) with sedentary lifestyle and high-fat diet", "marks": 0.5}, {"point": "Dyslipidaemia: high total cholesterol 350, TG 300, LDL 180 mg/dL, low HDL 30 mg/dL - atherosclerosis/ CVD risk", "marks": 0.75}, {"point": "Hypertension (144/95 mmHg) - possibly the cause of her headaches", "marks": 0.5}, {"point": "Hyperuricaemia (9 mg/dL) with gout; mild hypernatraemia (148) and hyperchloraemia (112) - dehydration/ high salt; together metabolic syndrome risk; kidney function normal", "marks": 0.75}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2018-case2', 3, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 2: Gallstones, gout and obesity
Mrs Dorji Choden, a 40-year-old office receptionist, is admitted in the surgical ward following a cholecystectomy procedure. Upon being assessed by the ER physician, she showed symptoms of epigastric pain in the right upper quadrant of her abdomen and hence was referred to a surgeon. She was diagnosed with cholelithiasis. Her usual food intake comprises high-fat food and she lacks physical activity. Her medical history states that she often gets headaches. According to her post-operation reports, her wounds show normal healing. However, she has been complaining about swelling and pain in the joints of her foot, particularly her big toe. After assessing her laboratory results, the cause of swelling is detected to be due to high uric acid (formation of urate crystals). She is bound for discharge. As her dietitian, investigate and plan her nutrition management accordingly.
Laboratory report: lipid profile - total cholesterol 350 mg/dL, triglyceride 300 mg/dL, LDL 180 mg/dL, HDL 30 mg/dL. BP 144/95 mmHg. Renal function test - urea 18 mg/dL, creatinine 1.0 mg/dL, sodium 148 mEq/L, chloride 112 mEq/L, uric acid 9 mg/dL.
Reminders: height 155 cm; weight 85 kg; physical activity = 30 (kcal/kg); BMI used for the ideal body weight (IBW) standard = 22. Round off protein, carbohydrate and fat to the nearest 5 g, calories to the nearest 50 kcal, and weight to the nearest whole kg.

4. What is the disease condition for swelling and pain in the joints (accumulation of urate crystals)? What type of diet is recommended for this particular condition? List the foods allowed and not allowed. (5 marks)', 'The condition is gout (gouty arthritis) - inflammation caused by deposits of monosodium urate crystals in joints because of hyperuricaemia; when it affects the big toe it is called podagra.
Recommended diet: a low-purine diet combined with gradual weight loss (avoid crash diets and fasting, which raise uric acid), plenty of fluids (2-3 litres of water a day to help excrete uric acid), no alcohol, and limited sugar-sweetened drinks and fructose. A low-fat, high-fibre pattern also suits her lipids and recent cholecystectomy.
Foods allowed: low-fat milk, curd and cheese (dairy protein lowers uric acid), eggs, cereals and bread (preferably whole grain such as red rice), most vegetables and fruits including cherries and vitamin-C-rich fruits (oranges, guava, amla), moderate amounts of pulses and vegetables even those with more purine (spinach, mushrooms, peas - plant purines do not raise gout risk much), nuts and vegetable oils in moderation, water, and coffee/tea in moderation.
Foods not allowed or strictly limited: organ meats (liver, kidney, brain, tripe), red meat (beef, pork, mutton) and meat extracts, broths and gravies, dried meat (sikam, shakam) in large amounts, some fish and seafood (sardines, anchovies, mackerel, prawns, shellfish), yeast extracts, alcohol - especially beer, spirits and ara - and sugary soft drinks and juices high in fructose; also avoid fried and fatty foods.', null, '[{"point": "Gout (gouty arthritis; podagra when the big toe is affected) due to hyperuricaemia and monosodium urate crystals", "marks": 1}, {"point": "Diet: low-purine diet with gradual weight loss, plenty of fluids (2-3 L/day), no alcohol, limit fructose/ sugary drinks; not crash dieting", "marks": 1}, {"point": "Foods allowed: low-fat milk and curd, eggs, cereals (rice, wheat, bread), most vegetables and fruits (cherries, citrus/ vitamin C), plant oils in moderation, water, moderate pulses and vegetables even if higher purine", "marks": 1.5}, {"point": "Foods not allowed/ limited: organ meats (liver, kidney, brain), red meat and meat extracts/ gravies, some seafood (sardines, anchovies, shellfish, mackerel), yeast extracts, alcohol especially beer and spirits (ara), sugary drinks and high-fructose foods; limit fatty fried foods (also for gallbladder and lipids)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2018-case2', 4, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 2: Gallstones, gout and obesity
Mrs Dorji Choden, a 40-year-old office receptionist, is admitted in the surgical ward following a cholecystectomy procedure. Upon being assessed by the ER physician, she showed symptoms of epigastric pain in the right upper quadrant of her abdomen and hence was referred to a surgeon. She was diagnosed with cholelithiasis. Her usual food intake comprises high-fat food and she lacks physical activity. Her medical history states that she often gets headaches. According to her post-operation reports, her wounds show normal healing. However, she has been complaining about swelling and pain in the joints of her foot, particularly her big toe. After assessing her laboratory results, the cause of swelling is detected to be due to high uric acid (formation of urate crystals). She is bound for discharge. As her dietitian, investigate and plan her nutrition management accordingly.
Laboratory report: lipid profile - total cholesterol 350 mg/dL, triglyceride 300 mg/dL, LDL 180 mg/dL, HDL 30 mg/dL. BP 144/95 mmHg. Renal function test - urea 18 mg/dL, creatinine 1.0 mg/dL, sodium 148 mEq/L, chloride 112 mEq/L, uric acid 9 mg/dL.
Reminders: height 155 cm; weight 85 kg; physical activity = 30 (kcal/kg); BMI used for the ideal body weight (IBW) standard = 22. Round off protein, carbohydrate and fat to the nearest 5 g, calories to the nearest 50 kcal, and weight to the nearest whole kg.

5. Calculate the following: (i) BMI and classification (use the WHO cut-off as the marker for BMI); (ii) ideal body weight; (iii) total energy requirement (subtract 500 kcal); (iv) % distribution into CPF (carbohydrate, protein, fat) and translation into grams; (v) how much weight Mrs Dorji needs to lose to reach her ideal body weight; (vi) how much weight she should lose every month to achieve her target in a healthy manner. (5 marks)', '(i) BMI = weight / height² = 85 / (1.55 x 1.55) = 85 / 2.4025 = 35.4 kg/m². WHO classification: obese class II (35.0-39.9 kg/m²).
(ii) Ideal body weight (BMI 22) = 22 x 2.4025 = 52.9 kg ≈ 53 kg.
(iii) Total energy requirement = IBW x activity factor = 53 x 30 = 1590 kcal ≈ 1600 kcal. Subtracting 500 kcal for weight loss: 1600 - 500 = 1100 kcal/day.
(iv) Distribution (carbohydrate 60% : protein 15% : fat 25%):
- Carbohydrate: 60% of 1100 = 660 kcal ÷ 4 = 165 g
- Protein: 15% of 1100 = 165 kcal ÷ 4 = 41 g ≈ 40 g (about 0.75 g/kg IBW - suitable with gout)
- Fat: 25% of 1100 = 275 kcal ÷ 9 = 30.6 g ≈ 30 g (low fat after cholecystectomy and for her lipids)
(v) Weight to lose = 85 - 53 = 32 kg.
(vi) A healthy rate is 0.5-1 kg per week. A 500 kcal/day deficit = 3500 kcal/week ≈ 0.5 kg/week, so about 2 kg per month (not more than about 4 kg per month). At 2 kg/month she would reach her IBW in about 16 months; a first goal of 5-10% loss (4-8 kg) in 3-6 months already improves BP, lipids and uric acid.', null, '[{"point": "(i) BMI = 85 / (1.55)² = 85 / 2.40 = 35.4 kg/m² - obese class II (WHO 35.0-39.9)", "marks": 1}, {"point": "(ii) IBW = 22 x (1.55)² = 52.9 ≈ 53 kg", "marks": 0.5}, {"point": "(iii) TER = 53 x 30 = 1590 ≈ 1600 kcal; minus 500 = 1100 kcal/day", "marks": 1}, {"point": "(iv) e.g. carbohydrate 60% = 660 kcal ÷ 4 = 165 g; protein 15% = 165 kcal ÷ 4 ≈ 40 g; fat 25% = 275 kcal ÷ 9 ≈ 30 g (other sensible splits, e.g. 55:20:25, accepted with correct working)", "marks": 1.5}, {"point": "(v) 85 - 53 = 32 kg to lose", "marks": 0.5}, {"point": "(vi) About 2 kg per month (0.5 kg/week from a 500 kcal/day deficit; up to 1 kg/week = 4 kg/month is the safe maximum)", "marks": 0.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2018-case2', 5, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'C2Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C2Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 2: Gallstones, gout and obesity
Mrs Dorji Choden, a 40-year-old office receptionist, is admitted in the surgical ward following a cholecystectomy procedure. Upon being assessed by the ER physician, she showed symptoms of epigastric pain in the right upper quadrant of her abdomen and hence was referred to a surgeon. She was diagnosed with cholelithiasis. Her usual food intake comprises high-fat food and she lacks physical activity. Her medical history states that she often gets headaches. According to her post-operation reports, her wounds show normal healing. However, she has been complaining about swelling and pain in the joints of her foot, particularly her big toe. After assessing her laboratory results, the cause of swelling is detected to be due to high uric acid (formation of urate crystals). She is bound for discharge. As her dietitian, investigate and plan her nutrition management accordingly.
Laboratory report: lipid profile - total cholesterol 350 mg/dL, triglyceride 300 mg/dL, LDL 180 mg/dL, HDL 30 mg/dL. BP 144/95 mmHg. Renal function test - urea 18 mg/dL, creatinine 1.0 mg/dL, sodium 148 mEq/L, chloride 112 mEq/L, uric acid 9 mg/dL.
Reminders: height 155 cm; weight 85 kg; physical activity = 30 (kcal/kg); BMI used for the ideal body weight (IBW) standard = 22. Round off protein, carbohydrate and fat to the nearest 5 g, calories to the nearest 50 kcal, and weight to the nearest whole kg.

6. What would be her diet prescription upon discharge? (2.5 marks)', 'A 1100 kcal, low-fat (30 g; saturated fat under 7% of energy, cholesterol under 200 mg/day, no trans fat), low-purine, moderate-protein (40 g), sodium-restricted (under 2 g sodium, about 5 g salt) and high-fibre (25-30 g) diet with 165 g carbohydrate mainly from complex, whole-grain sources, fluids 2.5-3 litres a day, given as 5-6 small meals, with no alcohol - i.e. a low-calorie, low-fat, low-purine, low-salt (DASH-type) diet for weight reduction, dyslipidaemia, hypertension and gout after cholecystectomy.', null, '[{"point": "Energy and macronutrients: about 1100 kcal; carbohydrate 165 g, protein 40 g, fat 30 g", "marks": 1}, {"point": "Modifications: low fat (post-cholecystectomy), low saturated fat (< 7% energy) and cholesterol (< 200 mg), no trans fat; low purine; sodium-restricted (< 2 g sodium/ 5 g salt); high fibre (25-30 g); fluids 2.5-3 L; small frequent meals, no alcohol", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2018-case2', 6, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'C2Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C2Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 2: Gallstones, gout and obesity
Mrs Dorji Choden, a 40-year-old office receptionist, is admitted in the surgical ward following a cholecystectomy procedure. Upon being assessed by the ER physician, she showed symptoms of epigastric pain in the right upper quadrant of her abdomen and hence was referred to a surgeon. She was diagnosed with cholelithiasis. Her usual food intake comprises high-fat food and she lacks physical activity. Her medical history states that she often gets headaches. According to her post-operation reports, her wounds show normal healing. However, she has been complaining about swelling and pain in the joints of her foot, particularly her big toe. After assessing her laboratory results, the cause of swelling is detected to be due to high uric acid (formation of urate crystals). She is bound for discharge. As her dietitian, investigate and plan her nutrition management accordingly.
Laboratory report: lipid profile - total cholesterol 350 mg/dL, triglyceride 300 mg/dL, LDL 180 mg/dL, HDL 30 mg/dL. BP 144/95 mmHg. Renal function test - urea 18 mg/dL, creatinine 1.0 mg/dL, sodium 148 mEq/L, chloride 112 mEq/L, uric acid 9 mg/dL.
Reminders: height 155 cm; weight 85 kg; physical activity = 30 (kcal/kg); BMI used for the ideal body weight (IBW) standard = 22. Round off protein, carbohydrate and fat to the nearest 5 g, calories to the nearest 50 kcal, and weight to the nearest whole kg.

7. As her dietitian, what would be your dietary recommendation that she can follow after being discharged from the hospital? (Consider her diagnosis and other underlying complications as well.) (5 marks)', '1. Weight reduction: follow the 1100 kcal plan with measured portions and three meals plus 2-3 small snacks at regular times; avoid skipping meals, crash diets and fasting (they can trigger gout and gallstone-like symptoms); increase physical activity gradually (e.g. brisk walking 30 minutes, 5 days a week) once her wound has healed, and reduce sitting time at work.
2. After cholecystectomy: eat small, frequent, low-fat meals; reintroduce fat slowly; avoid fried foods, fatty pork and beef, butter, cream, rich cheese dishes and bakery products; increase fibre gradually, which also helps bile-acid-related loose stools.
3. Dyslipidaemia: cut saturated and trans fats and cholesterol (organ meats, ghee, butter, fatty meat, fried snacks, biscuits), use small amounts of vegetable oil (mustard, sunflower), eat more soluble fibre (oats, barley, pulses, fruits, vegetables) and whole grains such as red rice and buckwheat, and avoid sugar, sweets and sugary drinks to lower triglycerides.
4. Gout: choose low-purine protein - low-fat milk and curd, eggs, pulses in moderate amounts; avoid organ meats, large amounts of red meat and dried meat, some seafood, meat soups and gravies; no alcohol (beer, ara); drink 2-3 litres of water a day; cherries and vitamin-C-rich fruits are helpful.
5. Hypertension: follow the DASH pattern with less than 5 g salt a day - less salt in tea (suja) and curries, no pickles, instant noodles, chips or salted dried meat; plenty of potassium-rich vegetables and fruits.
Follow-up: keep a food and activity diary, weigh weekly, and review weight, BP, lipids and uric acid with the dietitian and doctor every 1-3 months; take prescribed medicines.', null, '[{"point": "Weight reduction: 1100 kcal plan, portion control, regular meals, avoid crash diets; physical activity gradually to 150 min/week (walking)", "marks": 1}, {"point": "After cholecystectomy: small frequent low-fat meals, reintroduce fat gradually, avoid fried and fatty foods (pork fat, butter, cheese-rich datshi), increase fibre slowly to manage bile-acid diarrhoea", "marks": 1}, {"point": "Dyslipidaemia: limit saturated/ trans fat and cholesterol (organ meats, butter, ghee, fatty meat, bakery), use small amounts of vegetable oil, more soluble fibre (oats, pulses, fruits, vegetables), whole grains, avoid sugar and refined carbohydrates to lower TG", "marks": 1}, {"point": "Gout: low-purine choices, avoid organ meats, red meat, some seafood, alcohol (beer, ara), sugary drinks; low-fat dairy and eggs as protein; 2-3 L water", "marks": 1}, {"point": "Hypertension and sodium: DASH diet, less than 5 g salt (less suja, pickles, processed food, dried salted meat), potassium-rich vegetables and fruits; follow-up, food diary, monitoring weight, BP, lipids, uric acid", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2018-case2', 7, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'C2Q7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C2Q7' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which dietary advice is MOST appropriate for a person with simple constipation?', null, 'More fibre (whole grains, pulses, fruits, vegetables) with enough fluid and activity softens and bulks the stool.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Avoid fruits and vegetables', false, 1), ('B', 'Restrict fluids to 1 litre a day', false, 2), ('C', 'Increase dietary fibre gradually together with plenty of fluids', true, 3), ('D', 'Follow a low-residue diet', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Bulimia nervosa is BEST described as', null, 'Bulimia: binge eating with compensatory purging; weight is often near normal (refusal to keep a normal weight is anorexia nervosa).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Recurrent binge eating followed by compensatory behaviours such as self-induced vomiting or laxative misuse', true, 1), ('B', 'Avoidance of foods because of their colour or texture without concern about body shape', false, 2), ('C', 'Persistent refusal to maintain a minimally normal body weight with amenorrhoea', false, 3), ('D', 'Eating non-food substances such as soil or chalk', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Vitamin B12 (cobalamin) occurs naturally in which group of foods?', null, 'B12 is made by microorganisms and found naturally only in animal foods; strict vegetarians need fortified foods or supplements.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Whole-grain cereals', false, 1), ('B', 'Foods of animal origin such as meat, eggs and milk', true, 2), ('C', 'Fresh fruits', false, 3), ('D', 'Green leafy vegetables', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a low-protein diet for chronic kidney disease, a large share of the protein is given as high biological value (HBV) protein because HBV protein', null, 'HBV protein (egg, milk, meat, fish) provides essential amino acids efficiently, so the restricted protein still maintains body protein while urea production stays low.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Contains no phosphorus or potassium', false, 1), ('B', 'Supplies all essential amino acids, so needs are met with less total protein and less nitrogen waste', true, 2), ('C', 'Is absorbed more slowly than plant protein', false, 3), ('D', 'Is lower in energy than plant protein', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which food-borne pathogen is of special concern in refrigerated ready-to-eat foods because it can multiply at refrigeration temperatures?', null, 'Listeria is psychrotrophic and grows slowly even at about 4 °C; the others need warmer temperatures to multiply.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Listeria monocytogenes', true, 1), ('B', 'Clostridium perfringens', false, 2), ('C', 'Staphylococcus aureus', false, 3), ('D', 'Bacillus cereus', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which patient generally needs a protein-restricted diet (about 0.6-0.8 g protein/kg/day)?', null, 'Protein is limited in non-dialysis advanced CKD; dialysis, cirrhosis (ESPEN 2019) and burns all need normal or high protein.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'N6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'An adult with liver cirrhosis', false, 1), ('B', 'An adult on maintenance haemodialysis', false, 2), ('C', 'An adult with 40% burns', false, 3), ('D', 'An adult with stage 4 chronic kidney disease not on dialysis', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N6';
commit;

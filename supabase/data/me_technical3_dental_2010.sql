-- ME Paper III (Technical, Dental Surgery): BCSE 2010, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'dental-surgery', 'Dental Surgery' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'dental-surgery') is null then raise exception 'unknown specialisation dental-surgery'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Dental wax pattern should be invested as soon as possible because of danger of', null, 'Wax has a high coefficient of thermal expansion and stresses are locked in while it is shaped; on standing these stresses relax and the pattern distorts, so it is invested at once.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Dentistry", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Continued expansion of wax', false, 1), ('B', 'Drying of wax pattern', false, 2), ('C', 'Distortion due to relaxation of internal stresses', true, 3), ('D', 'Reduction in flow of wax', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Of the following the most common complication after surgical removal of mandibular tooth is', null, 'Loss or breakdown of the blood clot (dry socket, alveolar osteitis) is the commonest complication after extraction, especially of mandibular molars.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Dentistry", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Difficulty in swallowing', false, 1), ('B', 'Paraesthesia of lingual nerve', false, 2), ('C', 'Loss of blood clot', true, 3), ('D', 'Post operative haemorrhage', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Classification of bony defects that is most helpful in determining the likelihood of repair after periodontal treatment is based on', null, 'Goldman and Cohen classified intrabony defects by the number of remaining bony walls (one, two, three); three-walled defects have the best chance of regeneration.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Dentistry", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Distance between the facial – lingual walls', false, 1), ('B', 'Distance from the crest of defect to cemento-enamel junction (CEJ)', false, 2), ('C', 'Depth of bone defect', false, 3), ('D', 'Number of bone walls involved', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A major criterion to differentiate between true Class III and pseudo Class III malocclusion', null, 'In pseudo Class III the patient can bring the incisors edge to edge in centric relation and the mandible shifts forward on closure because of an incisal interference; a true skeletal Class III shows no such shift.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Dentistry", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Presence of bilateral cross bite', false, 1), ('B', 'Forward shift of the mandible during closure', true, 2), ('C', 'Occlusal relationship between upper and lower molars', false, 3), ('D', 'Degree of anterior cross bite', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Glass ionomer cement is composed of', null, 'Glass ionomer cement is a fluoro-aluminosilicate glass powder mixed with a polyalkenoic (polyacrylic, polycarboxylic) acid liquid.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Dentistry", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Zinc oxide powder and polycarboxylic liquid', false, 1), ('B', 'Aluminosilicate powder and polycarboxylic liquid', true, 2), ('C', 'Aluminosilicate powder and phosphoric acid', false, 3), ('D', 'Zinc oxide powder and phosphoric acid liquid', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Rapid onset of inhalational general anaesthesia depends on', null, 'Speed of induction depends on the inspired concentration (partial pressure), the agent''s blood/ gas solubility (low solubility = fast), alveolar ventilation, cardiac output and cerebral blood flow.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Dentistry", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'All of the above', true, 1), ('B', 'Partial pressure of general anaesthesia', false, 2), ('C', 'Cerebral blood flow', false, 3), ('D', 'Blood solubility', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Dilantin hyperplasia is treated with', null, 'Phenytoin (Dilantin)-induced gingival overgrowth is removed by gingivectomy (with gingivoplasty to recontour), plus plaque control and, where possible, a change of drug.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Dentistry", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Gingivoplasty', false, 1), ('B', 'Curettage', false, 2), ('C', 'Apically repositioned flap', false, 3), ('D', 'Gingivectomy', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A child who had a congenital defect of cleft lip and cleft palate is most likely to suffer from which kind of malocclusion', null, 'Clefts and their surgical repair restrict maxillary growth; the narrow, collapsed maxillary arch gives posterior cross bites (often bilateral) and a tendency to Class III.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Dentistry", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A collapsed anterior mandibular arch', false, 1), ('B', 'Bilateral posterior cross bite', true, 2), ('C', 'Protrusion and spacing of maxillary anterior teeth', false, 3), ('D', 'Class II Division 1 malocclusion', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A reliable guide for positioning maxillary anterior teeth in complete denture is', null, 'The incisive papilla is a stable landmark: the labial surfaces of the maxillary central incisors are usually placed about 8-10 mm in front of its centre.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Dentistry", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Fovea palatinae', false, 1), ('B', 'Rugae', false, 2), ('C', 'Maxillary ridge', false, 3), ('D', 'Incisive papillae', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following respiratory conditions is most alarming during patient sedation in dental clinic?', null, 'Apnoea - cessation of breathing - is the most dangerous sign during sedation and needs immediate airway support and oxygen.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Dentistry", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Tachypnea', false, 1), ('B', 'Hyperpnea', false, 2), ('C', 'Dyspnea', false, 3), ('D', 'Apnea', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The most common organism causing infective endocarditis following dental manipulation is', null, 'Viridans group streptococci from the mouth enter the blood during dental procedures and are the classic cause of endocarditis of dental origin.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Dentistry", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Viridans streptococci', true, 1), ('B', 'Group A streptococci', false, 2), ('C', 'Gram-negative rod', false, 3), ('D', 'Staph. aureus', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The major reason for replacement of prematurely lost maxillary primary incisors via a fixed or removable appliance in primary dentition is', null, 'After primary incisors are lost early, the arch length of the anterior segment is rarely lost once the primary canines have erupted, so replacement is mainly for speech, appearance and the child''s confidence.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Dentistry", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Form and function', false, 1), ('B', 'Arch perimeter requirements in the transitional dentition', false, 2), ('C', 'Speech, aesthetics and psychological reasons', true, 3), ('D', 'Incising and mastication', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The predominant bacterial species associated with localized juvenile periodontitis is:', null, 'Localised juvenile (now localised aggressive, Stage III/IV Grade C molar-incisor pattern) periodontitis is strongly associated with Actinobacillus (Aggregatibacter) actinomycetemcomitans.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Dentistry", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Fusobacterium nucleatum', false, 1), ('B', 'Eubacterium species', false, 2), ('C', 'Actinobacillus actinomycetemcomitans (now Aggregatibacter actinomycetemcomitans)', true, 3), ('D', 'Eikenella corrodens', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'An incipient carious lesion on an interproximal surface is usually located', null, 'Plaque collects just below the contact point, so the earliest proximal caries starts gingival to the contact area.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Dentistry", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Lingual to the contact point', false, 1), ('B', 'Facial to the contact point', false, 2), ('C', 'At the contact point', false, 3), ('D', 'Gingival to the contact point', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The most common cause of endodontic failure is', null, 'In Ingle''s classic study incomplete obturation (poor seal, leakage) caused more than half of endodontic failures.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Dentistry", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Broken instruments', false, 1), ('B', 'Incomplete obturation', true, 2), ('C', 'Overfilled canal', false, 3), ('D', 'None of the above', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is a soft tissue cyst which does not produce radiographic changes?', null, 'The nasolabial (naso-alveolar) cyst lies in the soft tissue of the upper lip below the ala of the nose and usually causes no bony radiographic change.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Dentistry", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Palatine cyst', false, 1), ('B', 'Mid alveolar cyst', false, 2), ('C', 'Nasopalatine cyst', false, 3), ('D', 'Nasolabial cyst', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is a nonsteroidal anti-inflammatory agent with a tendency to produce a blood dyscrasia?', null, 'Indomethacin can cause blood dyscrasias (agranulocytosis, aplastic anaemia, thrombocytopenia); acetaminophen is not an NSAID in the strict sense.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Dentistry", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Indomethacin', true, 1), ('B', 'Ibuprofen', false, 2), ('C', 'Ketorolac', false, 3), ('D', 'Acetaminophen', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The proximal portion of a Class II cavity preparation in a primary molar extends rather deep gingivally. A satisfactory gingival seat may not be obtained because of which of the following?', null, 'Primary molars have a marked cervical constriction, so a deep proximal box quickly narrows and a proper gingival seat cannot be formed.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Dentistry", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The primary teeth have a marked cervical constriction', true, 1), ('B', 'The facial-lingual surface of primary first molar converge occlusally', false, 2), ('C', 'The enamel rods in the gingival third of the primary first molar extend occlusally', false, 3), ('D', 'The proximal contact of primary molar is broad and flat', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Generally, in majority of children the sequence of eruption of permanent teeth in mandible is', null, 'In the mandible the usual sequence is first molar, central incisor, lateral incisor, canine, first premolar, second premolar, second molar, third molar (6-1-2-3-4-5-7-8).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Dentistry", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1-6-2-3-5-4-7-8', false, 1), ('B', '6-1-2-3-4-5-7-8', true, 2), ('C', '6-1-2-4-5-3-7-8', false, 3), ('D', '6-1-2-4-3-5-7-8', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The “V” principle of growth is best illustrated by the', null, 'Enlow''s V principle: many facial bones grow in a V shape, adding bone on the inner side and removing it from the outer side so that the V moves towards its wide end - best shown by the mandibular ramus/ condyle.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Dentistry", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Spheno- occipital synchondrosis', false, 1), ('B', 'Mandibular symphysis', false, 2), ('C', 'Ramus of mandible', true, 3), ('D', 'Nasal septum', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'What are the signs and symptoms of anaphylaxis?', 'Anaphylaxis is a severe, life-threatening, generalised allergic (IgE-mediated) or non-allergic hypersensitivity reaction that begins suddenly - usually within minutes - after exposure to a trigger such as penicillin, NSAIDs, latex, chlorhexidine, foods or insect stings.
Symptoms (what the patient feels): a sense of impending doom, anxiety, itching, warmth, tingling of the lips or tongue, tightness in the throat or chest, difficulty breathing or swallowing, dizziness or faintness, nausea and abdominal cramps.
Signs (what the dentist sees):
1. Skin and mucosa (in most cases): flushing, urticaria (wheals), angio-oedema of the lips, tongue, eyelids and face.
2. Airway: hoarse voice, stridor, swelling of the tongue and throat.
3. Breathing: wheeze, bronchospasm, rapid laboured breathing, cyanosis, falling oxygen saturation.
4. Circulation: hypotension, rapid weak pulse, pallor, clammy skin, collapse, loss of consciousness, cardiac arrest.
5. Gastrointestinal: vomiting, diarrhoea.
Anaphylaxis is recognised by sudden airway, breathing or circulation problems, usually with skin changes; the dentist stops the procedure, calls for help, lays the patient flat (or sitting if breathing is difficult), gives adrenaline 0.5 mg (0.5 ml of 1:1000) intramuscularly into the outer thigh (repeat after 5 minutes if needed) and oxygen, and starts CPR if required.', null, '[{"point": "Sudden onset within minutes of exposure (drug e.g. penicillin, latex, local anaesthetic rarely, food, sting); feeling of doom, anxiety", "marks": 1}, {"point": "Skin/ mucosa: flushing, itching, urticaria (hives), angio-oedema of lips, tongue, eyelids, throat", "marks": 1}, {"point": "Airway/ breathing: hoarseness, stridor, throat tightness, wheeze, bronchospasm, dyspnoea, cyanosis", "marks": 1}, {"point": "Circulation: hypotension, tachycardia (weak pulse), pallor, dizziness, collapse, loss of consciousness, cardiac arrest", "marks": 1}, {"point": "GI: nausea, vomiting, abdominal cramps, diarrhoea; (management note - adrenaline 0.5 mg IM 1:1000 adult)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Dentistry", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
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
  values ('ME', 'short_answer', 'What is the role of a lactating mother''s oral hygiene in the development of early childhood caries?', 'Early childhood caries (ECC) is caries of one or more primary tooth surfaces in a child under six years of age. It is a bacterial, diet-related disease, and the mother''s oral health plays a central role:
1. Transmission of cariogenic bacteria: infants are born without mutans streptococci; they acquire them mainly from their mothers (vertical transmission) through saliva, mostly during the ''window of infectivity'' (about 19-31 months, and earlier as teeth erupt). A mother with poor oral hygiene, active untreated caries and high salivary levels of mutans streptococci passes on more bacteria and earlier, so her child develops caries earlier and more severely.
2. Saliva-sharing habits: tasting the baby''s food, sharing spoons and cups, cleaning a dropped pacifier in her own mouth, pre-chewing food and kissing on the mouth carry bacteria to the child.
3. Behaviour and knowledge: a mother who neglects her own oral hygiene is less likely to clean her baby''s gums and teeth, and more likely to allow prolonged night-time or on-demand bottle or breast feeding and sugary snacks, which together with the bacteria produce ECC.
Prevention: during pregnancy and lactation the mother should brush twice daily with fluoride toothpaste, floss, limit sugar, have her own caries treated, and may use xylitol gum or chlorhexidine to lower her bacterial levels; avoid sharing saliva with the child; wipe the baby''s gums after feeds and brush the child''s teeth with a smear of fluoride toothpaste from the first tooth; avoid putting the child to sleep with a bottle; take the child for a dental visit by the first birthday.', null, '[{"point": "ECC: caries in a child under 6 years (any decayed, missing or filled primary tooth surface); infectious, transmissible, diet-dependent", "marks": 1}, {"point": "Vertical transmission: mother is the main source of mutans streptococci; high maternal levels (poor oral hygiene, untreated caries) -> earlier and heavier colonisation of the infant (window of infectivity about 19-31 months)", "marks": 1.5}, {"point": "Routes: saliva sharing - tasting food, sharing spoons, cleaning the pacifier in her mouth, kissing on the mouth", "marks": 1}, {"point": "Mother''s habits model the child''s: night-time bottle/ on-demand breastfeeding with sugar, no cleaning of infant''s gums/ teeth; prevention - mother''s oral hygiene, fluoride toothpaste, treatment of her caries, xylitol/ chlorhexidine, no saliva sharing, cleaning baby''s teeth from first eruption", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Dentistry", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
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
  values ('ME', 'short_answer', 'Briefly explain the link between oral diseases and systemic diseases, giving examples.', 'Oral and systemic health are closely linked in both directions, through shared risk factors (sugar, tobacco, alcohol, poor diet, stress) and through chronic inflammation and the entry of oral bacteria into the blood.
Oral disease affecting general health:
1. Periodontitis and diabetes - a two-way relationship: periodontal inflammation raises insulin resistance and HbA1c; treating periodontitis improves glycaemic control slightly, and poorly controlled diabetes worsens periodontitis.
2. Periodontitis and cardiovascular disease - associated with atherosclerosis, heart attack and stroke (inflammatory mediators, bacteria found in plaques).
3. Pregnancy - periodontitis is associated with preterm birth and low birth weight.
4. Respiratory - aspiration of dental plaque bacteria causes aspiration pneumonia in elderly and hospitalised patients.
5. Bacteraemia after dental procedures can cause infective endocarditis in patients with heart valve disease; dental infections can spread to fascial spaces (Ludwig''s angina), sinuses or the brain.
Systemic disease showing in the mouth: diabetes (periodontitis, candidiasis, dry mouth, delayed healing); HIV (oral candidiasis, hairy leukoplakia, Kaposi sarcoma, necrotising gingivitis); leukaemia (gingival swelling and bleeding); anaemia (glossitis, angular cheilitis); vitamin C deficiency (bleeding gums); Sjogren''s syndrome and many drugs (dry mouth and caries); phenytoin, nifedipine and ciclosporin (gingival overgrowth); bisphosphonates (osteonecrosis of the jaw); gastro-oesophageal reflux and bulimia (dental erosion). The mouth is therefore a ''mirror'' of general health, and dentists and doctors should work together.', null, '[{"point": "Two-way link through shared risk factors (sugar, tobacco, alcohol, poor diet) and inflammation/ bacteraemia", "marks": 1}, {"point": "Oral -> systemic: periodontitis linked with poorer diabetes control, cardiovascular disease (atherosclerosis), adverse pregnancy outcomes (preterm low birth weight), aspiration pneumonia in elderly; bacteraemia -> infective endocarditis; odontogenic infections spread (Ludwig''s angina)", "marks": 2}, {"point": "Systemic -> oral: diabetes (periodontitis, candidiasis, dry mouth), HIV (candidiasis, hairy leukoplakia, Kaposi sarcoma, NUG), leukaemia (gingival enlargement, bleeding), drugs (gingival overgrowth, xerostomia), Sjogren''s, deficiencies (scurvy), GERD (erosion), osteoporosis drugs (MRONJ)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Dentistry", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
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
  values ('ME', 'passage', 'CASE 1: Dry mouth in a 50-year-old woman
A 50-year-old woman presents to you complaining of dry mouth. Extra-orally she appears well, with no detectable cervical lymphadenopathy. There is no facial asymmetry or enlargement of the parotid glands, and the submandibular glands appear normal on bimanual palpation.
Intra-orally, her alveolar mucosa appears glazed or translucent or thin (atrophic), suggesting long-standing xerostomia. There are carious lesions at the cervical margins of the lower anterior teeth and her tongue is lobulated and fissured.

What are the common and important causes of xerostomia and how are they subdivided? (6 marks)', 'Xerostomia is the symptom of a dry mouth. It is subdivided into:
1. True xerostomia - reduced salivary secretion (salivary gland hypofunction), and
2. False (subjective) xerostomia - the patient feels dry, but the salivary flow is normal (anxiety, depression, mouth breathing, burning mouth).
Causes of true xerostomia, grouped:
- Iatrogenic (the most common): drugs with anticholinergic or sympathomimetic action - tricyclic antidepressants and SSRIs, antihistamines, antipsychotics, antihypertensives and diuretics, opioids, anticholinergics, many drugs together (polypharmacy); radiotherapy to the head and neck; radioactive iodine; chemotherapy; graft-versus-host disease.
- Salivary gland disease: Sjogren''s syndrome; sarcoidosis; infections (HIV, hepatitis C, mumps); amyloidosis; IgG4-related disease; salivary gland aplasia.
- Systemic and other: dehydration (fever, diarrhoea, poor intake), uncontrolled diabetes mellitus and diabetes insipidus, renal failure, endocrine disorders, ageing (reduced reserve), mouth breathing.', null, '[{"point": "Subdivided into true xerostomia (reduced salivary flow - salivary gland hypofunction) and false/ subjective xerostomia (feeling of dryness with normal flow)", "marks": 1.5}, {"point": "Iatrogenic (commonest): drugs - antidepressants, antihistamines, antihypertensives (diuretics, beta-blockers), antipsychotics, anticholinergics, opioids, polypharmacy; radiotherapy to head and neck; chemotherapy; graft-versus-host disease", "marks": 2}, {"point": "Salivary gland disease: Sjogren''s syndrome, sarcoidosis, HIV/ HCV, amyloidosis, IgG4 disease, salivary aplasia; systemic: dehydration, uncontrolled diabetes, renal failure, mouth breathing, anxiety/ depression (false), age-related", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6,
    648, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Classification criteria and flow cut-offs follow the 2016 ACR/EULAR criteria: the dental expert should check them."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Dentistry", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2010-case1', 1, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.5, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.5, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 1: Dry mouth in a 50-year-old woman
A 50-year-old woman presents to you complaining of dry mouth. Extra-orally she appears well, with no detectable cervical lymphadenopathy. There is no facial asymmetry or enlargement of the parotid glands, and the submandibular glands appear normal on bimanual palpation.
Intra-orally, her alveolar mucosa appears glazed or translucent or thin (atrophic), suggesting long-standing xerostomia. There are carious lesions at the cervical margins of the lower anterior teeth and her tongue is lobulated and fissured.

On the basis of the history and examination, which cause is the most likely? Why? (5 marks)', 'The most likely cause is Sjogren''s syndrome (probably primary). Reasons: she is a middle-aged woman (Sjogren''s mostly affects women aged 40-60, about nine women to one man); the dryness is long-standing and true - the mucosa is glazed and atrophic, the tongue is lobulated and fissured (depapillated), and she has cervical caries of the lower anterior teeth, which are normally the best protected by saliva from the submandibular/ sublingual glands; she looks well, with no gland swelling or lymph nodes, which fits early or established Sjogren''s without lymphoma. Drug-induced dry mouth (the commonest cause overall) must be excluded by a careful drug history, as must head and neck radiotherapy and diabetes.', null, '[{"point": "Most likely Sjogren''s syndrome (primary): middle-aged woman (peak 40-60, F:M about 9:1), long-standing true xerostomia", "marks": 2}, {"point": "Signs of true hyposalivation - glazed atrophic mucosa, cervical caries of lower incisors (normally protected by saliva), lobulated/ fissured tongue; no gland swelling, no lymphadenopathy, otherwise well", "marks": 2}, {"point": "Drug-induced xerostomia must be excluded by the drug history; other causes (radiotherapy, diabetes) by history", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Classification criteria and flow cut-offs follow the 2016 ACR/EULAR criteria: the dental expert should check them."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Dentistry", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2010-case1', 2, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 1: Dry mouth in a 50-year-old woman
A 50-year-old woman presents to you complaining of dry mouth. Extra-orally she appears well, with no detectable cervical lymphadenopathy. There is no facial asymmetry or enlargement of the parotid glands, and the submandibular glands appear normal on bimanual palpation.
Intra-orally, her alveolar mucosa appears glazed or translucent or thin (atrophic), suggesting long-standing xerostomia. There are carious lesions at the cervical margins of the lower anterior teeth and her tongue is lobulated and fissured.

What is Sjogren''s syndrome and how may the condition be subclassified? (6 marks)', 'Sjogren''s syndrome is a chronic, systemic autoimmune disease in which the exocrine glands - mainly the salivary and lacrimal glands - are infiltrated by lymphocytes (focal lymphocytic sialadenitis) and progressively destroyed, giving dry mouth (xerostomia) and dry eyes (keratoconjunctivitis sicca). It can also cause fatigue, arthralgia, Raynaud''s phenomenon, skin vasculitis, lung, kidney and nerve involvement, and carries a greatly increased risk of B-cell (MALT) lymphoma. Autoantibodies are common - anti-Ro (SSA), anti-La (SSB), rheumatoid factor and antinuclear antibodies.
Subclassification:
1. Primary Sjogren''s syndrome - dry mouth and dry eyes without another connective tissue disease.
2. Secondary (associated) Sjogren''s syndrome - the sicca features occur with another autoimmune connective tissue disease, most often rheumatoid arthritis, or SLE, systemic sclerosis, polymyositis or primary biliary cholangitis.
(Older texts used ''sicca syndrome'' for dry eyes and dry mouth alone and ''Sjogren''s syndrome'' when a connective tissue disease was present; the 2016 ACR/EULAR criteria are used for classification.)', null, '[{"point": "Chronic autoimmune exocrinopathy: lymphocytic (CD4 T-cell, B-cell) infiltration and destruction of salivary and lacrimal glands -> dry mouth and dry eyes (sicca); systemic features (arthralgia, fatigue, vasculitis, renal, lung, neuropathy); anti-Ro/SSA, anti-La/SSB, RF, ANA; raised lymphoma risk (MALT)", "marks": 3}, {"point": "Subclassified: primary Sjogren''s (sicca alone, no other connective tissue disease) and secondary (associated Sjogren''s) - with rheumatoid arthritis (commonest), SLE, systemic sclerosis, primary biliary cholangitis etc.; (older term: sicca syndrome = dry eyes and mouth without CTD)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6,
    648, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Classification criteria and flow cut-offs follow the 2016 ACR/EULAR criteria: the dental expert should check them."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Dentistry", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2010-case1', 3, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.5, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.5, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 1: Dry mouth in a 50-year-old woman
A 50-year-old woman presents to you complaining of dry mouth. Extra-orally she appears well, with no detectable cervical lymphadenopathy. There is no facial asymmetry or enlargement of the parotid glands, and the submandibular glands appear normal on bimanual palpation.
Intra-orally, her alveolar mucosa appears glazed or translucent or thin (atrophic), suggesting long-standing xerostomia. There are carious lesions at the cervical margins of the lower anterior teeth and her tongue is lobulated and fissured.

What simple test differentiates false and true xerostomia? (5 marks)', 'The simple test is to measure the salivary flow rate (sialometry). The patient sits quietly, does not eat, drink or smoke for an hour before, swallows once and then lets saliva drain or spits into a graduated tube or pre-weighed cup for 5-15 minutes (unstimulated whole saliva); stimulated flow can be measured by chewing paraffin wax for 5 minutes. If the flow is normal the dryness is false (subjective) xerostomia; if it is reduced, the patient has true xerostomia (salivary hypofunction). Simple chairside signs support it: a dental mirror sticks to the buccal mucosa or tongue, there is no pool of saliva in the floor of the mouth, and the saliva is frothy or ropey (Challacombe clinical oral dryness score).', null, '[{"point": "Measurement of whole salivary flow rate (sialometry): unstimulated whole saliva collected by spitting/ draining into a graduated tube for 5-15 min (and stimulated - chewing paraffin wax)", "marks": 2.5}, {"point": "Normal flow = false (subjective) xerostomia; reduced flow = true; chairside aids: mirror sticks to mucosa (Challacombe scale), no pooling of saliva in floor of mouth, Schirmer test for eyes", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Classification criteria and flow cut-offs follow the 2016 ACR/EULAR criteria: the dental expert should check them."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Dentistry", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2010-case1', 4, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 1: Dry mouth in a 50-year-old woman
A 50-year-old woman presents to you complaining of dry mouth. Extra-orally she appears well, with no detectable cervical lymphadenopathy. There is no facial asymmetry or enlargement of the parotid glands, and the submandibular glands appear normal on bimanual palpation.
Intra-orally, her alveolar mucosa appears glazed or translucent or thin (atrophic), suggesting long-standing xerostomia. There are carious lesions at the cervical margins of the lower anterior teeth and her tongue is lobulated and fissured.

What salivary flow rate would you consider to indicate xerostomia? (4 marks)', 'Normal unstimulated whole salivary flow is about 0.3-0.4 ml per minute and stimulated flow about 1-2 ml per minute. Salivary hypofunction (true xerostomia) is indicated by an unstimulated whole salivary flow of 0.1 ml per minute or less (1.5 ml or less in 15 minutes - the cut-off used in the Sjogren''s classification criteria), or a stimulated whole flow below about 0.5-0.7 ml per minute.', null, '[{"point": "Unstimulated whole saliva 0.1 ml/min or less (normal about 0.3-0.4 ml/min) = hyposalivation; (Sjogren''s criteria: 0.1 ml/min or less - 1.5 ml in 15 min)", "marks": 2.5}, {"point": "Stimulated whole saliva less than about 0.5-0.7 ml/min (normal about 1-2 ml/min)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Classification criteria and flow cut-offs follow the 2016 ACR/EULAR criteria: the dental expert should check them."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Dentistry", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2010-case1', 5, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'C1Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C1Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 1: Dry mouth in a 50-year-old woman
A 50-year-old woman presents to you complaining of dry mouth. Extra-orally she appears well, with no detectable cervical lymphadenopathy. There is no facial asymmetry or enlargement of the parotid glands, and the submandibular glands appear normal on bimanual palpation.
Intra-orally, her alveolar mucosa appears glazed or translucent or thin (atrophic), suggesting long-standing xerostomia. There are carious lesions at the cervical margins of the lower anterior teeth and her tongue is lobulated and fissured.

What further investigations are required and why is each performed? (8 marks)', 'Further investigations:
1. Blood tests: anti-Ro (SSA) and anti-La (SSB) antibodies, antinuclear antibodies and rheumatoid factor - to show autoimmunity (anti-Ro is part of the classification criteria); ESR/ CRP and serum immunoglobulins (raised IgG in Sjogren''s); full blood count (anaemia, low white cells); blood glucose/ HbA1c, thyroid and renal function - to exclude other causes of dryness; complement levels, cryoglobulins and serum protein electrophoresis - markers of lymphoma risk.
2. Labial salivary gland biopsy (minor glands of the lower lip) - shows focal lymphocytic sialadenitis with a focus score of 1 or more per 4 mm2, which confirms the diagnosis.
3. Eye tests (with an ophthalmologist): Schirmer test (5 mm or less wetting in 5 minutes) and ocular surface staining - to confirm dry eyes.
4. Salivary gland imaging: ultrasound (or sialography, scintigraphy or MRI) - shows the typical parenchymal changes, assesses gland function and excludes masses or lymphoma.
5. Referral to a rheumatologist to assess systemic involvement.', null, '[{"point": "Blood: autoantibodies anti-Ro/SSA, anti-La/SSB, ANA, RF (autoimmunity, classification); ESR/ CRP, immunoglobulins (hypergammaglobulinaemia), FBC; blood glucose/ HbA1c (diabetes), thyroid, renal function; serum protein electrophoresis/ cryoglobulins (lymphoma risk)", "marks": 3}, {"point": "Labial (minor) salivary gland biopsy - focal lymphocytic sialadenitis, focus score 1 or more (key classification criterion)", "marks": 2}, {"point": "Eye: Schirmer test (5 mm or less in 5 min), ocular staining score - dry eyes; refer ophthalmologist", "marks": 1.5}, {"point": "Imaging of glands: ultrasound (or sialography, scintigraphy, MRI) - parenchymal changes, exclude masses/ lymphoma; rheumatology referral", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Classification criteria and flow cut-offs follow the 2016 ACR/EULAR criteria: the dental expert should check them."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Dentistry", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2010-case1', 6, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'C1Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C1Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 1: Dry mouth in a 50-year-old woman
A 50-year-old woman presents to you complaining of dry mouth. Extra-orally she appears well, with no detectable cervical lymphadenopathy. There is no facial asymmetry or enlargement of the parotid glands, and the submandibular glands appear normal on bimanual palpation.
Intra-orally, her alveolar mucosa appears glazed or translucent or thin (atrophic), suggesting long-standing xerostomia. There are carious lesions at the cervical margins of the lower anterior teeth and her tongue is lobulated and fissured.

What is your final diagnosis? (4 marks)', 'If the investigations show low salivary flow, positive anti-Ro/SSA antibodies, a positive labial gland biopsy (focus score 1 or more) and dry eyes, and no other connective tissue disease is found, the final diagnosis is primary Sjogren''s syndrome, complicated by xerostomia-related (cervical) caries and atrophic, fissured oral mucosa. If rheumatoid arthritis or SLE is present it is secondary Sjogren''s syndrome.', null, '[{"point": "Primary Sjogren''s syndrome (if tests positive - anti-Ro, focus score 1 or more, low flow, positive Schirmer; no other connective tissue disease) with xerostomia-related cervical caries and atrophic mucosa", "marks": 3}, {"point": "Secondary Sjogren''s if RA/ SLE found; exclude drug-induced dryness", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Classification criteria and flow cut-offs follow the 2016 ACR/EULAR criteria: the dental expert should check them."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Dentistry", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2010-case1', 7, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'C1Q7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C1Q7' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'C1Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 1: Dry mouth in a 50-year-old woman
A 50-year-old woman presents to you complaining of dry mouth. Extra-orally she appears well, with no detectable cervical lymphadenopathy. There is no facial asymmetry or enlargement of the parotid glands, and the submandibular glands appear normal on bimanual palpation.
Intra-orally, her alveolar mucosa appears glazed or translucent or thin (atrophic), suggesting long-standing xerostomia. There are carious lesions at the cervical margins of the lower anterior teeth and her tongue is lobulated and fissured.

How could you contribute to the management of this patient? (8 marks)', 'The dentist contributes as part of a team (rheumatologist, ophthalmologist, general practitioner):
1. Explanation and referral: explain the condition; refer to a rheumatologist for diagnosis and systemic care; ask the doctor to review any drugs that dry the mouth.
2. Relief of dryness: frequent sips of water, saliva substitutes (carboxymethylcellulose or mucin sprays, gels at night), sugar-free chewing gum or xylitol lozenges to stimulate flow; avoid alcohol, caffeine, smoking, spicy and dry foods and alcohol-containing mouthwashes; lip balm; room humidifier.
3. Sialogogues if the glands still function: pilocarpine 5 mg three or four times a day (or cevimeline), checking for asthma, glaucoma and heart disease.
4. Caries prevention and treatment: high-fluoride toothpaste (5000 ppm) twice daily, professional fluoride varnish every 3 months, CPP-ACP cream, chlorhexidine; diet advice to cut sugar frequency; restore the cervical lesions with glass ionomer or resin-modified glass ionomer (fluoride release); 3-monthly recall.
5. Soft tissues: treat oral candidiasis (nystatin, miconazole or fluconazole), angular cheilitis; care of dentures.
6. Follow-up: examine the major salivary glands at each visit and refer early if a swelling appears (lymphoma).', null, '[{"point": "Explain the condition; refer/ work with rheumatologist and ophthalmologist; review drugs with her doctor", "marks": 1}, {"point": "Symptomatic relief: frequent sips of water, saliva substitutes (carboxymethylcellulose, gels), sugar-free gum/ xylitol lozenges to stimulate flow; humidifier; avoid alcohol mouthwashes, caffeine, smoking; lip balm", "marks": 2}, {"point": "Sialogogues if glands still function: pilocarpine 5 mg three to four times a day or cevimeline (contraindications - asthma, glaucoma, heart disease)", "marks": 1.5}, {"point": "Caries prevention: high-fluoride toothpaste (5000 ppm), fluoride varnish 3-monthly, CPP-ACP, chlorhexidine, low-sugar diet; restore cervical lesions with glass ionomer; frequent recalls", "marks": 2}, {"point": "Treat candidiasis (antifungals), denture care; watch for lymphoma (gland swelling); dental care before any systemic treatment", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Classification criteria and flow cut-offs follow the 2016 ACR/EULAR criteria: the dental expert should check them."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Dentistry", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2010-case1', 8, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'C1Q8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C1Q8' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C1Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C1Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 1: Dry mouth in a 50-year-old woman
A 50-year-old woman presents to you complaining of dry mouth. Extra-orally she appears well, with no detectable cervical lymphadenopathy. There is no facial asymmetry or enlargement of the parotid glands, and the submandibular glands appear normal on bimanual palpation.
Intra-orally, her alveolar mucosa appears glazed or translucent or thin (atrophic), suggesting long-standing xerostomia. There are carious lesions at the cervical margins of the lower anterior teeth and her tongue is lobulated and fissured.

What is the significance of the development of salivary gland swelling? (4 marks)', 'In Sjogren''s syndrome the development of salivary (especially parotid) gland swelling is important because these patients have a much higher risk (about 15-20 times or more) of developing non-Hodgkin B-cell lymphoma, most often a MALT (marginal zone) lymphoma of the parotid gland. A persistent, firm or one-sided swelling, especially with lymphadenopathy, purpura, low complement C4 or cryoglobulins, must be investigated urgently (ultrasound, biopsy, haematology referral). Swelling may also come from recurrent bacterial sialadenitis because of the low flow, which settles with treatment.', null, '[{"point": "Sjogren''s patients have about 15-20 times (some studies more) higher risk of non-Hodgkin B-cell lymphoma, usually MALT lymphoma of the parotid", "marks": 2}, {"point": "Persistent, firm or unilateral swelling (with lymph nodes, purpura, low C4, cryoglobulins) needs urgent investigation - ultrasound, biopsy; recurrent bilateral swelling may also be sialadenitis (infection)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Classification criteria and flow cut-offs follow the 2016 ACR/EULAR criteria: the dental expert should check them."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Dentistry", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2010-case1', 9, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'C1Q9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C1Q9' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'C1Q9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 2: Pain on biting in a 33-year-old man
A 33-year-old man presents with a complaint of pain on biting which is unpredictable, extremely painful and sharp but poorly localised. It originates in the lower right quadrant and lasts a very short time, only as long as the teeth are in contact, and is so painful that he has become accustomed to eating on the left. The pain only arises on biting hard foods or deliberately clenching his teeth. Apart from these sharp electric-like pains he has no other symptoms.

Based on what you know from the history, what are the likely causes? Explain why. (6 marks)', 'The most likely cause is cracked tooth syndrome - an incomplete fracture through enamel and dentine of a vital posterior tooth, often extending into the pulp-dentine complex. The history is typical: sharp, unpredictable, electric-like pain on biting hard foods or clenching, lasting only as long as the teeth are in contact (or felt on release of biting pressure), poorly localised (the pulp has no proprioception) and so severe that he chews on the other side, with no other symptoms such as spontaneous or lingering pain. When the cusp is loaded, the crack opens and fluid in the dentinal tubules moves, stimulating the pulp. Other possible causes are a fractured cusp or restoration, a high or leaking filling, reversible pulpitis or dentine hypersensitivity, but these are less likely because the pain occurs only on biting and is very short.', null, '[{"point": "Cracked tooth syndrome (incomplete fracture of a vital posterior tooth) most likely: sharp, short, unpredictable pain on biting hard food/ clenching, poorly localised, relieved when pressure released (rebound pain), no other symptoms", "marks": 3}, {"point": "Other possible causes: fractured cusp/ restoration, reversible pulpitis/ dentine hypersensitivity of a lower right tooth, high or leaking restoration, early periodontal/ periapical problem - less likely as pain is only on biting and very brief", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6,
    648, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Treatment options follow standard restorative texts: the dental expert should check them."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Dentistry", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2010-case2', 1, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.5, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.5, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 2: Pain on biting in a 33-year-old man
A 33-year-old man presents with a complaint of pain on biting which is unpredictable, extremely painful and sharp but poorly localised. It originates in the lower right quadrant and lasts a very short time, only as long as the teeth are in contact, and is so painful that he has become accustomed to eating on the left. The pain only arises on biting hard foods or deliberately clenching his teeth. Apart from these sharp electric-like pains he has no other symptoms.

What additional questions would you ask and why? (5 marks)', 'Additional questions:
1. Does it hurt when you release the bite (rebound pain)? - typical of a cracked cusp.
2. Is the tooth sensitive to cold or sweet, and does the pain linger, come on by itself or wake you at night? - to judge whether the pulp is still healthy (reversible) or irreversibly inflamed or necrotic.
3. Have you had recent fillings or other dental treatment on that side? - large restorations weaken cusps; a new high filling can cause similar pain.
4. Do you clench or grind your teeth, chew hard things (bones, ice, nuts, betel nut/ doma, pens) or have you had a blow to the face? - causes of cracks.
5. How long has it been going on, and any swelling, gum boil or bad taste? - signs of advanced involvement.
6. Medical history - for safe treatment planning.', null, '[{"point": "Pain on release of biting (rebound - typical of cracks); with cold/ sweet (pulpal involvement); spontaneous, night or lingering pain (irreversible pulpitis/ necrosis)", "marks": 2}, {"point": "History of recent dental treatment/ large fillings, trauma, biting on hard objects (bones, stones, ice), clenching/ bruxism, chewing betel nut/ doma", "marks": 2}, {"point": "Duration, frequency, any swelling, medical history", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Treatment options follow standard restorative texts: the dental expert should check them."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Dentistry", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2010-case2', 2, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 2: Pain on biting in a 33-year-old man
A 33-year-old man presents with a complaint of pain on biting which is unpredictable, extremely painful and sharp but poorly localised. It originates in the lower right quadrant and lasts a very short time, only as long as the teeth are in contact, and is so painful that he has become accustomed to eating on the left. The pain only arises on biting hard foods or deliberately clenching his teeth. Apart from these sharp electric-like pains he has no other symptoms.

What extra-oral and intra-oral features will you look for? What features of restorations would you note particularly? (6 marks)', 'Extra-oral: enlarged (hypertrophied) masseter muscles suggesting clenching or bruxism, facial asymmetry or swelling, cervical lymph nodes and the temporomandibular joints.
Intra-oral: tooth wear facets (attrition) suggesting parafunction; crack lines on the lower right molars and premolars (seen better with magnification, transillumination, drying or staining); steep cusps and plunging opposing cusps; any fractured cusp; gingival swelling, a sinus or an isolated deep narrow periodontal pocket (a crack extending down the root); caries; mobility; the occlusion and any interferences on lateral movements.
Restorations: the size and type of restorations on the right side - large mesio-occluso-distal (MOD) amalgams or deep restorations that undermine cusps, cracks running from restoration margins, high or recently placed restorations (shiny contact areas, articulating paper marks), fractured, leaking or loose restorations and the condition of their margins.', null, '[{"point": "Extra-oral: hypertrophied masseters (bruxism), facial swelling, lymph nodes, TMJ", "marks": 1}, {"point": "Intra-oral: wear facets/ attrition (bruxism), visible crack lines (with transillumination/ magnification), cusp fracture lines, steep cusps, plunger cusps, gingival swelling/ sinus, deep isolated periodontal pocket (crack along root), occlusion and interferences", "marks": 2.5}, {"point": "Restorations: large MOD amalgams/ deep restorations (weakened cusps), cracks around margins, high/ overcontoured filling (occlusal contact marks), fractured or leaking restorations, recent restorations", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6,
    648, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Treatment options follow standard restorative texts: the dental expert should check them."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Dentistry", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2010-case2', 3, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.5, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.5, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 2: Pain on biting in a 33-year-old man
A 33-year-old man presents with a complaint of pain on biting which is unpredictable, extremely painful and sharp but poorly localised. It originates in the lower right quadrant and lasts a very short time, only as long as the teeth are in contact, and is so painful that he has become accustomed to eating on the left. The pain only arises on biting hard foods or deliberately clenching his teeth. Apart from these sharp electric-like pains he has no other symptoms.

What is your differential diagnosis and why? (6 marks)', 'Differential diagnosis:
1. Cracked tooth syndrome - the most likely because of the short, sharp, poorly localised pain on biting hard foods and the absence of other symptoms.
2. Reversible pulpitis or dentine hypersensitivity from caries, exposed dentine or a leaking restoration - pain is usually with cold or sweet stimuli as well.
3. A fractured restoration or cusp, or a high restoration causing occlusal trauma - the tooth may be tender to percussion and the problem visible.
4. Apical periodontitis or a periodontal abscess - pain is usually a dull, lingering, well-localised ache with tenderness to percussion and sometimes swelling.
5. Vertical root fracture - mostly in root-filled teeth, with a narrow deep pocket and a ''halo'' radiolucency.
6. Trigeminal neuralgia - electric-shock pain from light touch of trigger zones, not only on biting, with no dental cause (considered if no tooth is found).', null, '[{"point": "Cracked tooth syndrome (first choice - history)", "marks": 1.5}, {"point": "Reversible pulpitis/ dentine hypersensitivity (exposed dentine, caries, leaking filling - but pain with cold/ sweet)", "marks": 1}, {"point": "Fractured restoration or cusp; high restoration/ occlusal trauma (tender to percussion, mobility)", "marks": 1.5}, {"point": "Apical periodontitis/ periodontal abscess (tender to percussion, lingering ache, swelling); vertical root fracture (endodontically treated tooth, deep pocket); trigeminal neuralgia/ referred pain (trigger zones, no dental cause)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6,
    648, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Treatment options follow standard restorative texts: the dental expert should check them."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Dentistry", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2010-case2', 4, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.5, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.5, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 2: Pain on biting in a 33-year-old man
A 33-year-old man presents with a complaint of pain on biting which is unpredictable, extremely painful and sharp but poorly localised. It originates in the lower right quadrant and lasts a very short time, only as long as the teeth are in contact, and is so painful that he has become accustomed to eating on the left. The pain only arises on biting hard foods or deliberately clenching his teeth. Apart from these sharp electric-like pains he has no other symptoms.

Which tooth would you suspect and why? (4 marks)', 'I would suspect a lower right molar, most likely the mandibular first molar (or second molar). Mandibular molars are the teeth most often cracked because they take the greatest chewing forces and the prominent mesiopalatal cusp of the upper molar acts like a wedge (plunger cusp) in their central fossa; they also often carry large restorations that weaken the cusps. The pain is in the lower right quadrant, the side he now avoids when chewing.', null, '[{"point": "Lower right first (or second) molar - most commonly cracked teeth (then upper premolars/ molars)", "marks": 2}, {"point": "Reasons: highest chewing forces, plunger effect of opposing upper palatal (mesiopalatal) cusp in the central fossa, large restorations; side he avoids = lower right", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Treatment options follow standard restorative texts: the dental expert should check them."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Dentistry", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2010-case2', 5, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'C2Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C2Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 2: Pain on biting in a 33-year-old man
A 33-year-old man presents with a complaint of pain on biting which is unpredictable, extremely painful and sharp but poorly localised. It originates in the lower right quadrant and lasts a very short time, only as long as the teeth are in contact, and is so painful that he has become accustomed to eating on the left. The pain only arises on biting hard foods or deliberately clenching his teeth. Apart from these sharp electric-like pains he has no other symptoms.

What tests and further examinations would you perform to identify the causative tooth? (6 marks)', 'Tests to find the cracked tooth:
1. Bite test: the patient bites on a Tooth Slooth or FracFinder (or a cotton roll or rubber polishing wheel) placed on each cusp of each suspect tooth in turn; sharp pain on biting or on release identifies the tooth and the cracked cusp.
2. Transillumination with a fibre-optic light: light passes through sound tooth but stops at a crack, so one side looks dark.
3. Magnification (loupes or microscope), drying the tooth and staining with methylene blue or iodine to show the crack line.
4. Pulp sensibility tests (cold, electric pulp test) and percussion to assess the pulp and periapical tissues.
5. Periodontal probing around each tooth - an isolated narrow deep pocket suggests a crack extending down the root.
6. Radiographs (periapical and bitewing) - cracks are rarely visible, but they exclude caries, periapical disease and root fractures; CBCT may help in some cases.
7. Removing an existing restoration to inspect the floor and walls of the cavity for the crack.', null, '[{"point": "Bite test with a Tooth Slooth/ FracFinder or cotton roll/ rubber wheel on each cusp - pain on biting or release localises the cracked cusp", "marks": 2}, {"point": "Transillumination (fibre-optic light stops at the crack), magnification/ microscope, staining (methylene blue), drying", "marks": 1.5}, {"point": "Pulp sensibility tests (cold, EPT), percussion, periodontal probing around each tooth (isolated deep pocket), check restorations; removal of restoration to inspect", "marks": 1.5}, {"point": "Radiographs (periapical, bitewing) - usually do not show cracks but exclude caries, periapical lesions, root fracture; CBCT in some cases", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6,
    648, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Treatment options follow standard restorative texts: the dental expert should check them."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Dentistry", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2010-case2', 6, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'C2Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C2Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.5, 1 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.5, 2 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 2: Pain on biting in a 33-year-old man
A 33-year-old man presents with a complaint of pain on biting which is unpredictable, extremely painful and sharp but poorly localised. It originates in the lower right quadrant and lasts a very short time, only as long as the teeth are in contact, and is so painful that he has become accustomed to eating on the left. The pain only arises on biting hard foods or deliberately clenching his teeth. Apart from these sharp electric-like pains he has no other symptoms.

What are the treatment options for restoring cracked teeth? What are the advantages and disadvantages of each treatment option? (8 marks)', 'Treatment options:
1. Initial stabilisation - adjust the occlusion and place an orthodontic band or a provisional (temporary) crown. Advantages: quick and cheap, splints the cusps and confirms the diagnosis (pain stops); disadvantages: only temporary, and a band can irritate the gingiva.
2. Direct bonded restorations (composite resin with adhesive, or bonded amalgam) - Advantages: conservative, tooth-coloured, done in one visit and cheaper; the bonding holds the segments together. Disadvantages: may not protect against cusp flexing long-term, polymerisation shrinkage may open the crack, technique-sensitive.
3. Indirect cuspal-coverage onlays (gold, ceramic or composite) - Advantages: cover and protect the cusps and keep more tooth than a crown; gold is strong and kind to opposing teeth. Disadvantages: two visits, laboratory cost, ceramic may fracture.
4. Full-coverage crowns (full gold, metal-ceramic or all-ceramic) - Advantages: best long-term splinting of the cracked tooth against further spread. Disadvantages: removes the most tooth, risk of pulp damage (about 10-20% of cracked teeth later need root canal treatment), expensive.
5. Root canal treatment followed by a crown, when the pulp is irreversibly inflamed or necrotic. Advantages: removes pain while keeping the tooth; disadvantages: cost and a poorer prognosis if the crack extends.
6. Extraction (and replacement by implant or bridge) when the crack runs deep into the root or the tooth has split - hopeless prognosis.', null, '[{"point": "Immediate: relieve occlusion, orthodontic band/ temporary crown to splint and confirm diagnosis (advantage - simple, diagnostic; disadvantage - temporary)", "marks": 1.5}, {"point": "Bonded restorations (composite, adhesive) - conservative, tooth-coloured, bonds cusps; but may not hold cusps against wedging long-term, technique-sensitive", "marks": 2}, {"point": "Cuspal coverage: onlay (gold, ceramic, composite) - protects cusps, conservative than crown; cost, laboratory stages", "marks": 2}, {"point": "Full coverage crown (metal, metal-ceramic, all-ceramic) - best splinting of cracked cusps, long-term; but removes much tooth, risk of pulp damage, cost; root canal treatment if irreversible pulpitis/ necrosis; extraction if crack extends into root/ split tooth", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Treatment options follow standard restorative texts: the dental expert should check them."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Dentistry", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2010-case2', 7, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'C2Q7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C2Q7' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C2Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C2Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 2: Pain on biting in a 33-year-old man
A 33-year-old man presents with a complaint of pain on biting which is unpredictable, extremely painful and sharp but poorly localised. It originates in the lower right quadrant and lasts a very short time, only as long as the teeth are in contact, and is so painful that he has become accustomed to eating on the left. The pain only arises on biting hard foods or deliberately clenching his teeth. Apart from these sharp electric-like pains he has no other symptoms.

If the cracked portion had already broken off at presentation and the pulp is not involved, what restoration options would have been open to you? (5 marks)', 'When the cracked cusp has already broken off and the pulp is vital and not exposed, the symptoms often stop (the ''crack'' is gone). After checking vitality and the level of the fracture margin, options are: (1) a direct restoration - bonded composite resin or bonded/ pin-retained amalgam replacing the lost cusp, or glass ionomer where the margin is below the gum; (2) an indirect cuspal-coverage onlay or overlay in gold, ceramic or composite, which protects the remaining cusps; (3) a full-coverage crown when much tooth structure is lost or other cusps are weakened; crown lengthening surgery may be needed first if the fracture goes below the gingiva. Sharp edges are smoothed and a temporary restoration placed at the first visit.', null, '[{"point": "Assess remaining tooth, margin position (supra-/ subgingival), pulp vitality; smooth sharp edges, temporise", "marks": 1}, {"point": "Small fracture: direct composite/ bonded amalgam restoration; GIC if subgingival margin", "marks": 1.5}, {"point": "Large cusp loss: pin- or slot-retained amalgam/ composite with cusp coverage, or indirect onlay/ overlay (gold, ceramic, composite)", "marks": 1.5}, {"point": "Full crown if much tooth lost; crown lengthening if margin subgingival", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Treatment options follow standard restorative texts: the dental expert should check them."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Dentistry", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2010-case2', 8, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'C2Q8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C2Q8' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 2: Pain on biting in a 33-year-old man
A 33-year-old man presents with a complaint of pain on biting which is unpredictable, extremely painful and sharp but poorly localised. It originates in the lower right quadrant and lasts a very short time, only as long as the teeth are in contact, and is so painful that he has become accustomed to eating on the left. The pain only arises on biting hard foods or deliberately clenching his teeth. Apart from these sharp electric-like pains he has no other symptoms.

Suppose you had not been able to identify the causative tooth using the tests for identifying the causative tooth (bite test, transillumination, sensibility tests, probing, radiographs), what would you try next? (4 marks)', 'If the tooth still cannot be found: (1) repeat the bite and other tests on another day, as cracks are intermittent; (2) remove the existing restoration of the most likely tooth and inspect the cavity under magnification and staining; (3) place an orthodontic band or a provisional crown on the suspected tooth as a diagnostic trial - if the pain stops, the tooth is confirmed; (4) use selective local anaesthesia (anaesthetise one tooth or area at a time) to localise the pain; (5) consider cone-beam CT; (6) if no dental cause is found, reconsider non-dental causes such as trigeminal neuralgia, temporomandibular disorder or referred pain, and refer the patient to an oral medicine specialist or neurologist.', null, '[{"point": "Review again later/ repeat tests; selective removal of suspect restorations to inspect for cracks; orthodontic band or temporary crown on the suspected tooth as a diagnostic trial", "marks": 2}, {"point": "Selective local anaesthesia (anaesthetise teeth/ quadrants to localise); CBCT; consider non-dental pain (trigeminal neuralgia, TMD, referred pain) and refer to an oral medicine specialist/ neurologist", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Treatment options follow standard restorative texts: the dental expert should check them."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Dentistry", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2010-case2', 9, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'C2Q9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C2Q9' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'C2Q9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The ''blanch test'', in which the upper lip is pulled outwards to see if the palatal papilla turns white, is used to assess', null, 'Lifting the lip stretches the frenum; if the incisive papilla behind the central incisors blanches, the frenum is attached abnormally low (papillary type) and may maintain a midline diastema.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'the presence of a mucocele', false, 1), ('B', 'the depth of gingival pockets', false, 2), ('C', 'an abnormal (aberrant) maxillary labial frenum', true, 3), ('D', 'the vitality of the maxillary central incisors', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which dental cement was the first to bond chemically to tooth structure, by chelation with calcium?', null, 'Zinc polycarboxylate cement (Smith, 1968) was the first adhesive cement: its polyacrylic acid chelates calcium in enamel and dentine; glass ionomers later used the same chemistry.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Zinc polycarboxylate cement', true, 1), ('B', 'Silicate cement', false, 2), ('C', 'Zinc phosphate cement', false, 3), ('D', 'Zinc oxide eugenol cement', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The nasopalatine duct (incisive canal) cyst typically appears on a radiograph as', null, 'The nasopalatine duct cyst is the commonest non-odontogenic cyst; it lies in the incisive canal in the anterior midline of the maxilla and the central incisors remain vital.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'a well-defined midline radiolucency between the roots of the maxillary central incisors, often heart-shaped', true, 1), ('B', 'a radiopaque mass attached to the root of a molar', false, 2), ('C', 'a multilocular radiolucency at the angle of the mandible', false, 3), ('D', 'a radiolucency at the apex of a non-vital lateral incisor', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A primary molar that stays below the occlusal plane while the neighbouring teeth continue to erupt (''submerged'' or infra-occluded molar) is most often', null, 'Ankylosis (fusion of root to bone) stops eruption while the alveolar process grows around the neighbouring teeth, so the molar appears submerged; percussion gives a dull, solid note.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'affected by dentinogenesis imperfecta', false, 1), ('B', 'ankylosed', true, 2), ('C', 'affected by fluorosis', false, 3), ('D', 'abscessed', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
commit;

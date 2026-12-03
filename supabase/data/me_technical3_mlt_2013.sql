-- ME Paper III (Technical, Medical Laboratory Technology): BCSE 2013, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'medical-laboratory-technology', 'Medical Laboratory Technology' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'medical-laboratory-technology') is null then raise exception 'unknown specialisation medical-laboratory-technology'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Methyl Red test (MR) is employed to detect the production of', null, 'The methyl red test detects stable mixed acids produced by fermentation of glucose (pH below 4.4 turns MR red).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Acetyl methylcarbinol', false, 1), ('B', 'Acid during the fermentation of glucose', true, 2), ('C', 'None of the above', false, 3), ('D', 'Alkaline by-products', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The class of immunoglobulin, whose level rises first in case of a bacterial or a viral infection is:', null, 'IgM is the first immunoglobulin produced in a primary immune response.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'IgM', true, 1), ('B', 'IgA', false, 2), ('C', 'IgG', false, 3), ('D', 'IgD', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The pyrimidine nitrogenous bases attached to the deoxyribose of the DNA double helix strands are:', null, 'Thymine and cytosine are the pyrimidines in DNA; adenine and guanine are purines.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Adenine and Thymine', false, 1), ('B', 'Cytosine and Guanine', false, 2), ('C', 'Thymine and Cytosine', true, 3), ('D', 'Adenine and Guanine', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'For the determination of the efficacy of moist heat sterilization, the spores used are of', null, 'Spores of Geobacillus (Bacillus) stearothermophilus are the biological indicator for autoclave (moist heat) sterilisation.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Clostridium tetani', false, 1), ('B', 'Bacillus cereus', false, 2), ('C', 'Bacillus stearothermophilus (Geobacillus stearothermophilus)', true, 3), ('D', 'Bacillus anthracis', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Technique used to separate proteins is called:', null, 'Western blotting separates proteins by electrophoresis and detects them with antibodies; Southern is for DNA and Northern for RNA.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Southern blotting', false, 1), ('B', 'Western blotting', true, 2), ('C', 'None of the above', false, 3), ('D', 'Northern blotting', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is not used in grading the severity of aplastic anaemia:', null, 'Severity of aplastic anaemia (Camitta criteria) is graded by neutrophil count, platelet count and reticulocyte count (with marrow cellularity), not the haematocrit.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Hct', true, 1), ('B', 'Platelet count', false, 2), ('C', 'Reticulocyte count', false, 3), ('D', 'Absolute Neutrophil Count (ANC)', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Iron in the body is transported by:', null, 'Iron is carried in plasma bound to transferrin; ferritin and haemosiderin are storage forms.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Ferritin', false, 1), ('B', 'Albumin', false, 2), ('C', 'Transferrin', true, 3), ('D', 'Hemosiderin', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following statements is NOT TRUE about the Direct Antiglobulin Test (DAT)?', null, 'Cross-matching uses the indirect antiglobulin test (IAT), not the DAT; the DAT detects antibody or complement already on red cells in vivo.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'It may detect complement on the surface of red cells', false, 1), ('B', 'It is used for cross matching of recipient and donor blood', true, 2), ('C', 'It is positive in the hemolytic disease of the newborn due to Rh incompatibility', false, 3), ('D', 'It detects agglutination of the antibody-coated red cells', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Spherocytes in a blood film are a feature of ONE of the following:', null, 'Spherocytes are typical of autoimmune haemolytic anaemia (and hereditary spherocytosis); thalassaemia gives target cells and microcytes.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Thalassaemia major', false, 1), ('B', 'Glucose-6-phosphate dehydrogenase (G6PD) deficiency', false, 2), ('C', 'Autoimmune hemolytic anaemia', true, 3), ('D', 'Reticulocytosis', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Ribozymes are:', null, 'Ribozymes are RNA molecules with catalytic (enzyme) activity.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Enzymes made up of RNA', true, 1), ('B', 'Enzymes which dissociate', false, 2), ('C', 'Enzymes that combine the Ribosomal units', false, 3), ('D', 'Enzymes present in Ribosomes', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which one of the following transfusions is likely to cause intravascular haemolysis?', null, 'A group O recipient has anti-A and anti-B (IgM, complement-fixing), which lyse transfused group B red cells inside the vessels.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Group B donor, Group O recipient', true, 1), ('B', 'Group O donor, Group AB recipient', false, 2), ('C', 'Rh-Positive donor, Rh-negative recipient', false, 3), ('D', 'Group O donor, Group A recipient', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Fab fragment of immunoglobulin:', null, 'Fab (fragment antigen-binding) binds antigen; it is produced by papain (pepsin gives F(ab'')2).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'is generated by pepsin treatment', false, 1), ('B', 'is generated by the separation of heavy and light chains', false, 2), ('C', 'binds antigen', true, 3), ('D', 'has no interchain disulphide bond', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following statements does not apply to IgG?', null, 'IgM, not IgG, appears early in the primary response; IgG neutralises toxins, fixes complement and crosses the placenta.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Can fix complement', false, 1), ('B', 'Crosses human placenta', false, 2), ('C', 'Neutralizes bacterial toxins', false, 3), ('D', 'Appears early in primary immune response', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Plasmids are important to the genetics of many bacteria because:', null, 'Plasmids are passed to daughter cells, can carry genes giving a selective advantage (toxins, metabolic genes) and often carry drug-resistance genes.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'They may render the bacteria drug resistant', false, 1), ('B', 'All the above', true, 2), ('C', 'They may carry genes that give their host a selective advantage', false, 3), ('D', 'They are inherited from one generation to the next', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'An essential agent for converting glucose to glycogen in liver is', null, 'UTP is needed to form UDP-glucose, the activated glucose donor used by glycogen synthase.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'UTP', true, 1), ('B', 'GTP', false, 2), ('C', 'Lactic acid', false, 3), ('D', 'Pyruvic acid', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'All the following are Carbohydrates except:', null, 'Cholesterol is a sterol (lipid); starch, chitin and glycogen are polysaccharides.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Chitin', false, 1), ('B', 'Glycogen', false, 2), ('C', 'Starch', false, 3), ('D', 'Cholesterol', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which ONE of these is NOT seen in association with liver disease?', null, 'A positive DAT is not a feature of liver disease; prolonged PT, haemolysis (e.g. spur cells) and thrombocytopenia (hypersplenism) are.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Positive direct antiglobulin test (DAT)', true, 1), ('B', 'Haemolysis', false, 2), ('C', 'Prolonged prothrombin time', false, 3), ('D', 'Thrombocytopenia', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'DNA is packaged into chromosomes. How many chromosomes does a human somatic cell have?', null, 'Human somatic cells have 46 chromosomes (23 pairs).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '64', false, 1), ('B', '46', true, 2), ('C', '52', false, 3), ('D', '23', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Each statement about Giardia lamblia is correct except:', null, 'Giardia causes diarrhoea and malabsorption, not haemolytic anaemia.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'G. lamblia is transmitted faeco-orally from both human and animal sources', false, 1), ('B', 'G. lamblia has both trophozoite and cyst stages in its life cycle', false, 2), ('C', 'G. lamblia causes haemolytic anaemia', true, 3), ('D', 'G. lamblia can be detected by the string test', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which influenza strain caused the 2009 swine flu pandemic?', null, 'The 2009 pandemic was caused by influenza A(H1N1)pdm09.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'H9N1', false, 1), ('B', 'H5N1', false, 2), ('C', 'H7N1', false, 3), ('D', 'H1N1', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following organisms is commonly cultured from the nasopharynx of healthy people but is RARELY pathogenic:', null, 'Diphtheroids (non-toxigenic Corynebacterium species) are common nasopharyngeal flora and rarely cause disease.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Staphylococcus aureus', false, 1), ('B', 'Neisseria meningitidis', false, 2), ('C', 'Corynebacterium species', true, 3), ('D', 'Beta-haemolytic streptococci', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The counterstain used in the Ziehl-Neelsen AFB staining technique is', null, 'In ZN staining, methylene blue (or malachite green) is the counterstain after acid-alcohol decolourisation.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Methylene blue', true, 1), ('B', 'Safranin', false, 2), ('C', 'Bromocresol blue', false, 3), ('D', 'Albert''s stain', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Periodic acid-Schiff (PAS) special staining is used to detect', null, 'PAS stains glycogen, mucins and other carbohydrate-rich material magenta.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Proteins', false, 1), ('B', 'None of the above', false, 2), ('C', 'Lipids', false, 3), ('D', 'Carbohydrates', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The tissue sample removed from a living body in a diagnostic procedure is called', null, 'A biopsy is tissue removed from a living person for diagnosis; an autopsy is a post-mortem examination.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Autopsy', false, 1), ('B', 'Biopsy', true, 2), ('C', 'Scraping', false, 3), ('D', 'All the above', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The organ transplant between genetically unrelated members of the same species is:', null, 'An allograft is between genetically different members of the same species.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Autograft', false, 1), ('B', 'Allograft', true, 2), ('C', 'Xenograft', false, 3), ('D', 'Isograft', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following would be best suited to visualize lipid?', null, 'Sudan dyes (Sudan III/IV, Sudan black) are fat-soluble and stain lipids (on frozen sections).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Haematoxylin and Eosin Stain', false, 1), ('B', 'Masson’s trichrome stain', false, 2), ('C', 'Wright Stain', false, 3), ('D', 'Sudan Stain', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'State the principle of Benedict''s test used for the determination of glucose in urine. Explain the grades of colours obtained corresponding to the glucose concentration.', 'Principle: Benedict''s reagent contains copper sulphate in an alkaline solution (sodium carbonate) with sodium citrate, which keeps the copper in solution. When urine containing a reducing sugar such as glucose is boiled with the reagent, the free aldehyde group of the sugar reduces blue cupric ions (Cu2+) to cuprous ions (Cu+), which precipitate as cuprous oxide (Cu2O). The amount of precipitate, and so the colour, depends on the amount of reducing sugar, so the test is semi-quantitative.
Procedure: take 5 mL of Benedict''s qualitative reagent in a test tube, add 8 drops (about 0.5 mL) of urine, mix and boil for 2 minutes (or place in a boiling water bath for 5 minutes); cool and observe the colour.
Grades (approximate; ranges vary slightly between texts):
- Blue, no change - nil (negative).
- Green (may be cloudy) - trace / + (about 0.1-0.5 g/dL).
- Yellow (green-yellow precipitate) - ++ (about 0.5-1.0 g/dL).
- Orange - +++ (about 1.0-2.0 g/dL).
- Brick red - ++++ (2 g/dL or more).
Benedict''s test is not specific for glucose: other reducing substances (lactose, galactose, fructose, ascorbic acid, some drugs) also give a positive result; glucose oxidase strips are specific.', null, '[{"point": "Principle: alkaline copper sulphate (with sodium carbonate and sodium citrate); on boiling, reducing sugar reduces blue cupric (Cu2+) ions to cuprous oxide (Cu2O), a green-yellow-red precipitate; semi-quantitative", "marks": 2}, {"point": "Procedure: 5 mL reagent + 8 drops (0.5 mL) urine, boil 2 min or water bath 5 min, cool, read", "marks": 0.5}, {"point": "Grades: blue - nil; green - trace (+, about 0.1-0.5 g/dL); yellow - ++ (about 0.5-1 g/dL); orange - +++ (about 1-2 g/dL); brick red - ++++ (2 g/dL or more); not specific for glucose", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'S1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'What is ELISA? Briefly describe the principle of a Sandwich ELISA.', 'ELISA (enzyme-linked immunosorbent assay) is an immunoassay in which an antigen or antibody is detected and measured on a solid phase (usually a polystyrene microtitre plate) using an antibody labelled with an enzyme (e.g. horseradish peroxidase or alkaline phosphatase). The enzyme converts a colourless substrate into a coloured product, and the colour intensity, read in a spectrophotometer (ELISA reader), is proportional to the amount of the substance being measured. Types: direct, indirect, sandwich and competitive ELISA.
Principle of sandwich ELISA (used to detect antigens such as HBsAg, NS1, p24):
1. The wells are coated with a specific capture antibody against the antigen.
2. The patient sample is added; antigen, if present, binds to the capture antibody. Unbound material is washed away.
3. An enzyme-labelled detection (conjugate) antibody, directed against a different epitope of the same antigen, is added and binds to the captured antigen, forming an antibody-antigen-antibody ''sandwich''. Excess conjugate is washed off.
4. The substrate/chromogen (e.g. TMB with hydrogen peroxide) is added; the bound enzyme produces colour.
5. The reaction is stopped with acid (e.g. sulphuric acid) and the absorbance is read (e.g. 450 nm). The result is compared with the cut-off value (qualitative) or a standard curve (quantitative). Positive and negative controls are run with every plate. The antigen must have at least two epitopes, which makes the test highly specific and sensitive.', null, '[{"point": "ELISA defined: enzyme-linked immunosorbent assay - antigen or antibody detected on a solid phase with an enzyme-labelled antibody and a colour-forming substrate", "marks": 1.5}, {"point": "Sandwich principle: capture antibody coated on well; antigen in sample binds; wash; enzyme-labelled detection antibody binds a second epitope (antibody-antigen-antibody sandwich); wash; substrate gives colour proportional to antigen; stop and read absorbance (e.g. 450 nm); compare with cut-off/standards", "marks": 3.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'S2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'What is Quality Control? Describe briefly how you would prepare your own Levey-Jennings QC chart if a control material has been handed to you.', 'Quality control (QC) is the set of procedures used to monitor the analytical performance (precision and accuracy) of a test so that errors are detected and corrected before patient results are reported. Internal QC means running control material with a known or expected value together with patient samples in every run and checking that the result falls within acceptable limits.
Preparing a Levey-Jennings chart:
1. Reconstitute and store the control material exactly as instructed (same lot throughout), and analyse it in the routine way, once per day or run, for about 20 days (at least 10-20 values).
2. Check the results, exclude obvious outliers (e.g. values beyond ±3SD with a known cause), and calculate the mean, standard deviation (SD = √[Σ(x - mean)² / (n - 1)]) and CV.
3. Calculate the control limits: mean ±1SD, ±2SD and ±3SD.
4. Draw the chart on graph paper or in software: the x-axis shows the day or run number; the y-axis shows the concentration, with a central line at the mean and lines at ±1SD, ±2SD and ±3SD. Label the analyte, control level, lot number, expiry, method/instrument, units and the period.
5. From then on run the control with each batch, plot each result, and interpret it using the Westgard rules: 1-2s (warning), 1-3s and R-4s (random error - reject), 2-2s, 4-1s and 10x (systematic error - reject). Investigate and correct any violation, document the action, and repeat patient samples if needed. Review and recalculate the limits periodically or when a new lot is introduced.', null, '[{"point": "QC defined: procedures (running control materials of known/expected value with patient samples) to monitor the precision and accuracy of an analytical process and detect errors before results are reported", "marks": 1}, {"point": "Establish the target range: run the control on about 20 different days/runs (at least 10-20) under routine conditions; reject outliers; calculate mean, SD (and CV)", "marks": 1.5}, {"point": "Draw the chart: x-axis day/run, y-axis concentration; lines at mean, ±1SD, ±2SD, ±3SD; label analyte, control level, lot, method, units", "marks": 1.5}, {"point": "Use: run control with each batch, plot daily, apply Westgard rules (1-2s warning, 1-3s, 2-2s, R-4s, 4-1s, 10x), act and document", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'S3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Describe briefly the steps of PCR. Write down at least 2 applications of this technique.', 'The polymerase chain reaction (PCR) makes millions of copies of a selected DNA sequence in vitro. Reaction mixture: template DNA, two oligonucleotide primers flanking the target, heat-stable DNA polymerase (Taq), the four deoxynucleotides (dNTPs) and buffer with magnesium ions, run in a thermal cycler. (For RNA targets, reverse transcription to cDNA is done first - RT-PCR.)
Steps:
1. Initial denaturation: about 94-95 °C for 2-5 minutes.
2. Denaturation: 94-95 °C for 20-30 seconds - the double-stranded DNA separates into single strands.
3. Annealing: about 50-65 °C (depends on the primers) for 20-40 seconds - the primers bind to their complementary sequences on each strand.
4. Extension (elongation): 72 °C - Taq polymerase adds nucleotides to the 3'' end of each primer, making a new complementary strand.
5. Steps 2-4 are repeated for 25-35 cycles; the target doubles each cycle (2^n copies). A final extension at 72 °C for 5-10 minutes completes the products.
6. Detection: agarose gel electrophoresis with a DNA stain and a size marker, or real-time (quantitative) PCR with fluorescent probes/dyes.
Applications: diagnosis of infectious diseases (e.g. Mycobacterium tuberculosis and rifampicin resistance by GeneXpert, HIV and hepatitis B viral load, SARS-CoV-2, HPV, dengue); diagnosis of genetic disorders and carrier screening (e.g. thalassaemia, sickle cell); forensic identification and paternity testing; detection of cancer gene mutations and minimal residual disease; research - cloning, sequencing and genotyping.', null, '[{"point": "Requirements: template DNA, two primers, Taq polymerase, dNTPs, buffer with Mg2+, thermal cycler", "marks": 0.5}, {"point": "Steps: initial denaturation; denaturation 94-95 °C (strands separate); annealing about 50-65 °C (primers bind); extension 72 °C (Taq builds new strands); 25-35 cycles, exponential (2^n) amplification; final extension; detection by gel electrophoresis or real-time fluorescence", "marks": 3}, {"point": "At least two applications: diagnosis of infections (TB/ GeneXpert, HIV viral load, HBV, COVID-19, HPV), genetic disorders, forensic/paternity testing, cancer markers, research/ cloning/ sequencing", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'S4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1: Urinary symptoms in a young woman
A 32-year-old woman walks into the casualty department on a weekend with acute dysuria accompanied by increased urinary frequency, low-grade fever, nausea and generalised weakness. Urine microscopy showed the following result: WBCs - numerous; bacteria - ++; epithelial cells - 8; glucose - nil; protein - nil. The physician on duty treated the woman with a course of antibiotic "X" and advised her to submit a mid-stream urine sample for culture on Monday.

1. What is the probable diagnosis? (5 marks)', 'Acute urinary tract infection (UTI): acute bacterial cystitis, possibly with early upper-tract involvement (acute pyelonephritis) because of the fever and nausea. Supporting findings: dysuria and increased frequency; urine microscopy with numerous pus cells (pyuria) and bacteria (bacteriuria); no glucose or protein. The commonest cause in women is Escherichia coli (others: Klebsiella, Proteus, Staphylococcus saprophyticus, Enterococcus). The 8 epithelial cells suggest some contamination of the sample, so culture is needed to confirm.', null, '[{"point": "Acute urinary tract infection - acute (bacterial) cystitis; fever and nausea raise the possibility of early pyelonephritis", "marks": 3}, {"point": "Reasons: dysuria, frequency; pyuria (numerous WBCs) and bacteriuria; most likely organism E. coli", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mlt2013-case1', 1, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1: Urinary symptoms in a young woman
A 32-year-old woman walks into the casualty department on a weekend with acute dysuria accompanied by increased urinary frequency, low-grade fever, nausea and generalised weakness. Urine microscopy showed the following result: WBCs - numerous; bacteria - ++; epithelial cells - 8; glucose - nil; protein - nil. The physician on duty treated the woman with a course of antibiotic "X" and advised her to submit a mid-stream urine sample for culture on Monday.

2. What type of therapy was given to the woman, and what are the advantages and disadvantages of such a treatment modality? (10 marks)', 'Type: empirical (presumptive, ''blind'') antibiotic therapy - the antibiotic was chosen on the basis of the clinical picture and the likely organism, before culture and sensitivity results were available.
Advantages: the patient gets early relief of symptoms; treatment starts at once and prevents spread to the kidneys (pyelonephritis) and bloodstream (urosepsis); it is practical when culture facilities are not available (weekend, remote centre); it is convenient and usually cheap; if based on local guidelines and the local antibiogram it is often effective for uncomplicated cystitis.
Disadvantages: the organism may be resistant to drug X, causing treatment failure, complications and repeat visits; unnecessary or wrong use of antibiotics (wrong drug, dose or duration, or a non-bacterial cause) drives antimicrobial resistance and exposes the patient to side effects (allergy, gastrointestinal upset, candidiasis, Clostridioides difficile); broad-spectrum drugs are often over-used; and starting antibiotics before collecting a specimen reduces the value of the culture (false-negative result), so the true cause and its sensitivity may never be known; costs rise if treatment fails.', null, '[{"point": "Empirical (presumptive/ blind) antibiotic therapy - started on clinical grounds before culture and sensitivity results", "marks": 2}, {"point": "Advantages: early relief, prevents progression to pyelonephritis/ urosepsis, practical when the laboratory is closed (weekend), cheap, can follow local antibiogram/ guidelines", "marks": 4}, {"point": "Disadvantages: organism may be resistant - treatment failure; promotes antimicrobial resistance; side effects/ unnecessary use (non-bacterial cause); compromises later culture (false negative); overuse of broad-spectrum drugs; cost", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mlt2013-case1', 2, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1: Urinary symptoms in a young woman
A 32-year-old woman walks into the casualty department on a weekend with acute dysuria accompanied by increased urinary frequency, low-grade fever, nausea and generalised weakness. Urine microscopy showed the following result: WBCs - numerous; bacteria - ++; epithelial cells - 8; glucose - nil; protein - nil. The physician on duty treated the woman with a course of antibiotic "X" and advised her to submit a mid-stream urine sample for culture on Monday.

3. Describe the diagnostic value of the urine sample she would be submitting on Monday. (5 marks)', 'The Monday sample will have limited diagnostic value. It will be collected after two to three days of antibiotic X, which may have killed or reduced the bacteria, so the culture may show no growth or an insignificant count even though the woman had a UTI (false negative); it cannot confirm the original diagnosis or the organism. It still has some value: if bacteria grow in significant numbers despite treatment, this suggests a resistant organism or treatment failure, and the sensitivity test will guide a change of antibiotic; it can also show cure. Good practice is to collect a clean-catch mid-stream urine sample before the first dose (it can be refrigerated at 4 °C for up to 24 hours or sent in boric acid until the laboratory opens), and to write the antibiotic given on the request form.', null, '[{"point": "Low value: collected after 2-3 days of antibiotic X - bacteria may be killed or reduced, so culture may show no or insignificant growth (false negative); cannot confirm the diagnosis or guide initial choice", "marks": 3}, {"point": "Some value: growth despite therapy suggests a resistant organism/ treatment failure and gives AST; correct practice - collect mid-stream urine before antibiotics; note the antibiotic on the form", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mlt2013-case1', 3, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1: Urinary symptoms in a young woman
A 32-year-old woman walks into the casualty department on a weekend with acute dysuria accompanied by increased urinary frequency, low-grade fever, nausea and generalised weakness. Urine microscopy showed the following result: WBCs - numerous; bacteria - ++; epithelial cells - 8; glucose - nil; protein - nil. The physician on duty treated the woman with a course of antibiotic "X" and advised her to submit a mid-stream urine sample for culture on Monday.

4. What is the probable culture and antimicrobial sensitivity outcome? (10 marks)', 'Two outcomes are likely:
(i) If antibiotic X is effective, the culture will show no growth or an insignificant colony count (below about 10^4-10^5 CFU/mL), reported as ''no significant growth''; no sensitivity test is done. This does not rule out the original infection.
(ii) If the organism is resistant to X (or the dose was inadequate), the culture will show significant bacteriuria - 10^5 CFU/mL or more of a single organism, most probably Escherichia coli (pink lactose-fermenting colonies on MacConkey agar, yellow on CLED; indole positive), or less often Klebsiella, Proteus, Enterococcus or Staphylococcus saprophyticus. The disk-diffusion (Kirby-Bauer) sensitivity test interpreted by CLSI breakpoints would then show resistance to drug X, explaining the treatment failure. E. coli from UTIs is often resistant to ampicillin and co-trimoxazole and may produce ESBL (resistance to third-generation cephalosporins), while usually remaining sensitive to drugs such as nitrofurantoin, fosfomycin or the aminoglycosides; the report guides a change of treatment.
A mixed growth of three or more organisms suggests contamination (the sample showed epithelial cells), and a fresh correctly collected sample is requested.', null, '[{"point": "If X is effective: no growth or insignificant growth (below 10^4-10^5 CFU/mL) - report ''no significant growth''; no AST", "marks": 3}, {"point": "If not effective: significant growth (10^5 CFU/mL or more) of a single uropathogen, most likely E. coli (lactose fermenter on MacConkey/ CLED); others Klebsiella, Proteus, Enterococcus, S. saprophyticus", "marks": 4}, {"point": "AST: organism resistant to X (treatment failure), resistance to ampicillin/ co-trimoxazole common, possible ESBL; sensitive drugs e.g. nitrofurantoin, fosfomycin, others per CLSI; mixed growth of 3 or more organisms = contamination, repeat", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mlt2013-case1', 4, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1: Urinary symptoms in a young woman
A 32-year-old woman walks into the casualty department on a weekend with acute dysuria accompanied by increased urinary frequency, low-grade fever, nausea and generalised weakness. Urine microscopy showed the following result: WBCs - numerous; bacteria - ++; epithelial cells - 8; glucose - nil; protein - nil. The physician on duty treated the woman with a course of antibiotic "X" and advised her to submit a mid-stream urine sample for culture on Monday.

5. What is antimicrobial resistance? How does it happen in a typical bacterial cell? Why is it a cause for alarm? (20 marks)', 'Definition: antimicrobial resistance (AMR) is the ability of a micro-organism (bacterium, virus, fungus or parasite) to survive and multiply in the presence of an antimicrobial drug that would normally kill it or stop its growth, so that standard treatment becomes ineffective. It may be intrinsic (natural, e.g. Gram-negative bacteria resisting vancomycin) or acquired.
How it happens in a bacterial cell:
(i) Mechanisms - enzymatic destruction or modification of the drug (beta-lactamases including ESBLs and carbapenemases; aminoglycoside-modifying enzymes); alteration of the drug target (altered penicillin-binding protein PBP2a in MRSA, mutations in DNA gyrase giving quinolone resistance, methylation of ribosomes giving macrolide resistance); reduced entry of the drug (loss or change of outer-membrane porins); active pumping out of the drug by efflux pumps; and use of an alternative (bypass) metabolic pathway (e.g. resistance to sulphonamides and trimethoprim).
(ii) Acquisition - spontaneous chromosomal mutation followed by selection; or horizontal gene transfer of resistance genes from other bacteria by conjugation (plasmids - R factors), transformation (uptake of free DNA) and transduction (bacteriophages), helped by transposons and integrons that collect several resistance genes.
(iii) Selection pressure - every exposure to antibiotics kills susceptible bacteria and lets resistant ones survive and multiply: over-prescribing, empirical use without culture, wrong dose or duration, self-medication and over-the-counter sale, incomplete courses, use in animals and agriculture, and poor infection prevention, which spreads resistant strains.
Why it is a cause for alarm: common infections (UTI, pneumonia, typhoid, gonorrhoea, TB - MDR/XDR-TB) become hard or impossible to treat; illness lasts longer, with more complications, disability and deaths (WHO counts AMR among the top global public health threats); hospital stays and costs rise and costlier, more toxic drugs are needed; surgery, caesarean section, organ transplants, cancer chemotherapy and neonatal care become risky; resistant bacteria spread between people, hospitals, animals and countries; and very few new antibiotics are being developed. It needs a One Health response: antimicrobial stewardship, culture-guided treatment, surveillance by laboratories, infection prevention, public education and regulation of antibiotic use.', null, '[{"point": "Definition: ability of a micro-organism to survive and multiply in the presence of an antimicrobial that would normally kill it or stop its growth; intrinsic or acquired", "marks": 4}, {"point": "Mechanisms: enzymatic inactivation (beta-lactamases, ESBL, carbapenemases, aminoglycoside-modifying enzymes); altered target (PBP2a in MRSA, ribosomal/ gyrase mutation); reduced permeability (porin loss); efflux pumps; bypass pathways", "marks": 6}, {"point": "How acquired: chromosomal mutation and selection; horizontal gene transfer - conjugation (plasmids), transformation, transduction; transposons/ integrons; selection pressure from misuse/ overuse in humans and animals, incomplete courses", "marks": 4}, {"point": "Why alarming: common infections become untreatable, higher death and disability, longer stays and cost, threatens surgery, cancer chemotherapy, neonatal care; spreads between people, hospitals and countries; few new antibiotics; WHO priority - One Health action needed", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mlt2013-case1', 5, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'C1Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C1Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'C1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2: Polyuria and polydipsia in a young woman
A 25-year-old woman from Paro presented to the Emergency Department reporting that she was in good health until about 3 weeks ago, when she began experiencing polyuria and polydipsia. She had had an unintentional weight loss of about 3 kg in the past 2 months. Urinalysis revealed a specific gravity of 1.010 (normal 1.005 - 1.030), glucose 3+ and ketones 1+. Her finger-prick glucose on admission was 318 mg/dL. After insulin was started, her finger-prick glucose level improved to 126 mg/dL.

1. What is the woman suffering from? Briefly explain some common causes. (10 marks)', 'She is suffering from diabetes mellitus, most likely type 1 diabetes (insulin-dependent): a young woman with a short history of polyuria and polydipsia, unintentional weight loss, glycosuria, ketonuria and a random glucose of 318 mg/dL that responded to insulin. (Ketonuria warns of a risk of diabetic ketoacidosis.)
Common causes:
- Type 1 diabetes: autoimmune destruction of the insulin-producing beta cells of the pancreas, leading to absolute insulin deficiency; genetic susceptibility (HLA-DR3/DR4) with environmental triggers such as viral infections.
- Type 2 diabetes: insulin resistance with relative insulin deficiency; risk factors are obesity (especially abdominal), physical inactivity, unhealthy diet, family history, increasing age and ethnicity.
- Gestational diabetes: hyperglycaemia first found in pregnancy.
- Other specific types: diseases of the pancreas (pancreatitis, cancer, cystic fibrosis), drugs (corticosteroids, some antipsychotics), endocrine disorders (Cushing''s syndrome, acromegaly, phaeochromocytoma), and monogenic forms (MODY).', null, '[{"point": "Diabetes mellitus, most likely type 1 (young, short history, weight loss, ketonuria, high glucose, needs insulin)", "marks": 4}, {"point": "Causes: type 1 - autoimmune destruction of pancreatic beta cells (genetic HLA risk, possible viral trigger); type 2 - insulin resistance with relative insulin deficiency (obesity, inactivity, family history, age); others - gestational, pancreatic disease, drugs (steroids), endocrine disorders (Cushing''s), monogenic", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mlt2013-case2', 1, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2: Polyuria and polydipsia in a young woman
A 25-year-old woman from Paro presented to the Emergency Department reporting that she was in good health until about 3 weeks ago, when she began experiencing polyuria and polydipsia. She had had an unintentional weight loss of about 3 kg in the past 2 months. Urinalysis revealed a specific gravity of 1.010 (normal 1.005 - 1.030), glucose 3+ and ketones 1+. Her finger-prick glucose on admission was 318 mg/dL. After insulin was started, her finger-prick glucose level improved to 126 mg/dL.

2. What does the presence of glucose in the urine signify? What are ketones, and why do they appear in the urine of some individuals suffering from this condition? (15 marks)', 'Glucose in urine (glycosuria): normally all filtered glucose is reabsorbed in the proximal tubules (by SGLT transporters). When the blood glucose exceeds the renal threshold (about 160-180 mg/dL, about 10 mmol/L), the transport maximum is exceeded and glucose spills into the urine. Glycosuria therefore signifies hyperglycaemia - here, poorly controlled (untreated) diabetes. Glucose in the urine draws water with it (osmotic diuresis), causing polyuria and, in turn, thirst (polydipsia). Other causes of glycosuria are renal glycosuria (low threshold), pregnancy and treatment with SGLT2 inhibitors.
Ketones (ketone bodies): acetoacetate, beta-hydroxybutyrate and acetone, made in the liver mitochondria from acetyl-CoA derived from fatty acid oxidation. They are normally used as fuel by muscle and brain during fasting.
Why they appear in urine: in insulin deficiency (type 1 diabetes) glucose cannot enter muscle and fat cells, so the body behaves as if starving. Low insulin with high glucagon increases lipolysis; large amounts of free fatty acids reach the liver and are oxidised to acetyl-CoA faster than it can enter the citric acid cycle, so it is diverted to ketone bodies. When production exceeds use, ketone levels in blood rise (ketonaemia) and they are excreted in urine (ketonuria) and acetone in the breath (fruity smell). Ketones are acids, so marked ketosis leads to metabolic acidosis - diabetic ketoacidosis, a medical emergency. Urine dipsticks (sodium nitroprusside, Rothera''s test) detect acetoacetate and acetone but not beta-hydroxybutyrate. Ketonuria can also occur in starvation, prolonged vomiting and very low-carbohydrate diets.', null, '[{"point": "Glycosuria: blood glucose above the renal threshold (about 180 mg/dL, 10 mmol/L) - tubular reabsorption (SGLT) saturated; signifies hyperglycaemia (uncontrolled diabetes); other causes - renal glycosuria, pregnancy, SGLT2 inhibitors; causes osmotic diuresis (polyuria)", "marks": 5}, {"point": "Ketones: acetoacetate, beta-hydroxybutyrate and acetone - made in the liver from fatty acids", "marks": 4}, {"point": "Why: insulin deficiency - cells cannot use glucose, lipolysis increases, fatty acids oxidised to acetyl-CoA in excess - ketogenesis; production exceeds use, ketonaemia then ketonuria; warns of diabetic ketoacidosis; detected by nitroprusside dipstick (acetoacetate/acetone)", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mlt2013-case2', 2, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2: Polyuria and polydipsia in a young woman
A 25-year-old woman from Paro presented to the Emergency Department reporting that she was in good health until about 3 weeks ago, when she began experiencing polyuria and polydipsia. She had had an unintentional weight loss of about 3 kg in the past 2 months. Urinalysis revealed a specific gravity of 1.010 (normal 1.005 - 1.030), glucose 3+ and ketones 1+. Her finger-prick glucose on admission was 318 mg/dL. After insulin was started, her finger-prick glucose level improved to 126 mg/dL.

3. Mention some common complications following this condition. (5 marks)', 'Acute complications: diabetic ketoacidosis (DKA); hyperosmolar hyperglycaemic state; hypoglycaemia due to insulin or tablets; frequent infections (UTI, skin, TB, candidiasis). Chronic microvascular complications: diabetic retinopathy (blindness), cataract; diabetic nephropathy (proteinuria, chronic kidney disease); peripheral and autonomic neuropathy. Chronic macrovascular complications: coronary heart disease and myocardial infarction, stroke, peripheral arterial disease. Diabetic foot ulcers and gangrene leading to amputation; poor wound healing; complications in pregnancy.', null, '[{"point": "Acute: diabetic ketoacidosis, hyperosmolar hyperglycaemic state, hypoglycaemia (treatment), infections", "marks": 2}, {"point": "Chronic microvascular: retinopathy, nephropathy, neuropathy; macrovascular: coronary heart disease, stroke, peripheral vascular disease; diabetic foot/ amputation", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mlt2013-case2', 3, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2: Polyuria and polydipsia in a young woman
A 25-year-old woman from Paro presented to the Emergency Department reporting that she was in good health until about 3 weeks ago, when she began experiencing polyuria and polydipsia. She had had an unintentional weight loss of about 3 kg in the past 2 months. Urinalysis revealed a specific gravity of 1.010 (normal 1.005 - 1.030), glucose 3+ and ketones 1+. Her finger-prick glucose on admission was 318 mg/dL. After insulin was started, her finger-prick glucose level improved to 126 mg/dL.

4. (i) How would you confirm the condition? (5 marks) (ii) Mention the significance of fasting and post-prandial specimens. (10 marks) (15 marks)', '(i) Confirmation: the finger-prick values are screening results; diagnosis is confirmed with venous plasma glucose measured in the laboratory (fluoride-oxalate tube), using WHO/ADA criteria - fasting plasma glucose 126 mg/dL (7.0 mmol/L) or more; or plasma glucose 200 mg/dL (11.1 mmol/L) or more 2 hours after a 75 g oral glucose load (OGTT); or HbA1c 6.5% (48 mmol/mol) or more; or a random plasma glucose 200 mg/dL or more in a patient with classic symptoms (as in this woman). Without symptoms, an abnormal result is repeated on another day. Type 1 diabetes is supported by islet autoantibodies (GAD65, IA-2, ZnT8), a low C-peptide and the presence of ketones; urine glucose and ketones, electrolytes and blood gases assess DKA.
(ii) Fasting specimen: collected after an overnight fast of 8-10 hours (water allowed). It reflects the basal glucose level maintained by the liver under basal insulin and is the standard sample for diagnosis: below 100 mg/dL normal, 100-125 mg/dL impaired fasting glucose (prediabetes), 126 mg/dL or more diabetes. It is also used to adjust long-acting insulin or tablets.
Post-prandial specimen: collected exactly 2 hours after the start of a normal meal (or after 75 g glucose in the OGTT). It shows how well the body disposes of a glucose load (the insulin response). Values below 140 mg/dL are normal, 140-199 mg/dL impaired glucose tolerance, 200 mg/dL or more diabetes. It detects early diabetes and impaired glucose tolerance missed by the fasting value, and shows how well meal-time treatment controls glucose. Both samples must be correctly timed, labelled with the time, and collected in fluoride tubes (or separated quickly), because glycolysis lowers glucose by about 5-7% per hour in whole blood.', null, '[{"point": "(i) Confirmation by laboratory plasma glucose (not finger prick alone): fasting plasma glucose 126 mg/dL (7.0 mmol/L) or more; 2-h glucose 200 mg/dL (11.1 mmol/L) or more in 75 g OGTT; HbA1c 6.5% (48 mmol/mol) or more; random 200 mg/dL or more with classic symptoms; repeat if no symptoms; type 1 support - autoantibodies (GAD), low C-peptide, ketones", "marks": 5}, {"point": "(ii) Fasting: 8-10 h without calories; reflects basal (hepatic) glucose and basal insulin; normal below 100 mg/dL, 100-125 impaired fasting glucose, 126+ diabetes; used for diagnosis and monitoring", "marks": 5}, {"point": "(ii) Post-prandial (2 h after a meal or 75 g glucose): shows ability to handle a glucose load/ insulin response; detects diabetes or impaired glucose tolerance (140-199) missed by fasting values; monitors treatment; correct timing and fluoride tube", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mlt2013-case2', 4, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2: Polyuria and polydipsia in a young woman
A 25-year-old woman from Paro presented to the Emergency Department reporting that she was in good health until about 3 weeks ago, when she began experiencing polyuria and polydipsia. She had had an unintentional weight loss of about 3 kg in the past 2 months. Urinalysis revealed a specific gravity of 1.010 (normal 1.005 - 1.030), glucose 3+ and ketones 1+. Her finger-prick glucose on admission was 318 mg/dL. After insulin was started, her finger-prick glucose level improved to 126 mg/dL.

5. How would you advise a patient already on treatment who wants to have a blood test? (5 marks)', 'For a fasting glucose test: fast overnight for 8-10 hours (plain water is allowed); come early in the morning; do not take the morning insulin or diabetes tablets until the fasting sample has been taken (unless the doctor advises otherwise), and bring the medicine and some food so that you can take them immediately afterwards - this avoids hypoglycaemia. For a post-prandial test: take your usual medicine and usual breakfast, note the time you started eating, and give the sample exactly 2 hours later; do not eat in between. Tell the laboratory staff the time of your last meal and medicine dose so that it is written on the request form. Avoid heavy exercise, smoking and unusual meals before the test. An HbA1c test can be done at any time without fasting. Know the signs of hypoglycaemia (sweating, shaking, confusion) and carry sugar or sweets; never stop treatment for several days before a test.', null, '[{"point": "Fasting test: overnight fast 8-10 h, water allowed; come early in the morning; delay morning insulin/ tablets until after the fasting sample (as the doctor advises) and bring food and medicine - avoid hypoglycaemia", "marks": 2.5}, {"point": "Post-prandial: take usual medicine and usual meal, sample exactly 2 h after the start of the meal; tell the staff the time of the last dose and meal; HbA1c needs no fasting; avoid heavy exercise/ smoking before; know hypoglycaemia symptoms, carry sugar", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mlt2013-case2', 5, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'C2Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C2Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Before starting and after finishing work in a biological safety cabinet, the work surface should be wiped with', null, 'Work surfaces in a biosafety cabinet are decontaminated with a suitable disinfectant (e.g. 70% ethanol, or hypochlorite followed by water/alcohol) before and after use.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Normal saline', false, 1), ('B', 'Xylene', false, 2), ('C', 'Distilled water only', false, 3), ('D', '70% ethanol or another suitable disinfectant', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
commit;

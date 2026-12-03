-- ME Paper III (Technical, Medical Laboratory Technology): BCSE 2012, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'medical-laboratory-technology', 'Medical Laboratory Technology' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'medical-laboratory-technology') is null then raise exception 'unknown specialisation medical-laboratory-technology'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Meningococci is', null, 'Meningococcus is the common name of Neisseria meningitidis, a Gram-negative diplococcus that causes meningococcal meningitis and septicaemia.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Streptococcus pneumoniae', false, 1), ('B', 'Staphylococci', false, 2), ('C', 'Haemophilus influenzae', false, 3), ('D', 'Neisseria meningitidis', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Of those listed below, the BEST method for detecting motility is', null, 'The hanging-drop preparation lets living bacteria be seen moving in a drop of fluid; a Gram stain kills and fixes the cells.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Gram stain.', false, 1), ('B', 'hanging drop.', true, 2), ('C', 'coverslip.', false, 3), ('D', 'supravital.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Escherichia coli usually grow on MacConkey agar exhibiting', null, 'E. coli ferments lactose, so on MacConkey agar it forms pink (lactose-fermenting) colonies; swarming is Proteus, and a green metallic sheen is seen on EMB agar.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'swarming', false, 1), ('B', 'pink periphery and a blue-black center', false, 2), ('C', 'black colonies with a green metallic sheen', false, 3), ('D', 'pink colonies', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A well-controlled Gram stain would be useful in identifying', null, 'Gonorrhoea (urethral discharge in men) is diagnosed by Gram-negative intracellular diplococci in pus cells; rabies is a virus, TB needs ZN stain, amoebic dysentery a wet mount.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'tuberculosis', false, 1), ('B', 'gonorrhea', true, 2), ('C', 'amoebic dysentery', false, 3), ('D', 'rabies', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Following are serious complications related to post Streptococcal infections', null, 'Post-streptococcal (Streptococcus pyogenes) complications are acute glomerulonephritis and rheumatic fever.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Glomerulonephritis', true, 1), ('B', 'Cushing’s syndrome', false, 2), ('C', 'None of the above', false, 3), ('D', 'Diabetes and blood pressure', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following are non fermentative bacteria', null, 'Pseudomonas aeruginosa is a non-fermenter (oxidative, non-lactose fermenting); E. coli and Klebsiella ferment lactose; S. aureus ferments glucose and mannitol.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Escherichia coli', false, 1), ('B', 'Staphylococcus aureus', false, 2), ('C', 'Klebsiella pneumoniae', false, 3), ('D', 'Pseudomonas aeruginosa', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The function of reverse transcriptase in retro-virus is to', null, 'Reverse transcriptase is an RNA-dependent DNA polymerase that copies the viral RNA genome into DNA, which is then integrated into the host genome.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Convert tRNA to mRNA', false, 1), ('B', 'Convert DNA to RNA', false, 2), ('C', 'Convert mRNA to proteins', false, 3), ('D', 'Convert RNA to DNA', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The recent pandemic of influenza or swine origin flu is caused by the following', null, 'Influenza viruses, including the swine-origin influenza A (H1N1) virus of the 2009 pandemic, belong to the family Orthomyxoviridae.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Orthomyxo virus', true, 1), ('B', 'Paramyxo virus', false, 2), ('C', 'Picorna virus', false, 3), ('D', 'Parvo virus', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The scientific name of hook worm is', null, 'Ancylostoma duodenale (and Necator americanus) are the human hookworms; Ascaris is the roundworm and Fasciola hepatica the liver fluke.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Ascaris lumbricoides', false, 1), ('B', 'Fasciola hepatica', false, 2), ('C', 'None of the above', false, 3), ('D', 'Ancylostoma duodenale', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'An asexual life cycle of malaria parasites occurs in', null, 'The asexual cycle (schizogony - in liver and red cells) takes place in man, the intermediate host; the sexual cycle (gametogony, sporogony) takes place in the female Anopheles mosquito.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Mosquitoes', false, 1), ('B', 'Man', true, 2), ('C', 'Stagnant waters', false, 3), ('D', 'Both man and mosquitoes', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Toll Like Receptors (TLR) belongs to', null, 'Toll-like receptors are pattern-recognition receptors of innate immunity that recognise conserved microbial molecules (PAMPs).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'None of them', false, 1), ('B', 'Innate immunity', true, 2), ('C', 'Both', false, 3), ('D', 'Acquired immunity', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Immune cells like CD4 cells are', null, 'CD4 cells are T-helper lymphocytes; CD4 is a surface glycoprotein and the receptor used by HIV.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Lymphocytes', true, 1), ('B', 'Neutrophils', false, 2), ('C', 'All of the above', false, 3), ('D', 'Antigens', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The specific gravity of urine and total solids are measured by a', null, 'A refractometer measures the refractive index of urine, which relates to its total dissolved solids and gives the specific gravity.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Photometer', false, 1), ('B', 'coulometer.', false, 2), ('C', 'refractometer.', true, 3), ('D', 'polarimeter.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following are diagnostically significant urinary crystals?', null, 'Cystine crystals (hexagonal plates) are always abnormal and indicate cystinuria; urate, oxalate and carbonate crystals are often seen in normal urine.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Oxalate', false, 1), ('B', 'Calcium carbonate', false, 2), ('C', 'Cystine', true, 3), ('D', 'Urate', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Abnormal fat catabolism produces', null, 'When fat is broken down excessively (starvation, uncontrolled diabetes), excess acetyl-CoA forms ketone bodies - acetoacetate, beta-hydroxybutyrate and acetone.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ketone bodies', true, 1), ('B', 'orthostatic proteinuria', false, 2), ('C', 'alimentary glycosuria', false, 3), ('D', 'emotional glycosuria', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which one of the following is NOT a serum enzyme test used for testing liver function?', null, 'Creatine (phospho)kinase is a muscle enzyme used for heart and skeletal muscle damage, not liver function; ALP, ALT (GPT) and LDH are used in liver panels.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Lactate dehydrogenase (LDH)', false, 1), ('B', 'Alkaline phosphatase', false, 2), ('C', 'Creatine phosphokinase (CPK)', true, 3), ('D', 'Alanine aminotransferase (glutamic pyruvic transaminase (GPT))', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The basic diluting fluid used for automated hematology procedures is', null, 'Automated cell counters use an isotonic diluent so that red cells keep their normal size and shape during counting.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Hypotonic', false, 1), ('B', 'Osmotic', false, 2), ('C', 'Hypertonic', false, 3), ('D', 'Isotonic', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Eosinophils are associated with', null, 'Eosinophils increase in allergic (atopic) conditions such as asthma and hay fever, and in parasitic infections.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'mononucleosis.', false, 1), ('B', 'toxic states.', false, 2), ('C', 'allergies.', true, 3), ('D', 'infections.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Variation in the size of red blood cells is called', null, 'Anisocytosis is variation in red cell size (shown by the RDW); poikilocytosis is variation in shape, hypochromia reduced colour.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Poikilocytosis', false, 1), ('B', 'Anisocytosis', true, 2), ('C', 'Hypochromia', false, 3), ('D', 'Polychromatophilia', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'An individual whose genotype is AO is mated with an individual of genotype BO. Their offspring may be of blood groups', null, 'AO x BO gives AB, AO (group A), BO (group B) and OO (group O) - each with a chance of 1 in 4.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'O, B', false, 1), ('B', 'A, B, AB, O', true, 2), ('C', 'A, O', false, 3), ('D', 'A, B', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A "Bombay" individual normally possesses', null, 'Bombay (Oh) individuals lack the H antigen (no A, B or H) and have strong anti-A, anti-B and anti-H, so they can receive only Oh blood.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'anti-H', true, 1), ('B', 'anti-D', false, 2), ('C', 'anti-Kell', false, 3), ('D', 'anti-Lu(a)', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Sickle cell anemia is due to an abnormality in a patient''s', null, 'Sickle cell anaemia is due to haemoglobin S - a single amino-acid change (valine for glutamic acid) in the beta-globin chain.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Hemoglobin', true, 1), ('B', 'Serum', false, 2), ('C', 'Red cell maturation', false, 3), ('D', 'Plasma', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Most chemical anticoagulants prevent blood from clotting by removing', null, 'EDTA, citrate and oxalate prevent clotting by binding (removing) ionised calcium, which is needed for coagulation; heparin acts through antithrombin instead.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Vitamin K', false, 1), ('B', 'Fibrinogen', false, 2), ('C', 'Ionized calcium', true, 3), ('D', 'Prothrombin', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Dehydration in histopathological tissue processing is achieved by', null, 'Tissues are dehydrated through ascending grades of alcohol (e.g. 70%, 90%, absolute) before clearing in xylene and embedding in paraffin wax.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Increasing Distilled water and paraffin wax', false, 1), ('B', 'Increasing strengths of alcohol', true, 2), ('C', 'Xylene', false, 3), ('D', 'Decreasing strengths of alcohol', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In cytology, a cytocentrifuge is used to process', null, 'A cytocentrifuge (e.g. Cytospin) concentrates the cells of small volumes of low-cellularity fluids such as CSF onto a slide.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Large amount of body fluids', false, 1), ('B', 'A large amount of tissues', false, 2), ('C', 'Cervical smears', false, 3), ('D', 'Small amount of body fluids', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The renal threshold of glucose is', null, 'Glucose appears in the urine when blood glucose exceeds the renal threshold of about 180 mg/dL (10 mmol/L).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Around 180 mg/dL', true, 1), ('B', 'Around 100 mg/dL', false, 2), ('C', 'Less than 50 mg/dL', false, 3), ('D', 'Around 80 mg/dL', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Describe the biological importance of enzymes and coenzymes', 'Enzymes are biological catalysts, mostly proteins, that speed up chemical reactions in living cells by lowering the activation energy, without being used up. They are highly specific for their substrates, work under mild conditions (37 °C, near-neutral pH) and can be regulated (allosteric control, feedback inhibition, covalent modification, induction). Biological importance: they make metabolism possible - digestion of food (amylase, pepsin, lipase), release of energy (glycolysis, Krebs cycle), synthesis of proteins, lipids and nucleic acids (DNA and RNA polymerases), blood clotting, removal of toxins (liver enzymes), defence (lysozyme) and signal transduction. Without enzymes these reactions would be far too slow to sustain life.
Coenzymes are small non-protein organic molecules that bind to an enzyme (the apoenzyme) to form the active holoenzyme. They carry electrons, atoms or chemical groups between reactions. Most come from B vitamins: NAD+ and NADP+ (niacin) and FAD/ FMN (riboflavin) in oxidation-reduction; coenzyme A (pantothenic acid) in acyl transfer; thiamine pyrophosphate (B1) in decarboxylation; pyridoxal phosphate (B6) in transamination; biotin in carboxylation. Lack of a vitamin therefore reduces enzyme activity and causes deficiency diseases (beriberi, pellagra). Metal ions (Zn, Mg, Fe) act as inorganic cofactors.
Laboratory importance: enzymes released from damaged tissues are diagnostic markers (ALT/ AST for liver, CK and troponin for heart, amylase/ lipase for pancreas, ALP for bone and biliary tract), and enzymes are used as reagents (glucose oxidase, cholesterol oxidase, Taq polymerase in PCR, enzymes in ELISA).', null, '[{"point": "Enzymes: biological catalysts (proteins) that lower activation energy, specific, work at body temperature/ pH; control metabolism (digestion, energy, DNA replication), regulation (allosteric, feedback), defence, clotting", "marks": 2}, {"point": "Coenzymes: non-protein organic cofactors (mostly from B vitamins - NAD+, FAD, CoA, TPP, PLP) that carry electrons/ groups and are needed for enzyme activity; apoenzyme + coenzyme = holoenzyme; deficiency diseases", "marks": 2}, {"point": "Clinical/ laboratory importance: serum enzymes as markers (ALT, AST, ALP, CK, amylase, lipase), enzymatic reagents (glucose oxidase, PCR polymerase), enzyme drugs and inhibitors", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'S1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'S1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Distinguish between colorimeter and spectrophotometer', 'Both instruments measure how much light of a chosen wavelength a solution absorbs, and use the Beer-Lambert law (absorbance is proportional to concentration) to find the concentration of a substance. They differ as follows:
- Wavelength selection: a colorimeter uses coloured glass or gelatin filters, which pass a broad band of light (about 20-50 nm); a spectrophotometer uses a monochromator (prism or diffraction grating) that gives a narrow band (1-10 nm) at any wavelength set.
- Range: a colorimeter works only in the visible range (about 400-700 nm) with a tungsten lamp; a spectrophotometer covers the ultraviolet (deuterium lamp, about 200-400 nm) and visible ranges, and some the infrared.
- Accuracy: a spectrophotometer is more sensitive, specific and accurate and can measure at the absorption peak; it can scan a whole absorption spectrum. A colorimeter is less precise.
- Cuvettes: glass cuvettes are enough for a colorimeter; quartz cuvettes are needed for UV work in a spectrophotometer.
- Uses and cost: the colorimeter is simple, cheap and portable, suitable for routine coloured end-point tests (haemoglobin, glucose, urea, protein); the spectrophotometer is costlier and is used for UV methods (NADH/ NADPH at 340 nm in enzyme assays), kinetic assays, nucleic acid measurement (260 nm) and research.', null, '[{"point": "Both measure absorbance of a coloured solution (Beer-Lambert law); colorimeter selects light with coloured glass filters - broad band, visible range only (about 400-700 nm)", "marks": 2}, {"point": "Spectrophotometer uses a monochromator (prism or diffraction grating) - narrow band, any selected wavelength, visible and UV (deuterium lamp) and sometimes IR; more accurate, sensitive and specific; can scan a spectrum", "marks": 2}, {"point": "Cost/ use: colorimeter simple, cheap, portable for routine tests (Hb, glucose by colour reaction); spectrophotometer costlier, needs quartz cuvettes for UV, used for enzyme kinetics, NADH at 340 nm, research", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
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
  values ('ME', 'short_answer', 'Write about identification characters of Entamoeba coli from stool specimen with a neat labeled diagram', 'Entamoeba coli is a non-pathogenic commensal amoeba of the large intestine. Its presence shows that the person has swallowed faecally contaminated food or water. It must be distinguished from the pathogenic E. histolytica.
Laboratory methods: saline and iodine wet mounts of fresh stool, formol-ether concentration for cysts, and permanent stains (trichrome or iron-haematoxylin) to see nuclear detail.
Cyst (the stage usually seen in formed stool): spherical, 10-35 µm (usually 15-25 µm); mature cyst has up to 8 nuclei (sometimes 16); each nucleus has a large, eccentric karyosome and coarse, irregular peripheral chromatin; chromatoid bodies (when present) are splinter-like with pointed or ragged ends; immature cysts may show a large glycogen mass that stains brown with iodine.
Trophozoite (in diarrhoeic stool): 15-50 µm; sluggish, non-progressive movement with short, blunt pseudopodia; granular, ''dirty'' cytoplasm with many vacuoles containing bacteria and yeasts but no red cells; a single nucleus with an eccentric karyosome and coarse peripheral chromatin.
Differences from E. histolytica: E. histolytica cysts have at most 4 nuclei with a small central karyosome and fine even chromatin, and rounded (cigar-shaped) chromatoid bars; its trophozoites move actively in one direction and may contain ingested red cells.
Labelled diagram (to be drawn): (1) mature cyst - cyst wall, eight nuclei, eccentric karyosome, coarse peripheral chromatin, splinter-shaped chromatoid body; (2) trophozoite - ectoplasm, endoplasm with food vacuoles containing bacteria, blunt pseudopodium, single nucleus with eccentric karyosome.', null, '[{"point": "Cyst: 10-35 µm (usually 15-25), spherical, up to 8 nuclei (mature), nuclei with large eccentric karyosome and coarse irregular peripheral chromatin; chromatoid bodies splinter-like with pointed/ ragged ends; glycogen mass in young cysts", "marks": 2}, {"point": "Trophozoite: 15-50 µm, sluggish non-directional motility with short blunt pseudopodia, granular ''dirty'' vacuolated cytoplasm with bacteria/ yeasts but no RBCs; one nucleus with eccentric karyosome", "marks": 1.5}, {"point": "Methods and differentiation: saline and iodine wet mounts, concentration (formol-ether), permanent stain (trichrome/ iron-haematoxylin); differs from E. histolytica (max 4 nuclei, central small karyosome, fine even chromatin, rounded chromatoid bars, ingested RBCs); non-pathogenic commensal - indicator of faecal contamination; labelled diagram", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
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
  values ('ME', 'short_answer', 'Write about the life cycle of the AIDS virus with a clear labeled diagram and describe its pathogenesis in humans.', 'HIV (human immunodeficiency virus), the cause of AIDS, is a retrovirus (genus Lentivirus). The virion has a lipid envelope with glycoproteins gp120 and gp41, a cone-shaped capsid (p24) containing two copies of single-stranded RNA and the enzymes reverse transcriptase, integrase and protease.
Life cycle in a CD4 cell (T-helper cells, macrophages, dendritic cells):
1. Attachment: gp120 binds the CD4 receptor and then a co-receptor (CCR5 or CXCR4).
2. Fusion and entry: gp41 fuses the viral envelope with the cell membrane and the capsid enters the cytoplasm.
3. Uncoating and reverse transcription: reverse transcriptase copies the RNA into double-stranded DNA (error-prone, so the virus mutates rapidly).
4. Integration: the viral DNA enters the nucleus and integrase inserts it into the host chromosome as a provirus (latent reservoir).
5. Transcription and translation: host RNA polymerase makes viral mRNA and genomic RNA; viral proteins are made.
6. Assembly and budding: new virions assemble at the cell membrane and bud off, taking an envelope.
7. Maturation: viral protease cleaves the polyproteins, making the virion infectious. (Each step is a target of antiretroviral drugs.)
Labelled diagram (to be drawn): host CD4 cell with CD4 receptor and co-receptor, virion attaching, fusion, uncoating, RNA to DNA, nucleus with integrated provirus, mRNA, protein synthesis, assembly and a budding virion.
Pathogenesis: HIV is transmitted by sexual contact, infected blood and needles, and from mother to child. In acute infection (2-4 weeks) there is high viraemia and a flu-like illness; the virus spreads to lymph nodes and gut lymphoid tissue, where many CD4 cells are destroyed. Antibodies and cytotoxic T-cells partly control it, and a long clinical latency (years) follows, during which the virus keeps replicating and CD4 counts fall steadily through direct killing, apoptosis, immune activation and destruction of lymphoid tissue. When the CD4 count falls below 200 cells/µL, or an AIDS-defining illness appears, the patient has AIDS: opportunistic infections (tuberculosis, Pneumocystis pneumonia, oral and oesophageal candidiasis, cryptococcal meningitis, toxoplasmosis, CMV) and tumours (Kaposi sarcoma, lymphoma), wasting and HIV dementia. Antiretroviral therapy suppresses the virus and allows CD4 recovery.', null, '[{"point": "Structure/ life cycle: HIV, a retrovirus (lentivirus) - two copies of RNA, reverse transcriptase, integrase, protease, envelope gp120/ gp41; attachment of gp120 to CD4 and co-receptor CCR5/ CXCR4, fusion (gp41), uncoating, reverse transcription to DNA, integration as provirus, transcription and translation, assembly, budding and maturation by protease", "marks": 2.5}, {"point": "Pathogenesis: transmission (sexual, blood, mother-to-child); acute infection with high viraemia; spread to lymph nodes; progressive destruction of CD4 T-cells, clinical latency; AIDS when CD4 < 200/µL or AIDS-defining illness - opportunistic infections (TB, PCP, candidiasis, cryptococcus, CMV) and tumours (Kaposi sarcoma, lymphoma)", "marks": 2}, {"point": "Labelled diagram described (steps 1-7 with host cell, CD4, co-receptor, nucleus, provirus, budding virion)", "marks": 0.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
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
  values ('ME', 'passage', 'Case 1
A 52-year-old obese woman is seen by her physician. She complains of perineal itching. A pelvic exam reveals that the woman has a white discharge that is collected and sent for culture and identification. Additionally, the woman is instructed to collect a midstream clean catch urine specimen. The urine is sent to the laboratory for a routine urinalysis and the following results are obtained:
Physical testing: Yellow, cloudy with no odor
Chemical testing: Glucose = 500 mg/dL, Clinitest = 500 mg/dL; Bilirubin = negative, Ketones = negative, Protein = negative, Urobilinogen = normal, Nitrite = negative, Specific gravity = 1.015, pH 5.0, Leucocyte = positive
Microscopic analysis: RBC = 0-2/hpf, WBC = 10-15/hpf, seen in clumps; Casts = 0-2 hyaline; Epithelial cells = many, squamous epithelial cells seen; Bacteria = negative; Crystals = few urates; Yeast = moderate

1. Identify the abnormal findings. (10 marks)', 'Abnormal findings: (1) cloudy appearance; (2) glucose 500 mg/dL by reagent strip, confirmed as 500 mg/dL by Clinitest (marked glycosuria); (3) leucocyte esterase positive; (4) WBC 10-15/hpf, in clumps (normal 0-5/hpf); (5) many squamous epithelial cells; (6) moderate yeast.
Normal findings: yellow colour, no odour, specific gravity 1.015, pH 5.0, negative protein, ketones, bilirubin and nitrite, normal urobilinogen, RBC 0-2/hpf, 0-2 hyaline casts, few urate crystals (normal in acid urine) and no bacteria.', null, '[{"point": "Physical: cloudy (turbid) urine", "marks": 1}, {"point": "Chemical: glucose 500 mg/dL on reagent strip and Clinitest (glycosuria); leucocyte esterase positive", "marks": 3}, {"point": "Microscopy: WBC 10-15/hpf in clumps (normal 0-5); many squamous epithelial cells; moderate yeast", "marks": 4}, {"point": "States that the other results are normal (SG, pH, protein, ketones, bilirubin, urobilinogen, nitrite, bacteria, RBC 0-2, few hyaline casts, few urates)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mlt2012-case1', 1, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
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
  values ('ME', 'passage', 'Case 1
A 52-year-old obese woman is seen by her physician. She complains of perineal itching. A pelvic exam reveals that the woman has a white discharge that is collected and sent for culture and identification. Additionally, the woman is instructed to collect a midstream clean catch urine specimen. The urine is sent to the laboratory for a routine urinalysis and the following results are obtained:
Physical testing: Yellow, cloudy with no odor
Chemical testing: Glucose = 500 mg/dL, Clinitest = 500 mg/dL; Bilirubin = negative, Ketones = negative, Protein = negative, Urobilinogen = normal, Nitrite = negative, Specific gravity = 1.015, pH 5.0, Leucocyte = positive
Microscopic analysis: RBC = 0-2/hpf, WBC = 10-15/hpf, seen in clumps; Casts = 0-2 hyaline; Epithelial cells = many, squamous epithelial cells seen; Bacteria = negative; Crystals = few urates; Yeast = moderate

2. What results suggest that the woman has a vaginitis? (8 marks)', 'The clinical picture of perineal itching and a white vaginal discharge points to vaginitis. In the urine, moderate yeast together with many squamous epithelial cells and WBCs in clumps (positive leucocyte esterase) shows that vaginal secretions containing yeast and inflammatory cells have entered the specimen. The nitrite test is negative and no bacteria are seen, so the white cells are not from a bacterial urinary tract infection but from inflammation of the vagina and vulva.', null, '[{"point": "Clinical: perineal itching and white discharge", "marks": 2}, {"point": "Urine: yeast (moderate) with many squamous epithelial cells and clumped WBCs/ positive leucocyte esterase - genital (vaginal) contamination", "marks": 4}, {"point": "Against UTI: nitrite negative, no bacteria - leucocytes come from the vagina, not a bacterial UTI", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mlt2012-case1', 2, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
A 52-year-old obese woman is seen by her physician. She complains of perineal itching. A pelvic exam reveals that the woman has a white discharge that is collected and sent for culture and identification. Additionally, the woman is instructed to collect a midstream clean catch urine specimen. The urine is sent to the laboratory for a routine urinalysis and the following results are obtained:
Physical testing: Yellow, cloudy with no odor
Chemical testing: Glucose = 500 mg/dL, Clinitest = 500 mg/dL; Bilirubin = negative, Ketones = negative, Protein = negative, Urobilinogen = normal, Nitrite = negative, Specific gravity = 1.015, pH 5.0, Leucocyte = positive
Microscopic analysis: RBC = 0-2/hpf, WBC = 10-15/hpf, seen in clumps; Casts = 0-2 hyaline; Epithelial cells = many, squamous epithelial cells seen; Bacteria = negative; Crystals = few urates; Yeast = moderate

3. What is the most likely cause of the vaginitis? (7 marks)', 'The most likely cause is Candida albicans (vulvovaginal candidiasis). Itching with a thick white (curd-like) discharge and yeast cells in the urine are typical, and diabetes and obesity are well-known predisposing factors. The laboratory confirms it by a wet mount or 10% KOH/ Gram stain of the discharge showing budding yeast cells and pseudohyphae, and by culture on Sabouraud dextrose agar with identification (germ tube test positive for C. albicans).', null, '[{"point": "Candida albicans - vulvovaginal candidiasis (yeast infection)", "marks": 4}, {"point": "Reasons/ confirmation: thick white discharge, itching, yeast in urine; predisposed by diabetes and obesity; culture of discharge on Sabouraud agar, KOH/ Gram stain showing budding yeast and pseudohyphae, germ tube test", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 7,
    756, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mlt2012-case1', 3, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 4.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
A 52-year-old obese woman is seen by her physician. She complains of perineal itching. A pelvic exam reveals that the woman has a white discharge that is collected and sent for culture and identification. Additionally, the woman is instructed to collect a midstream clean catch urine specimen. The urine is sent to the laboratory for a routine urinalysis and the following results are obtained:
Physical testing: Yellow, cloudy with no odor
Chemical testing: Glucose = 500 mg/dL, Clinitest = 500 mg/dL; Bilirubin = negative, Ketones = negative, Protein = negative, Urobilinogen = normal, Nitrite = negative, Specific gravity = 1.015, pH 5.0, Leucocyte = positive
Microscopic analysis: RBC = 0-2/hpf, WBC = 10-15/hpf, seen in clumps; Casts = 0-2 hyaline; Epithelial cells = many, squamous epithelial cells seen; Bacteria = negative; Crystals = few urates; Yeast = moderate

4. What results indicate that the urine was not a midstream clean catch? (8 marks)', 'The presence of many squamous epithelial cells is the main sign: these cells come from the vulva and vagina (and distal urethra) and appear in large numbers when the genital area is not cleaned and the labia are not held apart, or when the first part of the stream is collected. The moderate yeast and the WBCs in clumps (with a positive leucocyte esterase but negative nitrite and no bacteria) also come from the vaginal discharge rather than the bladder. A properly collected midstream clean-catch sample (after cleaning, with the labia separated, collecting the middle of the stream) - or a catheter sample if needed - should be requested.', null, '[{"point": "Many squamous epithelial cells - from vulva/ vagina, the main marker of contamination", "marks": 4}, {"point": "Yeast and clumped WBCs from vaginal discharge; leucocyte esterase positive without nitrite/ bacteria; advise proper collection (cleaning, separating labia, midstream) or catheter sample", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mlt2012-case1', 4, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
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
  values ('ME', 'passage', 'Case 1
A 52-year-old obese woman is seen by her physician. She complains of perineal itching. A pelvic exam reveals that the woman has a white discharge that is collected and sent for culture and identification. Additionally, the woman is instructed to collect a midstream clean catch urine specimen. The urine is sent to the laboratory for a routine urinalysis and the following results are obtained:
Physical testing: Yellow, cloudy with no odor
Chemical testing: Glucose = 500 mg/dL, Clinitest = 500 mg/dL; Bilirubin = negative, Ketones = negative, Protein = negative, Urobilinogen = normal, Nitrite = negative, Specific gravity = 1.015, pH 5.0, Leucocyte = positive
Microscopic analysis: RBC = 0-2/hpf, WBC = 10-15/hpf, seen in clumps; Casts = 0-2 hyaline; Epithelial cells = many, squamous epithelial cells seen; Bacteria = negative; Crystals = few urates; Yeast = moderate

5. What is the most likely diagnosis for this woman? (7 marks)', 'The most likely diagnosis is diabetes mellitus, probably type 2 (a 52-year-old obese woman, marked glycosuria with no ketonuria), which is undiagnosed or poorly controlled, complicated by vulvovaginal candidiasis. The diabetes must be confirmed by blood tests: fasting plasma glucose of 126 mg/dL (7.0 mmol/L) or more, a random plasma glucose of 200 mg/dL (11.1 mmol/L) or more with symptoms, a 2-hour OGTT value of 200 mg/dL or more, or HbA1c of 6.5% or more.', null, '[{"point": "Diabetes mellitus (probably type 2 - age 52, obese; no ketones) - undiagnosed/ uncontrolled", "marks": 4}, {"point": "With vulvovaginal candidiasis as its complication; confirm diabetes by fasting plasma glucose ≥ 126 mg/dL, random ≥ 200 with symptoms, OGTT, HbA1c ≥ 6.5%", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 7,
    756, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mlt2012-case1', 5, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'C1Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 4.0, 1 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
A 52-year-old obese woman is seen by her physician. She complains of perineal itching. A pelvic exam reveals that the woman has a white discharge that is collected and sent for culture and identification. Additionally, the woman is instructed to collect a midstream clean catch urine specimen. The urine is sent to the laboratory for a routine urinalysis and the following results are obtained:
Physical testing: Yellow, cloudy with no odor
Chemical testing: Glucose = 500 mg/dL, Clinitest = 500 mg/dL; Bilirubin = negative, Ketones = negative, Protein = negative, Urobilinogen = normal, Nitrite = negative, Specific gravity = 1.015, pH 5.0, Leucocyte = positive
Microscopic analysis: RBC = 0-2/hpf, WBC = 10-15/hpf, seen in clumps; Casts = 0-2 hyaline; Epithelial cells = many, squamous epithelial cells seen; Bacteria = negative; Crystals = few urates; Yeast = moderate

6. How does this diagnosis explain the presence of the glucose in the urine? (10 marks)', 'Normally glucose is freely filtered by the glomeruli and almost completely reabsorbed in the proximal convoluted tubule by sodium-glucose co-transporters, so the urine contains no detectable glucose. Reabsorption has an upper limit (the tubular maximum); it is exceeded when the blood glucose rises above the renal threshold of about 180 mg/dL (10 mmol/L).
In diabetes mellitus, insulin resistance and relative insulin deficiency prevent glucose from entering the tissues, so the blood glucose rises above the renal threshold; the excess filtered glucose cannot be reabsorbed and spills into the urine (glycosuria). The Clinitest (copper reduction) result equals the glucose oxidase strip result, confirming that the reducing substance is glucose and not another sugar. Glucose in the urine draws water with it (osmotic diuresis, polyuria), and the sugar-rich urine and genital secretions favour the growth of Candida, which explains the vaginitis.', null, '[{"point": "Normally glucose is filtered and completely reabsorbed in the proximal tubule (SGLT transporters); urine glucose negative", "marks": 3}, {"point": "In diabetes, insulin deficiency/ resistance raises blood glucose above the renal threshold (~180 mg/dL); filtered load exceeds tubular maximum (Tm) - glucose spills into urine", "marks": 4}, {"point": "Clinitest = strip result confirms the reducing substance is glucose; glycosuria also favours Candida growth (sugar-rich urine and secretions) and causes osmotic diuresis", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mlt2012-case1', 6, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'C1Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
A group "A" man marries a group "AB" woman. The man''s father is group "O".

1. What are the possible ABO groups of children produced from this mating? (10 marks)', 'The man is group A and his father is group O (genotype OO), so the man must have received an O gene from his father: his genotype is AO. The woman is group AB (genotype AB).
Punnett square (man A or O x woman A or B): A + A = AA (group A); A + B = AB (group AB); O + A = AO (group A); O + B = BO (group B).
Possible children: group A (1/2, i.e. 50%), group AB (1/4, 25%) and group B (1/4, 25%). A group O child is not possible because the mother always gives A or B.', null, '[{"point": "Man is group A with an O father, so his genotype is AO; woman AB has genotype AB", "marks": 3}, {"point": "Punnett square: AA, AB, AO, BO", "marks": 3}, {"point": "Children: group A (AA, AO) 50%, group AB 25%, group B 25%; group O not possible", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mlt2012-case2', 1, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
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
  values ('ME', 'passage', 'Case 2
A group "A" man marries a group "AB" woman. The man''s father is group "O".

2. The woman is Rh negative and the man is Rh positive. The man''s mother was also Rh negative. What is the chance that their offspring will be Rh negative? (10 marks)', 'Rh negative means the D antigen is absent (genotype dd). The woman is dd. The man is Rh positive, but his mother was Rh negative (dd) and gave him a d gene, so he must be heterozygous, Dd.
Dd x dd gives Dd (Rh positive) and dd (Rh negative) in equal numbers. So each child has a 1 in 2 (50%) chance of being Rh negative - and a 50% chance of being Rh positive, which can sensitise the Rh-negative mother and lead to haemolytic disease of the fetus and newborn.', null, '[{"point": "Rh negative = dd; man Rh positive with an Rh-negative (dd) mother must be heterozygous Dd", "marks": 4}, {"point": "Dd x dd gives Dd and dd in equal proportion", "marks": 3}, {"point": "Chance of an Rh-negative child = 1/2 (50%) for each pregnancy (and 50% Rh-positive - risk of HDFN)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mlt2012-case2', 2, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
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
  values ('ME', 'passage', 'Case 2
A group "A" man marries a group "AB" woman. The man''s father is group "O".

3. Because the pregnancy is high risk, the woman wants her husband to donate blood for her. Give two reasons why this is not a good idea. (10 marks)', '1. The husband is Rh (D) positive and the woman is Rh negative. A transfusion of his red cells would expose her to the D antigen and could make her form anti-D, which would cross the placenta and destroy the red cells of an Rh-positive baby (haemolytic disease of the fetus and newborn) in this and future pregnancies, and would make finding compatible blood for her harder.
2. The baby inherits half of its antigens from the father. Transfusing the husband''s blood would sensitise the woman to his other red cell antigens (for example E, Kell), HLA and platelet antigens; the resulting IgG antibodies can cross the placenta and cause haemolytic disease of the newborn or neonatal alloimmune thrombocytopenia, and can cause reactions to later transfusions (also of platelets) and difficulties in cross-matching.
Other reasons: directed donations are not safer than volunteer donations - family donors may feel pressure and hide risk factors; and blood from relatives carries a risk of transfusion-associated graft-versus-host disease, so it must be irradiated. ABO- and Rh-compatible, fully screened blood from the blood bank should be used.', null, '[{"point": "Husband is Rh (D) positive - his red cells would immunise the Rh-negative woman to anti-D (and other antigens), harming this and future pregnancies (HDFN)", "marks": 4}, {"point": "The fetus carries the father''s antigens: transfusion of his red cells, platelets or white cells sensitises her to paternal red cell, HLA and platelet antigens - antibodies can cross the placenta (HDFN, neonatal alloimmune thrombocytopenia) and complicate cross-matching", "marks": 4}, {"point": "Other points: directed donation is not safer (pressure, may hide risk), TA-GVHD risk with related donors needs irradiation, ABO/ Rh compatible screened blood from the blood bank is preferred", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mlt2012-case2', 3, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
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
  values ('ME', 'passage', 'Case 2
A group "A" man marries a group "AB" woman. The man''s father is group "O".

4. During the pregnancy, the woman experienced a fetomaternal bleed and was given Rh immune globulin. Post delivery, she is re-evaluated and it is found that she has developed a weak Anti-D and an Anti-E. Is she a candidate for Rh immune globulin now? (10 marks)', 'Probably yes. A weak anti-D found within weeks of an antenatal dose of Rh immune globulin is most likely passive anti-D - the injected antibody still circulating (it can be detected for up to about 8-12 weeks) - and not anti-D made by her own immune system. A woman with passive anti-D is not sensitised and should still receive postpartum Rh immune globulin (within 72 hours of delivery) if the baby is D positive, with the dose adjusted to the size of the fetomaternal haemorrhage.
The anti-E is different: Rh immune globulin contains only anti-D, so anti-E must be an immune alloantibody she formed against the baby''s E antigen (from the father). It does not prevent giving RhIG, but it must be recorded, she must receive E-negative blood if transfused, and future pregnancies must be monitored for haemolytic disease due to anti-E.
Rh immune globulin would not be useful only if the anti-D were shown to be her own immune anti-D (already actively immunised).', null, '[{"point": "Weak anti-D soon after antenatal RhIG is most likely passive (from the injected RhIG), not active immunisation - she is not yet sensitised", "marks": 4}, {"point": "So yes, she is still a candidate for postpartum RhIG if the baby is D positive (within 72 h), with a dose based on the size of the fetomaternal bleed", "marks": 4}, {"point": "Anti-E is an immune alloantibody (RhIG contains only anti-D) - it does not stop RhIG but needs follow-up, E-negative blood and monitoring in future pregnancies; RhIG is not given if she is already actively immunised to D", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Distinguishing passive from immune anti-D after antenatal RhIG (titre, timing) is given in general terms following BSH anti-D prophylaxis guidance: laboratory expert to confirm."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mlt2012-case2', 4, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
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
  values ('ME', 'passage', 'Case 2
A group "A" man marries a group "AB" woman. The man''s father is group "O".

5. What could be done to aid in determining this? (10 marks)', '1. Check the history and records: the date and dose of the antenatal RhIG and the result of her antibody screen before it was given. If the screen was negative before RhIG and the anti-D appeared after it, the anti-D is very likely passive.
2. Quantify and follow the anti-D: passive anti-D is usually weak (low titre, for example 4 or less, or a low concentration in IU/mL) and declines over the following weeks; immune anti-D is usually stronger and rises. Repeat testing on a later sample helps. Identify the other antibody (anti-E) with an antibody identification panel.
3. Test the baby: cord blood ABO and D typing and a direct antiglobulin test (DAT) - RhIG is needed only if the baby is D positive.
4. Measure the fetomaternal haemorrhage: a rosette screening test followed by a Kleihauer-Betke (acid elution) test or flow cytometry to estimate the volume of fetal blood in the mother''s circulation and calculate the dose of RhIG (a standard dose covers a bleed of a set volume of fetal red cells).
5. Consult the blood transfusion specialist; when it cannot be decided whether the anti-D is passive or immune, guidelines advise giving RhIG, because it does no harm and may prevent sensitisation.', null, '[{"point": "Review history and records: date and dose of antenatal RhIG, antibody screen before RhIG (negative?), any earlier pregnancies/ transfusions", "marks": 3}, {"point": "Laboratory: anti-D titration/ quantification - passive anti-D is weak (low titre, e.g. ≤ 4, < 0.2 IU/mL) and falls over time; repeat sample later; IgG only; antibody identification panel for anti-E", "marks": 4}, {"point": "Baby: cord blood D typing and DAT; quantify fetomaternal haemorrhage (rosette screening test, Kleihauer-Betke acid elution or flow cytometry) to calculate RhIG dose; if in doubt, give RhIG", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Distinguishing passive from immune anti-D after antenatal RhIG (titre, timing) is given in general terms following BSH anti-D prophylaxis guidance: laboratory expert to confirm."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mlt2012-case2', 5, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'C2Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C2Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Persistent infection with which human papillomavirus types causes about 70% of cervical cancers?', null, 'HPV 16 and 18 are the high-risk types responsible for about 70% of cervical cancers (WHO); types 6 and 11 cause genital warts. Quadrivalent vaccine covers 6, 11, 16 and 18.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'HPV 31 and 33', false, 1), ('B', 'HPV 1 and 2', false, 2), ('C', 'HPV 16 and 18', true, 3), ('D', 'HPV 6 and 11', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In internal quality control, a single control result outside the mean ± 3SD limits on a Levey-Jennings chart violates the Westgard rule:', null, 'The 1-3s rule rejects a run when one control exceeds ±3SD (usually random error); 1-2s is a warning rule, 2-2s and R-4s need two results.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'R-4s', false, 1), ('B', '1-3s', true, 2), ('C', '1-2s', false, 3), ('D', '2-2s', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In agarose gel electrophoresis of DNA, fragments separate from each other mainly according to their:', null, 'All DNA has a similar charge-to-mass ratio (negative phosphate backbone) and moves towards the anode; the gel acts as a sieve, so smaller fragments move faster.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Size (length in base pairs)', true, 1), ('B', 'Optical density', false, 2), ('C', 'Base sequence', false, 3), ('D', 'Colour', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'According to the WHO laboratory manual for the examination of human semen (6th edition, 2021), the lower reference limit for sperm concentration is about:', null, 'The WHO 2021 manual gives the 5th-centile lower reference limit of sperm concentration as 16 x 10^6/mL (15 x 10^6/mL in the 2010 edition).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '100 million per mL', false, 1), ('B', '200 million per mL', false, 2), ('C', '16 million per mL', true, 3), ('D', '1 million per mL', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
commit;

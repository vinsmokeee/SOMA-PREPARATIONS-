-- ME Paper III (Technical, Medical Laboratory Technology): BCSE 2011, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'medical-laboratory-technology', 'Medical Laboratory Technology' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'medical-laboratory-technology') is null then raise exception 'unknown specialisation medical-laboratory-technology'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following bacteria causes scarlet fever?', null, 'Scarlet fever is caused by erythrogenic (pyrogenic) exotoxin-producing strains of Streptococcus pyogenes (group A streptococcus).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Streptococcus pyogenes', true, 1), ('B', 'Pseudomonas aeruginosa', false, 2), ('C', 'All of the above', false, 3), ('D', 'Staphylococcus aureus', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The basic difference between Gram-positive and Gram-negative bacteria shown by the Gram reaction is in their', null, 'The Gram reaction depends on the cell wall: a thick peptidoglycan layer retains crystal violet (Gram-positive); a thin layer with an outer membrane loses it (Gram-negative).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Metabolism', false, 1), ('B', 'Lipopolysaccharides', false, 2), ('C', 'Biochemical reactions', false, 3), ('D', 'Cell wall', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following bacteria is most efficient in neutralising gastric acidity?', null, 'H. pylori produces large amounts of urease, which splits urea into ammonia that neutralises the acid around it, letting it live in the stomach.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Helicobacter pylori', true, 1), ('B', 'Escherichia coli', false, 2), ('C', 'Salmonella Typhi', false, 3), ('D', 'Acinetobacter baumannii', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following are capsule-forming bacteria?', null, 'Klebsiella pneumoniae (polysaccharide) and Bacillus anthracis (poly-D-glutamic acid) form capsules, and many E. coli strains have capsular K antigens (e.g. K1).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Klebsiella pneumoniae', false, 1), ('B', 'All of the above', true, 2), ('C', 'Bacillus anthracis', false, 3), ('D', 'Escherichia coli', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Hib vaccine given to children in our country protects against', null, 'Hib vaccine (part of the pentavalent vaccine) protects against Haemophilus influenzae type b, a cause of meningitis and pneumonia in young children.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Streptococcus pneumoniae', false, 1), ('B', 'Haemophilus influenzae', true, 2), ('C', 'Neisseria meningitidis', false, 3), ('D', 'Mycobacterium tuberculosis', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following viruses is a rhabdovirus?', null, 'Rabies virus is a bullet-shaped rhabdovirus (genus Lyssavirus); polio is a picornavirus, measles a paramyxovirus and rotavirus a reovirus.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Rota virus', false, 1), ('B', 'Measles virus', false, 2), ('C', 'Rabies virus', true, 3), ('D', 'Polio virus', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following viruses causes the so-called avian flu?', null, 'Avian (bird) flu in humans is mainly caused by highly pathogenic influenza A H5N1.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'H1N1-2008', false, 1), ('B', 'All of the above', false, 2), ('C', 'H5N1', true, 3), ('D', 'Influenza virus type B', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'HIV has the following genome:', null, 'HIV is a retrovirus with a single-stranded RNA genome (two copies) that is reverse-transcribed into DNA.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'DNA virus', false, 1), ('B', 'RNA virus', true, 2), ('C', 'tRNA virus', false, 3), ('D', 'None of the above', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The scientific name of roundworm is', null, 'The common roundworm is Ascaris lumbricoides; Ancylostoma duodenale is a hookworm and Fasciola hepatica a liver fluke.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Ancylostoma duodenale', false, 1), ('B', 'Ascaris lumbricoides', true, 2), ('C', 'None of the above', false, 3), ('D', 'Fasciola hepatica', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Elephantiasis is a severe lymphatic disease caused by the following parasite:', null, 'Lymphatic filariasis (elephantiasis) is caused by filarial worms such as Wuchereria bancrofti and Brugia malayi, spread by mosquitoes.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'LD bodies', false, 1), ('B', 'African sleeping sickness worms', false, 2), ('C', 'Filarial worms', true, 3), ('D', 'Guinea worms', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following immunity is non-specific?', null, 'Innate immunity (skin, phagocytes, complement, NK cells) is non-specific; acquired immunity is specific to an antigen.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Both', false, 1), ('B', 'None of them', false, 2), ('C', 'Acquired immunity', false, 3), ('D', 'Innate immunity', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Immune cells like T cells recognise foreign antigens through', null, 'T cells are selected to tell self from non-self: through their T-cell receptor they recognise foreign peptide presented on self MHC molecules.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'None of the above', false, 1), ('B', 'Recognition of antibodies', false, 2), ('C', 'Differentiation of self and non-self antigens', true, 3), ('D', 'Recognition of auto-antigens', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The following immune cells are essential for monitoring treatment in HIV/AIDS patients:', null, 'The CD4 (T-helper) cell count is used to stage HIV infection and monitor antiretroviral treatment, together with viral load.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'CD4 cells', true, 1), ('B', 'Plasma cells', false, 2), ('C', 'Lymphocytes', false, 3), ('D', 'Leucocytes', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The process of synthesis of proteins from amino acids is called', null, 'Translation is the synthesis of a polypeptide from amino acids on ribosomes, guided by mRNA; transcription makes RNA from DNA.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Translation', true, 1), ('B', 'Replication', false, 2), ('C', 'None of the above', false, 3), ('D', 'Transcription', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following are universal blood recipients?', null, 'AB Rh-positive people have no anti-A, anti-B or anti-D antibodies, so they can receive red cells of any ABO/ Rh group: universal recipients.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Blood group B+ individuals', false, 1), ('B', 'Blood group A+ individuals', false, 2), ('C', 'Blood group O+ individuals', false, 3), ('D', 'Blood group AB+ individuals', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The following enzyme is an indicator of liver damage during toxic or viral hepatitis:', null, 'ALT is mainly in liver cells; it rises sharply in acute viral or toxic hepatitis and is the most liver-specific transaminase.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Glucokinase', false, 1), ('B', 'Creatine kinase (CK)', false, 2), ('C', 'Lactate dehydrogenase (LDH)', false, 3), ('D', 'Alanine transaminase (ALT)', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Enzymes with different physical properties but catalysing the same characteristic reaction are known as', null, 'Isoenzymes (isozymes), e.g. LDH1-LDH5 and CK-MB/ MM/ BB, catalyse the same reaction but differ in structure, charge and tissue distribution.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Catalysts', false, 1), ('B', 'Isoenzymes', true, 2), ('C', 'Co-factors', false, 3), ('D', 'Proteins', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The process of breakdown of glycogen to glucose is called', null, 'Glycogenolysis is the breakdown of glycogen to glucose (glucose-1-phosphate); glycogenesis makes glycogen and gluconeogenesis makes glucose from non-carbohydrates.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Glycogenolysis', true, 1), ('B', 'Gluconeogenesis', false, 2), ('C', 'Glycogenesis', false, 3), ('D', 'None of the above', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The primary structure of proteins is composed of an arrangement of', null, 'The primary structure of a protein is the sequence of amino acids joined by peptide bonds.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Amino acids', true, 1), ('B', 'Nucleic acids', false, 2), ('C', 'Monosaccharides', false, 3), ('D', 'Lipoproteins', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The prothrombin time (PT) and activated partial thromboplastin time (aPTT) are prolonged in which of the following conditions?', null, 'Vitamin K is needed to make factors II, VII, IX and X, so its deficiency prolongs both PT and aPTT.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'All of the above conditions', false, 1), ('B', 'Cancers of skin', false, 2), ('C', 'Vitamin B deficiency', false, 3), ('D', 'Vitamin K deficiency', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on blood.

a) What is the composition of blood? (3 marks)', 'a) Blood is a fluid connective tissue made of plasma and formed elements.
Plasma (about 55% of blood volume) is a straw-coloured fluid: about 90-92% water; plasma proteins (albumin - osmotic pressure and transport; globulins - antibodies and transport; fibrinogen - clotting); electrolytes (Na+, K+, Cl-, HCO3-, Ca2+); nutrients (glucose, amino acids, lipids, vitamins); hormones and enzymes; dissolved gases; and waste products such as urea, uric acid and creatinine.
Formed elements (about 45%, the haematocrit): red blood cells (about 4.5-5.5 x 10^12/L in men, slightly less in women), containing haemoglobin; white blood cells (4-11 x 10^9/L) - neutrophils, lymphocytes, monocytes, eosinophils and basophils; and platelets (150-400 x 10^9/L).', null, '[{"point": "Plasma about 55%: water about 90-92%, plasma proteins (albumin, globulins, fibrinogen), electrolytes, nutrients (glucose, amino acids, lipids), hormones, gases, wastes (urea, creatinine) (1.5)", "marks": 1.5}, {"point": "Formed elements about 45%: red cells (about 4.5-5.5 x 10^12/L), white cells (4-11 x 10^9/L: neutrophils, lymphocytes, monocytes, eosinophils, basophils), platelets (150-400 x 10^9/L) (1.5)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mlt2011-s1', 1, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'S1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on blood.

b) Describe some of its essential functions. (2 marks)', 'b) Functions:
1. Transport - red cells carry oxygen from the lungs to tissues and carbon dioxide back; plasma carries nutrients, hormones, heat and wastes to the kidneys and liver.
2. Defence - white cells destroy microbes by phagocytosis and produce antibodies (immunity).
3. Haemostasis - platelets and clotting factors stop bleeding.
4. Regulation - buffers (bicarbonate, proteins) keep pH about 7.35-7.45; blood distributes heat to regulate body temperature; plasma proteins and electrolytes maintain osmotic pressure and fluid balance.', null, '[{"point": "Transport: O2 and CO2 (haemoglobin), nutrients, hormones, wastes to kidneys/ liver (1)", "marks": 1}, {"point": "Protection and regulation (any two): defence by WBC and antibodies, clotting by platelets and coagulation factors, regulation of pH (buffers), body temperature and fluid/ osmotic balance (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mlt2011-s1', 2, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'S1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Write about the following tests for syphilis carried out in your laboratory.

a) The RPR test. (2.5 marks)', 'a) RPR (rapid plasma reagin) test - a non-treponemal screening test for syphilis. Principle: patients with syphilis make ''reagin'' antibodies against lipoidal material (cardiolipin) released from damaged cells and the treponemes; the antigen is a cardiolipin-lecithin-cholesterol suspension with fine charcoal particles. Procedure: serum (or plasma) is spread in a circle on a plastic-coated card, a drop of antigen is added and the card is rotated for about 8 minutes at about 100 rpm; visible black clumps (flocculation) = reactive, a smooth grey suspension = non-reactive. Reactive sera are titrated (1:2, 1:4, ...); the titre falls after successful treatment, so RPR is used for screening and follow-up. Limitations: biological false positives (pregnancy, autoimmune disease, malaria, leprosy, viral infections, old age), false negatives in very early or late syphilis and the prozone effect; a reactive RPR must be confirmed by a treponemal test.', null, '[{"point": "RPR = rapid plasma reagin: a non-treponemal screening test detecting reagin (anti-cardiolipin/ lipoidal) antibodies; antigen of cardiolipin-lecithin-cholesterol with charcoal particles (1)", "marks": 1}, {"point": "Procedure and reading: serum mixed with antigen on a card, rotated about 8 minutes (about 100 rpm); black clumps (flocculation) = reactive; semi-quantitative titre for monitoring treatment (1)", "marks": 1}, {"point": "Limits: biological false positives (pregnancy, autoimmune disease, malaria, leprosy, old age), prozone; reactive results need a treponemal test (0.5)", "marks": 0.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mlt2011-s2', 1, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'S2a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S2a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Write about the following tests for syphilis carried out in your laboratory.

b) The TPHA test. (2.5 marks)', 'b) TPHA (Treponema pallidum haemagglutination assay) - a specific treponemal test. Principle: preserved avian or sheep red cells sensitised with T. pallidum antigens agglutinate in the presence of specific anti-treponemal antibodies. Procedure: serum is diluted (e.g. 1:20 in absorbing diluent, giving 1:80 in the well) and mixed with test cells and, in a parallel well, with unsensitised control cells in a U-well microtitre plate; after about 45-60 minutes a smooth mat (carpet) of cells = positive, a compact button = negative, and agglutination with control cells means a non-specific result. TPHA confirms a reactive RPR; it usually stays positive for life even after treatment, so it is not used to monitor therapy.', null, '[{"point": "TPHA = Treponema pallidum haemagglutination assay: treponemal (specific) confirmatory test; red cells coated with T. pallidum antigen agglutinate with specific antibodies (1)", "marks": 1}, {"point": "Procedure and reading: diluted serum (e.g. 1:80) with test cells and unsensitised control cells in a microtitre plate; mat/ carpet = positive, compact button = negative; stays positive for life, so not for monitoring (1.5)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mlt2011-s2', 2, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'S2b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S2b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on blood donation.

a) Why are voluntary blood donors safer than replacement or remunerated (paid) blood donors? (2.5 marks)', 'a) Voluntary non-remunerated donors give blood freely to help others. They have no reason to hide risk behaviour or illness, so they answer the donor questionnaire honestly and defer themselves when unwell; regular voluntary donors are tested repeatedly and are a known, healthy group. As a result they have the lowest rates of transfusion-transmissible infections (HIV, hepatitis B, hepatitis C, syphilis). Replacement (family) donors give under pressure to replace blood used by a relative and paid donors give for money, so both may conceal risk factors or illness, and paid donors may donate too often and become anaemic. WHO therefore recommends that all blood come from voluntary unpaid donors.', null, '[{"point": "Voluntary unpaid (especially regular) donors give for altruistic reasons, have no reason to hide risk behaviour and answer the donor questionnaire honestly (1)", "marks": 1}, {"point": "Lowest prevalence of transfusion-transmissible infections (HIV, hepatitis B and C, syphilis); replacement donors are pressured by families and paid donors motivated by money - more likely to conceal risks/ donate too often; WHO aims at 100% voluntary unpaid donation (1.5)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mlt2011-s3', 1, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'S3a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S3a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on blood donation.

b) Discuss some ways in which you would encourage voluntary blood donation in your health centre. (2.5 marks)', 'b) To encourage voluntary donation I would: run awareness and education sessions in the community, schools, colleges, offices and monasteries, explaining that donation is safe and helps save lives; organise regular and mobile blood donation drives with institutions, the armed forces and youth groups; mark World Blood Donor Day (14 June) with events; form a donor club and keep a donor register, with phone/ SMS reminders to regular donors; recognise donors with certificates, badges and public appreciation; make donation convenient (suitable hours, short waiting time) and give good donor care (refreshments, caring staff, safe procedure); involve local leaders, religious figures and the media; and inform donors confidentially of their test results and health benefits such as a free check of haemoglobin and blood group.', null, '[{"point": "Ways (any five, 0.5 each): awareness/ education campaigns (radio, social media, schools, monasteries); blood donation drives at colleges, offices, armed forces; World Blood Donor Day (14 June) events; donor clubs/ registry with reminders; recognition (certificates, badges, appreciation); convenient times/ mobile sessions; good donor care and safety; involving religious and community leaders, youth groups; feedback on test results (2.5)", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mlt2011-s3', 2, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'S3b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S3b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on histopathology.

a) Describe the steps involved in the processing of tissue for histopathological examination. (3 marks)', 'a) Steps of tissue processing (paraffin method):
1. Fixation - the specimen is placed promptly in 10% neutral buffered formalin (about 10-20 times its volume) for 6-24 hours to preserve structure and prevent autolysis; it is then grossed and thin slices are put in labelled cassettes.
2. Dehydration - water is removed with ascending grades of ethanol (e.g. 70%, 80%, 95%, then absolute alcohol several changes).
3. Clearing - the alcohol is replaced by a clearing agent miscible with both alcohol and wax, usually xylene (or toluene, chloroform); the tissue becomes translucent.
4. Infiltration (impregnation) - the tissue is placed in molten paraffin wax (about 56-60 C) in two or three changes, often under vacuum, so wax fills all spaces.
5. Embedding - the tissue is oriented in a mould filled with molten wax, which is cooled to form a block.
6. Section cutting - 3-5 micrometre sections are cut on a rotary microtome, floated on a warm water bath, picked up on slides and dried, then dewaxed, rehydrated and stained (routinely haematoxylin and eosin) and mounted.', null, '[{"point": "Fixation (10% neutral buffered formalin, adequate volume and time) and grossing; dehydration in ascending grades of alcohol (70% to absolute) (1)", "marks": 1}, {"point": "Clearing (xylene/ toluene/ chloroform) and infiltration/ impregnation with molten paraffin wax (about 56-60 C) (1)", "marks": 1}, {"point": "Embedding into blocks, sectioning with a microtome (about 3-5 micrometres), floating, mounting, dewaxing and staining (H&E) (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mlt2011-s4', 1, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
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
  values ('ME', 'short_answer', 'Answer the following on histopathology.

b) Explain the principle of tissue processing. (2 marks)', 'b) Principle: tissue is too soft to cut thin, so its water is replaced by a supporting medium that becomes solid. Because wax does not mix with water, the replacement is done in steps, each reagent being miscible with the one before and after: alcohol removes water, the clearing agent removes alcohol and dissolves in wax, and molten wax then permeates the tissue and hardens, giving uniform support for thin, even sections.', null, '[{"point": "Principle: water in the fixed tissue is replaced step by step with a medium (paraffin wax) that solidifies, supporting the tissue so thin sections can be cut; each reagent must be miscible with the next (alcohol removes water, clearing agent is miscible with alcohol and wax) (2)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mlt2011-s4', 2, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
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
A 35-year-old male resident of Thimphu reports to the Emergency Department, JDWNRH, with fever, rigor, headache, cold and shivers, back and joint pain, followed by a rise in temperature and sweating. Blood investigations show normal results with an insignificant rise in total leucocytes and eosinophils. There is a low platelet count combined with a low haemoglobin level. Prescription of antibiotics and antipyretics did not improve the patient''s condition even after 48 hours. There is no history of the patient attending a public gathering, but the patient reported dining and drinking water at a common restaurant. The patient had travelled to Gelephu a week ago.

1. Discuss what could possibly have caused the fever in this patient. (15 marks)', 'The most likely cause is malaria.
- History: he travelled a week ago to Gelephu (Sarpang), in Bhutan''s southern foothill belt where malaria transmission has occurred; the incubation period of malaria (about 7-14 days for P. falciparum, 12-17 days for P. vivax) fits.
- Symptoms: the classic paroxysm - a cold stage with chills and rigor, a hot stage with high fever, headache, back and joint pains, then a sweating stage - which is typical of malaria.
- Laboratory: low haemoglobin (destruction of parasitised red cells) and low platelet count, with a near-normal white cell count; these are common in malaria.
- Treatment: no response to antibiotics and antipyretics after 48 hours suggests a non-bacterial cause such as a parasite.
The species could be Plasmodium vivax or P. falciparum; falciparum must be excluded urgently because it can become severe (cerebral malaria, severe anaemia, renal failure).
Differential diagnoses: dengue fever (also found in the southern districts; fever, body pains, low platelets); typhoid (enteric) fever, because he ate and drank at a common restaurant (but onset is usually gradual and antibiotics would often help); scrub typhus and leptospirosis; and viral fevers. Laboratory tests are needed to confirm.', null, '[{"point": "Most likely malaria: travel to Gelephu (malaria-risk southern belt) about a week before, a suitable incubation period; cyclical cold/ rigor, hot and sweating stages; headache, back and joint pain (6)", "marks": 6}, {"point": "Supporting laboratory findings: anaemia (haemolysis of parasitised red cells) and thrombocytopenia with near-normal WBC; no response to antibiotics and antipyretics (4)", "marks": 4}, {"point": "Species: P. falciparum or P. vivax (both occur in Bhutan''s south); falciparum is the dangerous one (2)", "marks": 2}, {"point": "Differential diagnoses considered with reasons: dengue (Gelephu, low platelets), typhoid/ enteric fever (restaurant food and water), scrub typhus, leptospirosis, viral fever (3)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mlt2011-case1', 1, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
A 35-year-old male resident of Thimphu reports to the Emergency Department, JDWNRH, with fever, rigor, headache, cold and shivers, back and joint pain, followed by a rise in temperature and sweating. Blood investigations show normal results with an insignificant rise in total leucocytes and eosinophils. There is a low platelet count combined with a low haemoglobin level. Prescription of antibiotics and antipyretics did not improve the patient''s condition even after 48 hours. There is no history of the patient attending a public gathering, but the patient reported dining and drinking water at a common restaurant. The patient had travelled to Gelephu a week ago.

2. Discuss the other possible tests you would perform, and why. (15 marks)', '1. Peripheral blood smear for malaria parasites (gold standard): a thick film (sensitive, to detect parasites) and a thin film (to identify the species and count parasite density), stained with Giemsa (or Field''s/ Leishman); if negative, repeat every 6-12 hours up to three times, ideally during the fever.
2. Malaria rapid diagnostic test (RDT): detects HRP-2 (P. falciparum) and pLDH/ aldolase (all species) in 15-20 minutes - useful when microscopy is delayed; positive results are confirmed by smear.
3. Tests to rule out other causes: dengue NS1 antigen (first 5 days) and dengue IgM/ IgG, because of fever with low platelets after travel south; blood culture (and Widal or rapid typhoid test) for enteric fever, because of restaurant food and water; scrub typhus IgM; leptospirosis serology; urine routine and culture.
4. Tests to judge severity and guide treatment: full blood count (haemoglobin, platelets, white cells), reticulocytes; liver function tests and bilirubin (haemolysis/ jaundice); urea, creatinine and electrolytes (renal involvement); blood glucose (hypoglycaemia in severe falciparum or with quinine); urine for haemoglobin; and a G6PD test before giving primaquine for P. vivax radical cure.', null, '[{"point": "Peripheral blood smear - thick (detect parasites) and thin (species, parasite density), Giemsa/ Field/ Leishman stain; repeat every 6-12 hours up to 3 times if negative - gold standard (5)", "marks": 5}, {"point": "Malaria rapid diagnostic test (HRP-2 for falciparum, pLDH/ aldolase for pan-species) - quick, confirm species (3)", "marks": 3}, {"point": "Tests for differential diagnoses: dengue NS1 antigen/ IgM; blood culture (and Widal) for typhoid; scrub typhus IgM; leptospirosis tests; with reasons (4)", "marks": 4}, {"point": "Tests for severity and treatment: full blood count, LFT/ bilirubin, renal function, blood glucose, urine (haemoglobinuria), G6PD before primaquine (3)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mlt2011-case1', 2, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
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
A 35-year-old male resident of Thimphu reports to the Emergency Department, JDWNRH, with fever, rigor, headache, cold and shivers, back and joint pain, followed by a rise in temperature and sweating. Blood investigations show normal results with an insignificant rise in total leucocytes and eosinophils. There is a low platelet count combined with a low haemoglobin level. Prescription of antibiotics and antipyretics did not improve the patient''s condition even after 48 hours. There is no history of the patient attending a public gathering, but the patient reported dining and drinking water at a common restaurant. The patient had travelled to Gelephu a week ago.

3. Describe briefly the life cycle of the possible pathogen in the above infection. (20 marks)', 'The pathogen is Plasmodium (P. falciparum or P. vivax). The life cycle needs two hosts: man (intermediate host - asexual cycle) and the female Anopheles mosquito (definitive host - sexual cycle).
In man:
1. Infection - an infected female Anopheles injects sporozoites with its saliva while feeding.
2. Liver (exo-erythrocytic) schizogony - sporozoites reach the liver within about an hour, enter hepatocytes and multiply into a tissue schizont that releases thousands of merozoites into the blood after about 6-15 days (no symptoms in this phase). In P. vivax and P. ovale some sporozoites stay dormant as hypnozoites, which can reactivate and cause relapses months later.
3. Erythrocytic schizogony - merozoites invade red cells and develop into ring forms, trophozoites and schizonts, each schizont releasing new merozoites when the red cell bursts; the cycle repeats every 48 hours (P. vivax, P. falciparum, P. ovale) or 72 hours (P. malariae). The synchronous rupture releases pigment and toxins that cause the paroxysm of chills, fever and sweating, and red-cell destruction causes anaemia. In P. falciparum infected cells stick to small blood vessels (sequestration), causing severe disease.
4. Gametogony - some merozoites develop into male (micro-) and female (macro-) gametocytes, which circulate and are infective to mosquitoes.
In the mosquito (sporogony):
5. When a female Anopheles sucks the blood, gametocytes mature into gametes in its gut; the male gamete fertilises the female (exflagellation and fertilisation) to form a zygote, which becomes a motile ookinete.
6. The ookinete penetrates the stomach wall and forms an oocyst, inside which thousands of sporozoites develop; the oocyst bursts and the sporozoites migrate to the salivary glands (about 10-14 days, depending on temperature), ready to infect the next person.', null, '[{"point": "Definitive host female Anopheles mosquito, intermediate host man; infection by sporozoites from the mosquito''s salivary glands during a bite (3)", "marks": 3}, {"point": "Liver (exo-erythrocytic) schizogony: sporozoites -> hepatocytes -> schizonts -> thousands of merozoites; hypnozoites of P. vivax/ ovale cause relapses (4)", "marks": 4}, {"point": "Erythrocytic schizogony: merozoites invade RBCs -> ring -> trophozoite -> schizont -> merozoites; RBC rupture every 48 h (vivax, falciparum) or 72 h (malariae) causes the fever paroxysm, anaemia (5)", "marks": 5}, {"point": "Gametogony: some merozoites become male and female gametocytes in the blood, taken up by the mosquito (3)", "marks": 3}, {"point": "Sporogony in the mosquito: gametes -> fertilisation -> zygote -> ookinete -> oocyst on the stomach wall -> sporozoites migrate to the salivary glands (about 10-14 days) (5)", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mlt2011-case1', 3, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
You visited a general district laboratory and found the following control chart when you inspected the quality control system for testing of glucose in March 2011. The control chart shows an upward drift of the daily control materials. (Chart: plasma glucose; month March; analyst RD; mean value 6.8 mmol/L; SD 0.2 mmol/L; lines at the mean, +2SD and -2SD with ''take action'' zones beyond them; days 1-31.)

1. Explain what the above chart is called. (8 marks)', 'It is a Levey-Jennings (L-J) control chart - the laboratory form of the Shewhart chart - used for internal quality control of glucose. The result of the control material on each day (run) is plotted against the day, with horizontal lines for the established mean (6.8 mmol/L) and the control limits (here +/-2SD = 7.2 and 6.4 mmol/L, often also +/-1SD and +/-3SD). The chart, read with the Westgard rules, shows whether each run is in control and shows random and systematic errors (shifts and trends) over time.', null, '[{"point": "Levey-Jennings (L-J) control chart (Shewhart chart adapted to the laboratory) for internal quality control (4)", "marks": 4}, {"point": "Explains: daily control results plotted against the run/ day with the mean and +/-1, 2, 3 SD limits, used with Westgard rules to accept or reject runs (4)", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mlt2011-case2', 1, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), '/papers/me/tech3-mlt-2011-qc-chart.png')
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
  values ('ME', 'passage', 'Case 2
You visited a general district laboratory and found the following control chart when you inspected the quality control system for testing of glucose in March 2011. The control chart shows an upward drift of the daily control materials. (Chart: plasma glucose; month March; analyst RD; mean value 6.8 mmol/L; SD 0.2 mmol/L; lines at the mean, +2SD and -2SD with ''take action'' zones beyond them; days 1-31.)

2. Describe the method of how the above chart is plotted. (14 marks)', '1. Establish the target values: analyse a stable control material of one lot (e.g. glucose level 1) together with patients'' samples on at least 20 different days (15-20 runs) while the method is known to be working well, and record the results.
2. Calculate the mean (sum of results / n), the standard deviation (SD = square root of sum (x - mean)^2 / (n - 1)) and the CV (SD / mean x 100). Here the mean is 6.8 mmol/L and the SD 0.2 mmol/L.
3. Calculate the control limits: mean +/- 1SD (6.6-7.0), +/- 2SD (6.4-7.2) and +/- 3SD (6.2-7.4) mmol/L.
4. Draw the chart on graph paper (or in software): the x-axis shows the days or run numbers (1-31) and the y-axis the glucose concentration, scaled to cover at least mean +/- 3SD. Draw a solid line at the mean and lines at the SD limits (shading the zones beyond +/-2SD as ''take action''). Label the test, control level and lot number, units, month, mean, SD and analyst.
5. Each day, run the control with the patients'' samples, plot its result above the day number and join it to the previous point; apply the Westgard rules before releasing patients'' results and write any action taken in a QC log.', null, '[{"point": "Run a stable control material (same lot) with patients'' samples for at least 20 days/ runs (or 15-20) when the system is stable; record results (3)", "marks": 3}, {"point": "Calculate the mean, SD (and CV) of these results, excluding outliers; limits mean +/-1SD, +/-2SD, +/-3SD (e.g. 6.8 +/- 0.4 = 6.4-7.2 for 2SD) (4)", "marks": 4}, {"point": "Draw axes: x = days/ run number (1-31), y = concentration covering mean +/-3SD or more; draw lines for the mean and the SD limits; label analyte, level, lot, month, analyst (4)", "marks": 4}, {"point": "Each day plot the control value, join the points, apply Westgard rules before releasing patient results, record actions (3)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 14,
    1512, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mlt2011-case2', 2, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), '/papers/me/tech3-mlt-2011-qc-chart.png')
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 8.5, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.5, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
You visited a general district laboratory and found the following control chart when you inspected the quality control system for testing of glucose in March 2011. The control chart shows an upward drift of the daily control materials. (Chart: plasma glucose; month March; analyst RD; mean value 6.8 mmol/L; SD 0.2 mmol/L; lines at the mean, +2SD and -2SD with ''take action'' zones beyond them; days 1-31.)

3. How would you interpret the chart to the district laboratory technician? (14 marks)', 'Explanation to the technician:
- Days 1-13: the control results lie on both sides of the mean (about 6.55-7.05 mmol/L), all within the +/-2SD limits - the method was in control, with only acceptable random variation.
- Days 14-25: about twelve consecutive results lie above the mean (about 6.95-7.25 mmol/L), many of them above +1SD (7.0 mmol/L). This is an upward shift/ drift, a systematic error: the 10x rule (ten consecutive results on the same side of the mean) is violated, and the 4-1s rule (four consecutive results beyond +1SD on the same side) is also broken. Each result alone looked ''within limits'', which is why the technician did not act.
- Day 25: the result reached about 7.25 mmol/L, just beyond +2SD - a 1-2s warning which, together with the trend, should have stopped the runs for investigation.
- Days 26-31: the results return around the mean (6.7-6.95 mmol/L), suggesting that something was changed (e.g. new reagent, new control vial or recalibration).
Conclusion: during about days 14-25 patients'' glucose results were probably reported slightly too high (by about 0.2-0.4 mmol/L); those runs should have been rejected, and the cause must be found and documented. The technician should apply Westgard multirules every day, not only the 2SD limits.', null, '[{"point": "Days 1-13: points spread randomly on both sides of the mean within +/-2SD - in control (only random error) (3)", "marks": 3}, {"point": "Days 14-25: about 12 consecutive results above the mean (about 7.0-7.25 mmol/L) - a shift/ upward drift; violates the 10x rule (and 4-1s, several points above +1SD) - systematic error (5)", "marks": 5}, {"point": "Day 25: result at/ just above +2SD (about 7.25) - 1-2s warning; should have triggered investigation; runs should have been rejected under the 10x rule (3)", "marks": 3}, {"point": "Days 26-31: values back around the mean, suggesting the cause was corrected (e.g. new reagent/ calibration); patients'' results during the drift must be reviewed; no -2SD violations (3)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 14,
    1512, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mlt2011-case2', 3, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), '/papers/me/tech3-mlt-2011-qc-chart.png')
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 8.5, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.5, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
You visited a general district laboratory and found the following control chart when you inspected the quality control system for testing of glucose in March 2011. The control chart shows an upward drift of the daily control materials. (Chart: plasma glucose; month March; analyst RD; mean value 6.8 mmol/L; SD 0.2 mmol/L; lines at the mean, +2SD and -2SD with ''take action'' zones beyond them; days 1-31.)

4. Explain the possible causes of the upward drift in the control chart, and the remedies you would suggest to the laboratory technician to bring the results back to normal. (14 marks)', 'Possible causes of an upward (systematic) drift:
1. Reagent - gradual deterioration of the glucose reagent (e.g. GOD-POD reagent exposed to light or warmth), evaporation or contamination of reagent in an open bottle, a new reagent lot used without checking, or wrong storage temperature.
2. Control material - evaporation of the reconstituted control vial (concentration rises over days), use beyond its stability, wrong reconstitution volume, or a new control lot with a different mean.
3. Calibration and instrument - calibration drift or a deteriorated/ wrong calibrator, an ageing photometer lamp or dirty cuvettes/ flow cell, wavelength drift, incubation temperature changed, or a faulty, poorly calibrated pipette or sampling probe delivering more sample.
4. Procedure - a change in operator technique, timing or sample-to-reagent ratio.
Remedies:
- Stop releasing patients'' results when a rule is violated; reject the affected runs.
- Troubleshoot one factor at a time: run a fresh vial of control; prepare fresh reagent (or a new lot, checked against the old); recalibrate with a fresh calibrator; clean cuvettes/ optics, check or replace the lamp, check the incubator/ water-bath temperature and the wavelength; check and calibrate pipettes.
- When the control returns close to the mean and within limits, repeat the patients'' samples analysed during the drift where possible and inform clinicians of any significantly changed results.
- Record the problem and corrective action in the QC log; review the chart daily with Westgard multirules (1-2s warning, 1-3s, 2-2s, R-4s, 4-1s, 10x); carry out preventive maintenance, train staff and take part in external quality assessment.', null, '[{"point": "Reagent causes: deterioration/ contamination/ evaporation of the reagent, new reagent lot not checked, wrong storage (3)", "marks": 3}, {"point": "Control material causes: evaporation or deterioration of reconstituted control, wrong reconstitution, new control lot with a different mean (2)", "marks": 2}, {"point": "Instrument/ calibration causes: calibration drift or wrong calibrator, ageing photometer lamp, dirty cuvette/ optics, wrong temperature, faulty or poorly calibrated pipette/ sampling volume, wavelength drift (3)", "marks": 3}, {"point": "Remedies: stop reporting, investigate step by step - fresh control, fresh reagent, recalibrate, maintenance (lamp, cuvettes, temperature), check pipettes; rerun controls until in control (4)", "marks": 4}, {"point": "After correction: repeat affected patients'' samples and inform clinicians if needed; document; train staff on Westgard rules; EQA participation, preventive maintenance (2)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 14,
    1512, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mlt2011-case2', 4, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), '/papers/me/tech3-mlt-2011-qc-chart.png')
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 8.5, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.5, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'During DNA replication, the enzyme that adds new nucleotides to the growing DNA strand is', null, 'DNA polymerase adds nucleotides in the 5'' to 3'' direction using the parent strand as template; helicase unwinds the helix and ligase joins Okazaki fragments.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Helicase', false, 1), ('B', 'DNA ligase', false, 2), ('C', 'DNA polymerase', true, 3), ('D', 'RNA polymerase', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Beta-thalassaemia major is caused by', null, 'In beta-thalassaemia, mutations reduce (beta+) or abolish (beta0) beta-globin synthesis; excess alpha chains precipitate and cause ineffective erythropoiesis and haemolysis.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Deficiency of vitamin B12', false, 1), ('B', 'Reduced or absent synthesis of beta-globin chains', true, 2), ('C', 'Excess synthesis of beta-globin chains', false, 3), ('D', 'A defect in haem synthesis', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The main purpose of external quality assessment (EQA) in a clinical laboratory is to', null, 'EQA (proficiency testing) checks accuracy by comparing results on identical samples with other laboratories; internal QC checks daily precision and validity of each run.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Replace internal quality control', false, 1), ('B', 'Calibrate the analyser every morning', false, 2), ('C', 'Compare the laboratory''s results on the same samples with those of other laboratories or reference values', true, 3), ('D', 'Check the day-to-day precision of each run before results are released', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Haemoglobin is a conjugated protein because its globin chains are bound to a non-protein prosthetic group, which is', null, 'Each globin chain carries a haem group (iron-protoporphyrin), so haemoglobin is a chromoprotein (conjugated protein).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Phosphate', false, 1), ('B', 'Cholesterol', false, 2), ('C', 'Glucose', false, 3), ('D', 'Haem', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In microcytic hypochromic anaemia, such as iron deficiency anaemia, the red cell indices show', null, 'Microcytic means MCV below about 80 fL (adult reference about 80-100 fL) and hypochromic means low MCH/ MCHC; MCV above 100 fL is macrocytic (e.g. B12/ folate deficiency).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'MCV below about 80 fL with low MCH', true, 1), ('B', 'MCV above 100 fL with normal MCH', false, 2), ('C', 'Normal MCV with high MCHC', false, 3), ('D', 'MCV above 100 fL with hypersegmented neutrophils', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
commit;

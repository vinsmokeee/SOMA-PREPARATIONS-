-- ME Paper III (Technical, Microbiology): BCSE 2011, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'microbiology', 'Microbiology' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'microbiology') is null then raise exception 'unknown specialisation microbiology'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A pilus is', null, 'Pili (fimbriae) are thin protein (pilin) appendages that attach bacteria to host cells and surfaces; sex pili also take part in conjugation.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'microbiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Microbiology): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Microbiology", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'microbiology'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A form of storage granule within the cell', false, 1), ('B', 'Always present on a cell that has the ability to form a capsule', false, 2), ('C', 'Generally composed of sugars', false, 3), ('D', 'A long thin protein rod that is used for adhesion', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Bacteria can be said to have a NOSE because', null, 'Through chemotaxis bacteria sense chemicals with membrane receptors and swim towards attractants and away from repellents.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'microbiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Microbiology): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Microbiology", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'microbiology'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'They have a special structure on one end or side of the cell that contains a primitive "brain" to process odors', false, 1), ('B', 'They are able to detect chemicals and to move towards desirable ones and away from harmful ones', true, 2), ('C', 'Their flagella have special detectors in them that help a bacterium move towards desirable chemicals and away from undesirable ones', false, 3), ('D', 'The presence of a capsule blocks a bacterium''s ability to detect chemicals', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following materials is NOT a bacterial storage granule?', null, 'Ribosomes make proteins; sulfur, glycogen and polyphosphate (volutin, metachromatic) granules are storage inclusions.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'microbiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Microbiology): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Microbiology", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'microbiology'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Ribosome', true, 1), ('B', 'Glycogen', false, 2), ('C', 'Phosphorus', false, 3), ('D', 'Sulfur', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A catalyst (such as an enzyme in a microbial cell) is:', null, 'A catalyst speeds up a reaction by lowering its activation energy and is not used up or changed by the reaction.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'microbiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Microbiology): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Microbiology", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'microbiology'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A type of DNA that carries the genetic code', false, 1), ('B', 'Something that increases the speed of a chemical reaction', true, 2), ('C', 'Chemically modified by the chemical reaction it controls', false, 3), ('D', 'Something that decreases the speed of a chemical reaction', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'One of our nonspecific defense mechanisms is the ACID in the stomach. Yet we get intestinal illnesses. Why?', null, 'Food buffers stomach acid and shields organisms, so some survive to reach the intestine (especially with a large dose).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'microbiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Microbiology): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Microbiology", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'microbiology'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Intestinal pathogens enter first through breaks in the skin and are subsequently carried by the blood to the intestine', false, 1), ('B', 'Most of the intestinal pathogens are naturally resistant to acid conditions', false, 2), ('C', 'Because pathogens are protected in large pieces of food', true, 3), ('D', 'The natural flora in the bowel mutates to produce pathogenic varieties that attack the intestines', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A nosocomial infection is', null, 'A nosocomial (hospital-acquired) infection is one a patient acquires in hospital that was not present or incubating at admission.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'microbiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Microbiology): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Microbiology", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'microbiology'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'An infection that one gets from an insect bite; i.e., Lyme disease from the tick', false, 1), ('B', 'An infection that a hospital patient picks up at the hospital from the personnel or materials used in the hospital', true, 2), ('C', 'An infection that one gets from drinking contaminated water', false, 3), ('D', 'An infection that one catches from an animal', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'VIRULENCE refers to', null, 'Virulence is the degree of pathogenicity - how severe a disease an organism can cause (e.g. measured as LD50).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'microbiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Microbiology): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Microbiology", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'microbiology'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The degree or intensity of pathogenicity', true, 1), ('B', 'A pathogen that has lost its ability to produce a disease', false, 2), ('C', 'The number of people in a population who are infected by a certain pathogen', false, 3), ('D', 'Pathogens that are spread through the soil', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The name of the enzyme that destroys red blood cells is', null, 'Haemolysins (e.g. streptolysin, alpha-toxin) lyse red blood cells, seen as haemolysis on blood agar.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'microbiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Microbiology): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Microbiology", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'microbiology'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Lipase', false, 1), ('B', 'Hemolysin', true, 2), ('C', 'Endolysin', false, 3), ('D', 'DNase', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'MAST CELLS are involved in', null, 'Mast cells carry IgE on their surface and release histamine and other mediators in allergic (type I hypersensitivity) reactions.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'microbiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Microbiology): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Microbiology", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'microbiology'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Destroying cancer cells', false, 1), ('B', 'Immune cell differentiation', false, 2), ('C', 'Allergies', true, 3), ('D', 'Attacking virus infected cells', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Death from AIDS is caused (the actual agent[s]) by', null, 'HIV destroys CD4 T cells; death in AIDS is caused by opportunistic infections (and cancers) the weakened immune system cannot control.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'microbiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Microbiology): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Microbiology", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'microbiology'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Massive growth of the HIV', false, 1), ('B', 'Herpes infections', false, 2), ('C', 'Tapeworms', false, 3), ('D', 'Opportunistic infections', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the best definition of an AQUIFER', null, 'An aquifer is an underground layer of permeable rock, sand or gravel that holds and yields groundwater.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'microbiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Microbiology): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Microbiology", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'microbiology'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A type of water-loving bacteria that is in activated sludge', false, 1), ('B', 'An underground water bearing layer of soil, sand or rock', true, 2), ('C', 'A type of water treatment facility', false, 3), ('D', 'A type of spring that flows all the time (without requiring a pump)', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Pasteurization preserves food by', null, 'Pasteurisation (e.g. 72 °C for 15 s) kills pathogens and reduces spoilage organisms but does not kill bacterial spores.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'microbiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Microbiology): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Microbiology", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'microbiology'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Forming bacterial inhibiting chemicals in the heated foods', false, 1), ('B', 'Drying out the food to the point where nothing can grow', false, 2), ('C', 'Killing the pathogens and generally decreasing the total numbers of microbes in a food', true, 3), ('D', 'Killing Clostridium botulinum spores', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Organic acids, like vinegar and lactic acid, preserve foods by', null, 'Organic acids lower the pH below the range in which most spoilage and pathogenic bacteria can grow.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'microbiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Microbiology): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Microbiology", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'microbiology'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Lowering the pH (making the food more acidic)', true, 1), ('B', 'Binding the free water so that microbes can''t get enough to grow', false, 2), ('C', 'Inducing the formation of inhibitory chemicals in the foods', false, 3), ('D', 'Raising the pH (making the food more alkaline)', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'You are given a test tube containing 10 mL of a solution with 8.4 x 10^7 cells/mL. You are to produce a solution that contains less than 100 cells/mL. What dilution must you perform in order to arrive at the desired result?', 'The cell count must fall from 8.4 x 10^7 to below 100 cells/mL, so the dilution factor must be greater than 8.4 x 10^7 / 100 = 8.4 x 10^5 (at least 1 in 840,000).
The convenient dilution is 10^-6 (1:1,000,000): 8.4 x 10^7 x 10^-6 = 84 cells/mL, which is less than 100. A 10^-5 dilution would leave 840 cells/mL - not enough.
How: do a serial dilution, because one step of 1 in a million is impractical. Either six ten-fold steps - transfer 1 mL of the culture into 9 mL of sterile diluent (saline or broth), mix well, then transfer 1 mL of that into the next 9 mL tube, and so on six times (10^-1 to 10^-6) - or three hundred-fold steps of 0.1 mL into 9.9 mL (10^-2, 10^-4, 10^-6). Use a fresh sterile pipette for each transfer and mix each tube thoroughly. The last tube contains about 84 cells/mL.', null, '[{"point": "Required dilution: 8.4 x 10^7 / 100 = 8.4 x 10^5, so a dilution of at least 1 in 840,000; the practical choice is 10^-6 (1:1,000,000)", "marks": 2}, {"point": "Result: 8.4 x 10^7 x 10^-6 = 84 cells/mL (< 100); 10^-5 would give 840 cells/mL - too many", "marks": 1}, {"point": "Method: serial dilution - six ten-fold steps (1 mL into 9 mL sterile diluent each, mixing and changing pipettes) or three 1:100 steps (0.1 mL into 9.9 mL); sterile technique", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'microbiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Microbiology): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Microbiology", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'microbiology'), null)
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
  values ('ME', 'short_answer', 'Explain the PCR (polymerase chain reaction). List the steps in carrying it out; include all the components and special conditions, explaining why each one is used.', 'PCR is a laboratory method that makes millions of copies of a chosen DNA sequence in a few hours. It copies DNA in repeated cycles of heating and cooling in a thermal cycler; each cycle doubles the target, so after n cycles there are about 2^n copies.
Components and why each is used:
1. Template DNA - contains the target sequence to be copied.
2. Two primers (forward and reverse, about 18-25 bases) - short single-stranded DNA pieces complementary to the two ends of the target; they decide which region is copied and give the 3''-OH end the polymerase needs to start.
3. A heat-stable DNA polymerase (Taq polymerase from Thermus aquaticus) - adds nucleotides to the primers; it survives the 94-98 °C steps, so it does not have to be added each cycle.
4. Deoxynucleotide triphosphates (dATP, dCTP, dGTP, dTTP) - the building blocks of new DNA.
5. Buffer with magnesium chloride - keeps the pH and salt right; Mg2+ is the essential cofactor of the polymerase.
6. Nuclease-free water to make up the volume; thin-walled tubes for fast heat transfer.
Steps (one cycle, repeated 25-35 times):
1. (Initial denaturation at 94-95 °C for 2-5 min.)
2. Denaturation at 94-98 °C for 20-30 s - breaks the hydrogen bonds and separates the two DNA strands.
3. Annealing at about 50-65 °C (about 5 °C below the primers'' melting temperature) for 20-40 s - primers bind to their complementary sequences; the temperature controls specificity.
4. Extension at 72 °C (Taq''s optimum) - the polymerase builds the new strand 5'' to 3'', about 1 minute per 1,000 bases.
5. (Final extension at 72 °C for 5-10 min, then hold at 4 °C.)
The product is checked by agarose gel electrophoresis (or measured in real time in qPCR). Clean work areas and negative controls are used to avoid contamination.', null, '[{"point": "Definition: in vitro enzymatic amplification of a specific DNA sequence into millions of copies (2^n) by repeated temperature cycles in a thermal cycler (Kary Mullis, 1983)", "marks": 1}, {"point": "Components and roles: template DNA (target), two primers (define and start the region), heat-stable Taq DNA polymerase (survives 95 °C, extends at 72 °C), dNTPs (building blocks), buffer with MgCl2 (Mg2+ cofactor, pH), nuclease-free water", "marks": 2}, {"point": "Steps and conditions: denaturation 94-98 °C (separates strands), annealing 50-65 °C, about 5 °C below primer Tm (primers bind), extension 72 °C (Taq optimum; about 1 min/kb); 25-35 cycles; initial denaturation and final extension; detect by gel electrophoresis", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'microbiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Microbiology): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Microbiology", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'microbiology'), null)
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
  values ('ME', 'short_answer', 'Describe what a virus is and tell how it is different from a bacterium or any other life form. Include a description of the general structure of all viruses, including their genetic material.', 'A virus is a very small infectious agent (about 20-300 nm, seen only with an electron microscope) made of genetic material in a protein coat. It is acellular and an obligate intracellular parasite: outside a host cell it is an inert particle (virion), and it can multiply only inside a living cell by taking over the cell''s ribosomes, enzymes and energy.
How it differs from bacteria and other living things:
1. It has no cell - no cytoplasm, cell membrane or cell wall, and no ribosomes.
2. It contains only one type of nucleic acid - DNA or RNA, never both (cells have both).
3. It has no metabolism of its own - it makes no ATP and no proteins by itself.
4. It does not grow or divide by binary fission; new virions are assembled from separately made parts.
5. It is not affected by antibiotics (antiviral drugs act on viral steps), passes through bacterial filters and some can be crystallised.
General structure:
1. Genome - DNA or RNA, single-stranded or double-stranded, linear, circular or segmented; RNA genomes may be positive- or negative-sense.
2. Capsid - a protein shell made of subunits (capsomeres) that protects the genome; it has helical (e.g. tobacco mosaic virus), icosahedral (e.g. adenovirus) or complex symmetry (e.g. bacteriophage T4 with head and tail). Capsid plus genome = nucleocapsid.
3. Envelope (in some viruses, e.g. influenza, HIV) - a lipid bilayer taken from the host cell membrane, carrying viral glycoprotein spikes used to attach to host cells; non-enveloped viruses are ''naked''.
4. Some viruses carry enzymes in the virion, e.g. reverse transcriptase in HIV or RNA polymerase in negative-sense RNA viruses.', null, '[{"point": "Definition: very small (about 20-300 nm) obligate intracellular, acellular infectious agent; replicates only inside living host cells using the host''s machinery", "marks": 1.5}, {"point": "Differences: no cell structure, no ribosomes or metabolism/ ATP production, contains only DNA or RNA (never both), does not grow or divide by binary fission (assembly from parts), not affected by antibiotics, can be crystallised, passes bacterial filters", "marks": 1.5}, {"point": "Structure: nucleic acid genome - DNA or RNA, single- or double-stranded, linear/ circular/ segmented; protein capsid of capsomeres (helical, icosahedral or complex symmetry) = nucleocapsid; some have a lipid envelope with glycoprotein spikes from host membrane; some carry enzymes (e.g. reverse transcriptase)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'microbiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Microbiology): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Microbiology", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'microbiology'), null)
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
  values ('ME', 'passage', 'Case 1: Malaria in a civil servant after a tour to southern Bhutan
A civil servant was on tour to southern Bhutan during the peak monsoon months, and his tour programme required him to stay in villages to study their socio-economic problems. He had to sleep with villagers in their makeshift accommodation without any protection from insects such as mosquitoes. Every day the rainfall was incessant, and the areas around the villages became clogged with stagnant pools of water. He completed the tour and came back to the office. After a few days he started developing intermittent headache, chills and fever. He consulted a physician and told him about his travel in malaria-endemic areas. The physician ordered tests for malaria parasites. You work in the pathology laboratory as the microbiologist, and blood samples from the suspected malaria patient were referred to you. You performed standard tests for malaria parasites. From your training at university, you know that malaria is caused by Plasmodium species and transmitted by female mosquitoes, and that different malaria parasite species infect red blood cells with different patterns of infection.

QA. Answer the following: (i) List four major species of Plasmodium that cause malaria, and describe the changes seen in the red blood cells infected by each of these parasites. (ii) Which of the four species causes severe malaria? (iii) Do people infected with malaria parasites remain asymptomatic? (25 marks)', '(i) The four classic human malaria species are Plasmodium falciparum, P. vivax, P. ovale and P. malariae (P. knowlesi, a monkey parasite of South-East Asia, also infects people). In thin blood films they change red cells differently:
- P. falciparum: infects red cells of all ages, so parasitaemia can be very high (more than 5-10% of cells). Infected cells are NOT enlarged. Small, fine ring forms, often two or more in one cell, with double chromatin dots and ''accolé'' forms on the cell edge; coarse Maurer''s clefts may be seen. Mature trophozoites and schizonts stick to blood vessel walls (sequestration), so usually only rings and the characteristic crescent- or banana-shaped gametocytes are seen in peripheral blood.
- P. vivax: prefers young red cells (reticulocytes). Infected cells are enlarged and pale, with fine pink Schüffner''s dots; the trophozoite is large and amoeboid; schizonts contain 12-24 merozoites; gametocytes are round and fill the cell.
- P. ovale: also infects young cells; infected cells are enlarged and often oval with ragged (fimbriated) edges and prominent Schüffner''s (James''s) dots; trophozoites are compact; schizonts contain about 8 (6-14) merozoites.
- P. malariae: prefers older red cells, so parasitaemia is low; infected cells are normal size or smaller; trophozoites often form a band across the cell; schizonts have 6-12 merozoites arranged as a rosette (''daisy head'') around coarse dark pigment.
The fever cycle also differs: tertian (48 h) for falciparum, vivax and ovale; quartan (72 h) for malariae.
(ii) P. falciparum causes severe (complicated) malaria. It can infect red cells of any age, giving very high parasitaemia, and infected cells develop knobs (PfEMP1) that make them stick to the endothelium of small vessels and to other cells (cytoadherence, sequestration, rosetting). This blocks blood flow in the brain, kidneys, lungs and placenta, causing cerebral malaria (coma, convulsions), severe anaemia, hypoglycaemia, metabolic acidosis, acute kidney injury, pulmonary oedema/ARDS, jaundice and shock, and it can kill within days. (P. knowlesi, and occasionally P. vivax, can also cause severe disease.)
(iii) Yes, some infected people remain asymptomatic. In endemic areas, adults who have had repeated infections develop partial (semi-) immunity that keeps the number of parasites low, so they carry parasites in their blood without fever (asymptomatic parasitaemia, often at densities below what microscopy can detect). These carriers are an important hidden reservoir: mosquitoes can pick up gametocytes from them and keep transmission going, which is why active case detection and sensitive tests (PCR) are used in elimination programmes. P. vivax and P. ovale also form dormant liver stages (hypnozoites) that cause no symptoms for weeks or months and then relapse, and P. malariae can persist at low levels for years. A non-immune visitor such as this civil servant usually becomes ill.', null, '[{"point": "(i) Four species named: P. falciparum, P. vivax, P. ovale, P. malariae (P. knowlesi also infects humans)", "marks": 4}, {"point": "(i) P. falciparum: RBCs of all ages infected, cells NOT enlarged; small delicate ring forms, often several per cell, double chromatin dots, accolé/ appliqué forms; Maurer''s clefts; crescent/ banana-shaped gametocytes; trophozoites and schizonts rarely seen in peripheral blood (sequestered); high parasitaemia possible", "marks": 3}, {"point": "(i) P. vivax: prefers reticulocytes (young RBCs); infected cells enlarged and pale; Schüffner''s dots; amoeboid trophozoites; schizonts with 12-24 merozoites; round gametocytes", "marks": 3}, {"point": "(i) P. ovale: young RBCs; cells enlarged, oval, with fimbriated (ragged) edges; prominent Schüffner''s (James''s) dots; compact trophozoites; schizonts with 6-14 (about 8) merozoites", "marks": 3}, {"point": "(i) P. malariae: old RBCs; cells normal size or smaller; band-form trophozoites across the cell; rosette (''daisy-head'') schizonts with 6-12 merozoites; coarse pigment; low parasitaemia; Ziemann''s dots (rare)", "marks": 3}, {"point": "(ii) P. falciparum causes severe/ complicated malaria: very high parasitaemia, cytoadherence and sequestration of infected RBCs in small vessels (cerebral malaria), severe anaemia, hypoglycaemia, acidosis, kidney failure, ARDS, shock; (P. knowlesi and sometimes P. vivax can also be severe)", "marks": 4}, {"point": "(iii) Yes: asymptomatic parasitaemia occurs in semi-immune people living in endemic areas (acquired immunity controls parasite density); low-density infections; they remain a reservoir for transmission; also dormant liver hypnozoites of P. vivax/ P. ovale cause no symptoms until relapse; P. malariae can persist for years; non-immune travellers usually become ill", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'microbiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 25,
    2700, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Microbiology): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Microbiology", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-microbio2011-case1', 1, null, null, (select id from public.specialisations where code = 'microbiology'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 15.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 6.0, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 4.0, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1: Malaria in a civil servant after a tour to southern Bhutan
A civil servant was on tour to southern Bhutan during the peak monsoon months, and his tour programme required him to stay in villages to study their socio-economic problems. He had to sleep with villagers in their makeshift accommodation without any protection from insects such as mosquitoes. Every day the rainfall was incessant, and the areas around the villages became clogged with stagnant pools of water. He completed the tour and came back to the office. After a few days he started developing intermittent headache, chills and fever. He consulted a physician and told him about his travel in malaria-endemic areas. The physician ordered tests for malaria parasites. You work in the pathology laboratory as the microbiologist, and blood samples from the suspected malaria patient were referred to you. You performed standard tests for malaria parasites. From your training at university, you know that malaria is caused by Plasmodium species and transmitted by female mosquitoes, and that different malaria parasite species infect red blood cells with different patterns of infection.

QB. After examination of the samples, you sent the laboratory report to the physician indicating that the samples have a typical P. falciparum infection pattern. As usual, the physician prescribed a common antimalarial drug (chloroquine) to the sick civil servant. After a few days, sadly, the civil servant passed away. A post-mortem blood sample was taken from the deceased patient and, as part of your normal duty, you examined the blood sample. To your surprise, you found a heavy load of live P. falciparum even after administration of the antimalarial drug. What does this finding indicate? How are you going to test this evidence? (10 marks)', 'What it indicates: the parasites were not killed by chloroquine - this is evidence of chloroquine-resistant P. falciparum (treatment failure leading to death). P. falciparum is resistant to chloroquine in most of the world, including South Asia, which is why WHO recommends that falciparum malaria be treated with an artemisinin-based combination therapy (ACT), and severe malaria with injectable artesunate. Other causes of failure must also be ruled out: wrong dose or incomplete course, vomiting or poor absorption of the drug, a fake or poor-quality medicine, or treatment started too late in severe disease.
How to test it:
1. In vivo (clinical) test - a WHO therapeutic efficacy study in other patients with falciparum malaria in the area: give a supervised, correct dose of the drug and count parasites on blood films on days 0, 1, 2, 3, 7, 14, 21 and 28; classify the response as early treatment failure, late failure or adequate clinical and parasitological response. PCR genotyping (msp1, msp2) distinguishes a recrudescence (same parasite, true failure) from a new infection, and the drug level in blood can be measured to show that the patient really received an adequate dose.
2. In vitro test - culture the patient''s parasites (if collected alive) with a range of chloroquine concentrations (WHO microtest by schizont maturation, radio-isotope or SYBR Green fluorescence assays) and find the concentration that inhibits 50% of growth (IC50); a high IC50 compared with a sensitive reference strain shows resistance.
3. Molecular markers - PCR and sequencing of the parasite DNA for mutations linked to resistance: pfcrt K76T (chloroquine), pfmdr1 (chloroquine and other drugs), and kelch13 (artemisinin partial resistance). Results are reported to the national malaria programme so that treatment policy can be checked.', null, '[{"point": "Indicates: chloroquine-resistant P. falciparum (treatment failure); parasites survived/ multiplied despite the drug; (also consider wrong dose, poor absorption/ vomiting, poor-quality drug, late treatment, and that falciparum should be treated with ACT, not chloroquine)", "marks": 4}, {"point": "In vivo test: therapeutic efficacy study (WHO) - give a supervised standard dose, measure parasite counts on days 0, 1, 2, 3, 7, 14, 21, 28 (42); classify as early treatment failure, late failure or adequate response; PCR to tell recrudescence from new infection; check drug blood level", "marks": 3}, {"point": "In vitro and molecular tests: culture the parasites with graded chloroquine concentrations (WHO microtest/ schizont maturation, isotope or SYBR Green assay) to find the IC50; PCR/ sequencing for resistance markers - pfcrt K76T (chloroquine), pfmdr1; kelch13 for artemisinin", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'microbiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Microbiology): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Microbiology", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-microbio2011-case1', 2, null, null, (select id from public.specialisations where code = 'microbiology'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1: Malaria in a civil servant after a tour to southern Bhutan
A civil servant was on tour to southern Bhutan during the peak monsoon months, and his tour programme required him to stay in villages to study their socio-economic problems. He had to sleep with villagers in their makeshift accommodation without any protection from insects such as mosquitoes. Every day the rainfall was incessant, and the areas around the villages became clogged with stagnant pools of water. He completed the tour and came back to the office. After a few days he started developing intermittent headache, chills and fever. He consulted a physician and told him about his travel in malaria-endemic areas. The physician ordered tests for malaria parasites. You work in the pathology laboratory as the microbiologist, and blood samples from the suspected malaria patient were referred to you. You performed standard tests for malaria parasites. From your training at university, you know that malaria is caused by Plasmodium species and transmitted by female mosquitoes, and that different malaria parasite species infect red blood cells with different patterns of infection.

QC. Due to the sad demise of an able civil servant, the Health Ministry ordered an area-wide malaria vector control campaign, and you are part of the team launching it. What vector are you targeting? What are your means to control the vector? What are other non-chemical methods to control malaria vectors? (15 marks)', 'Vector: the female Anopheles mosquito. Only the females bite (they need blood to produce eggs); most bite at night, from dusk to dawn, and rest indoors or outdoors depending on the species. They breed in clean, still or slow-moving water such as rain pools, stream edges, seepages and rice fields - exactly the conditions described during the monsoon.
Main (integrated vector management) means of control:
1. Long-lasting insecticidal nets (LLINs) for every sleeping space, with education on correct, nightly use.
2. Indoor residual spraying (IRS) of the inside walls of houses with an approved insecticide, so resting mosquitoes are killed.
3. Larviciding - treating breeding sites that cannot be removed with chemical larvicides (e.g. temephos) or biological larvicides.
4. Space spraying (fogging) only during outbreaks; personal repellents.
5. Monitoring of mosquito density, biting behaviour and insecticide resistance, combined with early diagnosis and full treatment of cases to stop transmission.
Non-chemical methods:
1. Source reduction - drain or fill stagnant pools, clear blocked drains, level ground, remove water-holding containers and tyres; intermittent irrigation of rice fields.
2. Biological control - larvivorous fish such as Gambusia and guppies in ponds and tanks; the bacteria Bacillus thuringiensis israelensis (Bti) and Lysinibacillus (Bacillus) sphaericus as biolarvicides.
3. Environmental and housing improvement - screens on windows and doors, closed eaves, houses sited away from breeding places, clearing bushes near houses.
4. Personal protection - untreated nets, long-sleeved clothing at dusk, keeping cattle near (zooprophylaxis for animal-biting species).
5. Community education and participation in weekly clean-up of breeding sites. (Genetic methods such as the sterile insect technique and gene drive are under research.)', null, '[{"point": "Vector: female Anopheles mosquitoes (night/ dusk-dawn biting; breed in clean, slow-moving or stagnant water - rain pools, streams, rice fields); only females take blood", "marks": 3}, {"point": "Chemical/ main means: long-lasting insecticidal nets (LLINs) for everyone, indoor residual spraying (IRS) of walls with approved insecticides (pyrethroids, etc.), larviciding of breeding sites (temephos), space spraying/ fogging in outbreaks, repellents; monitor insecticide resistance; with case detection and treatment", "marks": 6}, {"point": "Non-chemical: source reduction - drain or fill stagnant pools, clear blocked drains, manage water containers; environmental management (intermittent irrigation, clearing vegetation); biological control - larvivorous fish (Gambusia, guppies), Bacillus thuringiensis israelensis (Bti), Bacillus sphaericus; house improvement - screens on windows/ doors, closed eaves; untreated nets, protective clothing; zooprophylaxis; community education and participation (sterile insect/ genetic methods under research)", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'microbiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Microbiology): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Microbiology", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-microbio2011-case1', 3, null, null, (select id from public.specialisations where code = 'microbiology'), null)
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
  values ('ME', 'mcq', 'Fungi are the main decomposers of wood and dead plant material mainly because they', null, 'Filamentous fungi penetrate plant tissue with hyphae and secrete cellulases and ligninases; they grow at lower moisture and pH than most bacteria.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'microbiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Microbiology): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'microbiology'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Secrete extracellular enzymes such as cellulases and lignin-degrading enzymes, and tolerate drier and more acidic conditions than most bacteria', true, 1), ('B', 'Can grow only in the absence of oxygen', false, 2), ('C', 'Can grow only at neutral pH', false, 3), ('D', 'Carry out photosynthesis', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Transfer of the F plasmid from a donor (F+) cell to a recipient (F-) cell through a sex pilus is called', null, 'Conjugation is DNA transfer by direct cell-to-cell contact through a pilus; transformation uses free DNA and transduction a bacteriophage.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'microbiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Microbiology): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'microbiology'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Transposition', false, 1), ('B', 'Transformation', false, 2), ('C', 'Transduction', false, 3), ('D', 'Conjugation', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Cattle and other ruminants can live on grass even though their own bodies make no cellulase, because', null, 'Rumen bacteria, protozoa and fungi ferment cellulose to volatile fatty acids (acetate, propionate, butyrate), the animal''s main energy source.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'microbiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Microbiology): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'microbiology'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Cellulose is absorbed unchanged through the gut wall', false, 1), ('B', 'Their saliva contains cellulase', false, 2), ('C', 'Grass contains no cellulose', false, 3), ('D', 'Microbes in the rumen produce cellulases that break cellulose down to fatty acids the animal absorbs', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'If the template strand of a DNA segment reads 3''-TACGGA-5'', the mRNA transcribed from it reads', null, 'RNA polymerase pairs A-U, T-A, G-C and C-G and builds the mRNA antiparallel to the template, 5'' to 3''; RNA has U in place of T.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'microbiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Microbiology): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'microbiology'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '5''-ATGCCT-3''', false, 1), ('B', '5''-TACGGA-3''', false, 2), ('C', '5''-AUGCCU-3''', true, 3), ('D', '5''-UACGGA-3''', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A culture contains 1 x 10^4 cells/mL and has a generation time of 30 minutes. Assuming exponential growth, how many cells/mL are present after 3 hours?', null, '3 hours = 6 generations; N = N0 x 2^n = 1 x 10^4 x 2^6 = 1 x 10^4 x 64 = 6.4 x 10^5 cells/mL.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'microbiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Microbiology): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'microbiology'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '6.4 x 10^5', true, 1), ('B', '6.0 x 10^4', false, 2), ('C', '1.8 x 10^5', false, 3), ('D', '3.2 x 10^5', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
commit;

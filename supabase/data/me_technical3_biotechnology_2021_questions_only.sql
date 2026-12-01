-- ME Paper III (Technical, Biotechnology): BCSE 2021 - questions only, expert to add answers: question text only, as DRAFTS; a subject expert adds answers in the admin editor.
begin;
do $$ begin if (select id from public.specialisations where code = 'biotechnology') is null then raise exception 'unknown specialisation biotechnology'; end if; end $$;
delete from public.questions where specialisation_id = (select id from public.specialisations where code = 'biotechnology') and paper_id = (select id from public.exam_papers where code = 'me-technical-3') and status = 'draft' and ai_review ->> 'batch' = 'ME Paper III (Technical, Biotechnology): BCSE 2021 - questions only, expert to add answers';
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'The Safety Assessment of a food derived from a transgenic plant requires', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2021 - questions only, expert to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Biotechnology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'description of the recombinant-DNA Plant.', false, 1), ('B', 'description of the host plant and its use as food.', false, 2), ('C', 'description of the donor organisms.', false, 3), ('D', 'All of the above.', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'The organic compounds are classified into four groups namely', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2021 - questions only, expert to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Biotechnology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'carbohydrates, proteins, lipids and nucleic acids.', false, 1), ('B', 'carbohydrates, vitamins, lipids and ascorbic acids.', false, 2), ('C', 'carbohydrates, proteins, biomolecules and enzymes.', false, 3), ('D', 'proteins, lipids, nucleic acids and vitamins.', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'Ribose is', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2021 - questions only, expert to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Biotechnology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'a monosaccharide containing 5 carbon atoms.', false, 1), ('B', 'soluble in water.', false, 2), ('C', 'both a) and b)', false, 3), ('D', 'None of the Above', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'All of the following statements are true, EXCEPT', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2021 - questions only, expert to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Biotechnology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Insulin has two polypeptide chains, namely A chain and B chain.', false, 1), ('B', 'The sequence of amino acids in a protein is closely related to the genetic code.', false, 2), ('C', 'Haemoglobin is an example of fibrous protein.', false, 3), ('D', 'Prolamines are insoluble in water and absolute alcohol.', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'Under aerobic conditions, pyruvic acid is oxidatively decarboxylated to acetyl coenzyme-A and this reaction occurs in', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2021 - questions only, expert to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Biotechnology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Cytoplasm', false, 1), ('B', 'Outer mitochondrial membrane', false, 2), ('C', 'Inner mitochondrial membrane', false, 3), ('D', 'Mitochondrial matrix', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'The herbicide glyphosate controls the weeds by inhibiting an enzyme called', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2021 - questions only, expert to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Biotechnology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Insecticidal crystal protease', false, 1), ('B', '5-enolpyruvylshikimate-3-phosphate synthase', false, 2), ('C', 'Cry1Ac', false, 3), ('D', 'Trypsin protease', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'The concept of substantial equivalence focusses on', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2021 - questions only, expert to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Biotechnology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'premarket approval system for food derived from GM plants.', false, 1), ('B', 'post Market surveillance for food derived from GM plants.', false, 2), ('C', 'determination of safety of the food derived from GM plants rather than the process involved.', false, 3), ('D', 'All of the above.', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'In Food Fermentation, conditions of treatment and storage produce an environment in which certain types of organism can flourish. The overwhelming majority of the fermented foods is produced by the activity of', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2021 - questions only, expert to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Biotechnology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'lactic acid bacteria and fungi, principally yeasts but also to a lesser extent, molds.', false, 1), ('B', 'lactic acid bacteria, Bacillus and starter cultures.', false, 2), ('C', 'starter cultures, Bacillus and Streptococcus.', false, 3), ('D', 'lactobacillus, Lactococcus and Pediococcus.', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'A segment of DNA which contains the code for synthesis for one complete polypeptide chain is termed as:', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2021 - questions only, expert to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Biotechnology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Introns', false, 1), ('B', 'Exons', false, 2), ('C', 'Genetic code', false, 3), ('D', 'Gene', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'The Law of Segregation states that', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2021 - questions only, expert to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Biotechnology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'each individual possesses two factor (genes) for a particular character. At the time of formation of gametes, each member of the pair of genes separate from one another.', false, 1), ('B', 'members of different gene pairs assort independently of one another at the time of gametogenesis.', false, 2), ('C', 'when plants with two contrasting characters are crossed, the characters do not blend. The characters which are not expressed in the first generation may reappear without change in subsequent generation.', false, 3), ('D', 'a trait can express itself even in heterozygous state for a particular gene.', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'The optimum growth temperature for Escherichia coli is:', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2021 - questions only, expert to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Biotechnology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '27 °C', false, 1), ('B', '47 °C', false, 2), ('C', '37 °C', false, 3), ('D', '25 °C', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'The deficiency of the enzyme ________________ leads to Albinism.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2021 - questions only, expert to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Biotechnology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'tyrosinase', false, 1), ('B', 'phenylalanine hydroxylase', false, 2), ('C', 'arginase', false, 3), ('D', 'ligase', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'Replication of DNA occurs in', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2021 - questions only, expert to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Biotechnology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'G0 phase', false, 1), ('B', 'G1 phase', false, 2), ('C', 'G2 phase', false, 3), ('D', 'S phase', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'Recombination between the paternal and maternal chromosomal pair is an example of', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2021 - questions only, expert to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Biotechnology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Transposition', false, 1), ('B', 'Non-homologous recombination', false, 2), ('C', 'Homologous recombination', false, 3), ('D', 'Illegitimate recombination', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'The insertion or deletion of one or more base pairs from the DNA results in', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2021 - questions only, expert to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Biotechnology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Frameshift Mutation', false, 1), ('B', 'Silent Mutation', false, 2), ('C', 'Missense Mutation', false, 3), ('D', 'Nonsense Mutation', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'Different stages involved in transcription are', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2021 - questions only, expert to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Biotechnology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Denaturation, annealing and extension.', false, 1), ('B', 'Initiation, elongation and termination.', false, 2), ('C', 'Replication, translation and termination.', false, 3), ('D', 'Binding, splicing and ligation.', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'The three codons that do not code for amino acids are', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2021 - questions only, expert to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Biotechnology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'UAA, UAG and UGA', false, 1), ('B', 'CUU, CUC and CUA', false, 2), ('C', 'AUU, AUC and AUA', false, 3), ('D', 'GUU, GAA and GGA', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'The extrachromosomal, double stranded, circular, self-replicating DNA molecule is a', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2021 - questions only, expert to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Biotechnology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Vector', false, 1), ('B', 'Phage', false, 2), ('C', 'Mitochondria', false, 3), ('D', 'Plasmid', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'All the following statements are true EXCEPT', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2021 - questions only, expert to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Biotechnology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Nucleases are the enzymes that break the phosphodiester bonds of DNA.', false, 1), ('B', 'Codon AUG is a termination codon.', false, 2), ('C', 'Southern blot is a technique to detect a known fragment of DNA.', false, 3), ('D', 'Bacillus subtilis is used as a model organism and is a gram-positive bacterium.', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'The covalent attachment of carbohydrate moiety to protein is termed as', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2021 - questions only, expert to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Biotechnology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Hydroxylation', false, 1), ('B', 'Phosphorylation', false, 2), ('C', 'Glycosylation', false, 3), ('D', 'Alpha carboxylation', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'Antibiotics can be sterilized by', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2021 - questions only, expert to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Biotechnology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Autoclave', false, 1), ('B', 'Dry Heat', false, 2), ('C', 'Filters', false, 3), ('D', 'All of the above.', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'The stage when the cultured cells make close contact with one another by fully utilizing the available growth area is called', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2021 - questions only, expert to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Biotechnology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Confluence', false, 1), ('B', 'Saturation density', false, 2), ('C', 'Cell density', false, 3), ('D', 'Contact inhibition', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'Any DNA sequence can be cloned to a target cell by', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2021 - questions only, expert to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Biotechnology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Plating', false, 1), ('B', 'Physical contact', false, 2), ('C', 'Tissue culture', false, 3), ('D', 'Calcium-phosphate precipitation', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'The cell-mediated immunity is achieved through', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2021 - questions only, expert to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Biotechnology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'transformation of B-lymphocytes to Plasma cells.', false, 1), ('B', 'activation of T lymphocytes.', false, 2), ('C', 'synthesis of antibodies.', false, 3), ('D', 'lymphatic system.', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'Loss or gain of a part of the chromosome set is called', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2021 - questions only, expert to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Biotechnology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Aneuploidy', false, 1), ('B', 'Euploidy', false, 2), ('C', 'Haploidy', false, 3), ('D', 'Polyploidy', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'Which of the following is an example of a chemical mutagen that can cause oxidative deamination of DNA bases?', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2021 - questions only, expert to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Biotechnology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Nitrous acid', false, 1), ('B', 'Ethyl methane sulphonate', false, 2), ('C', 'Diethyl sulphate', false, 3), ('D', 'Sulfonic acid', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'Which of the following chemical is a DNA intercalator?', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2021 - questions only, expert to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Biotechnology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '5-bromouracil', false, 1), ('B', 'UV', false, 2), ('C', 'Acridine orange', false, 3), ('D', 'Ethyl methane sulfonate', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'The function of β-mercaptoethanol in SDS-page is', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2021 - questions only, expert to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Biotechnology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'to give negative charges to the nucleic acids.', false, 1), ('B', 'for the oxidation of disulfide bonds in the proteins.', false, 2), ('C', 'for the reduction of disulfide bonds in the proteins.', false, 3), ('D', 'for breaking hydrogen bonds in the proteins.', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'Variable number of tandem repeats (VNTR) in DNA molecule are highly useful in', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2021 - questions only, expert to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Biotechnology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Fingerprinting', false, 1), ('B', 'DNA Microarrays', false, 2), ('C', 'PCR', false, 3), ('D', 'Replication', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'The gene that is introduced in Round Up Ready Soy is', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2021 - questions only, expert to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Biotechnology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Cp4epsps', false, 1), ('B', 'Cry1Ab', false, 2), ('C', 'Goxv247', false, 3), ('D', 'Pat', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'short_answer', 'Describe the molecular structure of DNA. (5 marks)', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5, 540,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2021 - questions only, expert to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Biotechnology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.t, v.m, v.p from nq, (values ('Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1), ('Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2), ('Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3)) as v(l, t, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'short_answer', 'There are four different special sites in the molecule of tRNA. Name and describe the functions of
each one of them. (5 marks)', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5, 540,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2021 - questions only, expert to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Biotechnology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.t, v.m, v.p from nq, (values ('Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1), ('Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2), ('Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3)) as v(l, t, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'short_answer', 'Describe the mechanism on how an antigen elicits immune response? (5 marks)', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5, 540,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2021 - questions only, expert to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Biotechnology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.t, v.m, v.p from nq, (values ('Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1), ('Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2), ('Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3)) as v(l, t, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'short_answer', 'What kind of replication does Polymerase Chain Reaction use? Name the basic PCR reagents and
explain the steps in PCR. (1+2+2 marks)', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5, 540,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2021 - questions only, expert to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Biotechnology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.t, v.m, v.p from nq, (values ('Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1), ('Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2), ('Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3)) as v(l, t, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'passage', 'Case I
Biotechnology has received enormous importance and significance during last two decades, which is
just unprecedented. Unlike traditional approaches to overcome agriculture, health, and environmental
issues, the genetic engineering utilizes modern tools and approaches, such as molecular cloning and
transformation, which are less time consuming and yield more reliable products.
In this context, answer the following questions:
1. What is recombinant DNA technology and describe the important tools used in this technology.
(6 marks)
2. Describe the semi conservative and conservative methods of DNA replication. (4 marks)
3. Explain the mechanism of control of gene expression in lower organisms. (5 marks)
4. Explain the difference between the embryonic stem cell-mediated gene transfer and pronuclear
microinjection. (5 marks)
5. Define and briefly explain the following terms/processes: (5x3=15 marks)
a) Shuttle Vector
b) Transduction
c) Pyrosequencing
d) Attenuated recombinant vaccine
e) Photobioreactor
6. What is Wobble Hypothesis? (5 marks)
7. Describe the principle of Agrobacterium-mediated gene transfer. (10 marks)', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 50, 5400,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2021 - questions only, expert to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Biotechnology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-biotech2021-case1', 1, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.t, v.m, v.p from nq, (values ('Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 30.0, 1), ('Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 12.5, 2), ('Expression', 'Clear, organised answer; units and labels where needed.', 7.5, 3)) as v(l, t, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'passage', 'Case II
1. What are positive regulators (activators) and negative regulators (repressors)? Describe them.
(5 marks)
2. Describe the structural differences between a Plant Cell Wall and Bacterial Cell wall. (10 marks)
3. With reference to the structural chromosomal aberrations, explain the following: (5x3=15 marks)
a) Ring Chromosome
b) Isochromosome
c) Translocation
d) Non-disjunction
e) Inversion
4. What is difference between the homofermentative and heterofermentative pathways of glucose
fermentation? (5 marks)
5. Explain the processes of Western Blotting and Southern Blotting. (10 marks)
6. Explain Gregor Mendel’s monohybrid cross in Pea and what are his findings? (5 marks)', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 50, 5400,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2021 - questions only, expert to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Biotechnology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-biotech2021-case2', 1, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.t, v.m, v.p from nq, (values ('Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 30.0, 1), ('Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 12.5, 2), ('Expression', 'Clear, organised answer; units and labels where needed.', 7.5, 3)) as v(l, t, m, p);
commit;

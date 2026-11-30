-- ME Paper III (Technical, Biotechnology): BCSE 2023 - questions only, expert to add answers: question text only, as DRAFTS; a subject expert adds answers in the admin editor.
begin;
do $$ begin if (select id from public.specialisations where code = 'biotechnology') is null then raise exception 'unknown specialisation biotechnology'; end if; end $$;
delete from public.questions where specialisation_id = (select id from public.specialisations where code = 'biotechnology') and paper_id = (select id from public.exam_papers where code = 'me-technical-3') and status = 'draft' and ai_review ->> 'batch' = 'ME Paper III (Technical, Biotechnology): BCSE 2023 - questions only, expert to add answers';
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'The DNA is primarily located in ________________in the prokaryotic cell.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2023 - questions only, expert to add answers", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Biotechnology", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Nucleus', false, 1), ('B', 'Mitochondria', false, 2), ('C', 'Cytoplasm', false, 3), ('D', 'All of the above.', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'What is the name of the small subunit of a ribosome that reads the mRNA during translation?', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2023 - questions only, expert to add answers", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Biotechnology", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'mRNA subunit', false, 1), ('B', 'tRNA subunit', false, 2), ('C', 'rRNA subunit', false, 3), ('D', 'amino acid subunit', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'In genome editing using CRISPR-Cas, what is the role of Cas9 protein?', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2023 - questions only, expert to add answers", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Biotechnology", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'It cleaves the target DNA at a specific location', false, 1), ('B', 'It provides energy for DNA replication', false, 2), ('C', 'It copies the target DNA sequence', false, 3), ('D', 'It synthesizes RNA', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'Which of the following is an example of cell differentiation in the human body?', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2023 - questions only, expert to add answers", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Biotechnology", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Stem cells differentiating into neurons', false, 1), ('B', 'Liver cells differentiating into muscle cells', false, 2), ('C', 'Red Blood Cells differentiating into white blood cells', false, 3), ('D', 'None of the above', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'Which of the following takes place during the post-transcriptional gene regulation?', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2023 - questions only, expert to add answers", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Biotechnology", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'DNA methylation', false, 1), ('B', 'Promoter activation', false, 2), ('C', 'RNA Polymerase binding', false, 3), ('D', 'RNA splicing', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'What is the function of the codon in gene expression?', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2023 - questions only, expert to add answers", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Biotechnology", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'To signal the start of translation', false, 1), ('B', 'To determine the type of amino acid to be incorporated into a protein', false, 2), ('C', 'To control movement of mRNA', false, 3), ('D', 'To activate transcription factors', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'Which metabolic pathway is responsible for the conversion of glucose into two molecules of pyruvate?', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2023 - questions only, expert to add answers", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Biotechnology", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Glycolysis', false, 1), ('B', 'Pyruvate Phosphate Pathway', false, 2), ('C', 'Glucogenesis', false, 3), ('D', 'All of the above', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'All of the following statements are true EXCEPT (genetic engineering and molecules)', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2023 - questions only, expert to add answers", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Biotechnology", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Bar gene in Bt176 eliminates herbicidal activity of glufosinate', false, 1), ('B', 'Ribose is soluble in water', false, 2), ('C', 'Bt176 is a genetically modified soy', false, 3), ('D', 'Codon UAA do not code for amino acids', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', '____________________is not a potential product of fermentation.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2023 - questions only, expert to add answers", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Biotechnology", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Hydrogen gas', false, 1), ('B', 'Oxygen', false, 2), ('C', 'Vinegar', false, 3), ('D', 'Kimchi', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'Electron Transport Chain take place in ________________.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2023 - questions only, expert to add answers", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Biotechnology", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Nucleus', false, 1), ('B', 'Golgi apparatus', false, 2), ('C', 'Endoplasmic reticulum', false, 3), ('D', 'Mitochondria', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'Flow cytometry is used to', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2023 - questions only, expert to add answers", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Biotechnology", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'detect antigens.', false, 1), ('B', 'measure antibody levels.', false, 2), ('C', 'sort and analyze cells based on their properties.', false, 3), ('D', 'test for antibiotic susceptibility.', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'Which of the following is NOT a type of white blood cell involved in the immune response?', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2023 - questions only, expert to add answers", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Biotechnology", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'T cells', false, 1), ('B', 'B cells', false, 2), ('C', 'Platelets', false, 3), ('D', 'Natural Killer (NK) cells', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'The role of the transcription factors is', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2023 - questions only, expert to add answers", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Biotechnology", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'regulate the rate of cell division.', false, 1), ('B', 'maintain the pluripotency in stem cells.', false, 2), ('C', 'control the expression of specific genes that determine cell identity.', false, 3), ('D', 'promote apoptosis.', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'The process by which the species evolve from a common ancestor into distinct forms is termed as', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2023 - questions only, expert to add answers", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Biotechnology", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Convergent evolution', false, 1), ('B', 'Divergent evolution', false, 2), ('C', 'Coevolution', false, 3), ('D', 'Adaptive Radiation', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'What is the concept of “survival of the fittest” in the context of natural selection?', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2023 - questions only, expert to add answers", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Biotechnology", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'The strongest individuals survive and reproduce', false, 1), ('B', 'The most adapted individuals survive and reproduce', false, 2), ('C', 'The most intelligent individuals survive and reproduce', false, 3), ('D', 'The largest individuals survive and reproduce', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'When Mendel crossed a true-breeding yellow-seeded pea plant (YY) with a true-breeding green- seeded pea plant (yy), what was the genotype of the F1 generation?', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2023 - questions only, expert to add answers", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Biotechnology", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'YY', false, 1), ('B', 'yy', false, 2), ('C', 'Yy', false, 3), ('D', 'Yg', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'Which of the following technique is used to predict the three-dimensional structure of proteins?', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2023 - questions only, expert to add answers", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Biotechnology", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Protein folding simulation', false, 1), ('B', 'X-ray crystallography', false, 2), ('C', 'Southern blotting', false, 3), ('D', 'All of the above', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'The primary purpose of using microarrays in molecular biology research is to', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2023 - questions only, expert to add answers", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Biotechnology", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'amplify DNA sequences.', false, 1), ('B', 'sequence the entire genomes.', false, 2), ('C', 'study protein-protein interactions.', false, 3), ('D', 'measure gene expression levels.', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'Genetic drift is', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2023 - questions only, expert to add answers", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Biotechnology", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'the process of selective breeding.', false, 1), ('B', 'the gradual change in the frequency of alleles in a population due to random chance.', false, 2), ('C', 'the process of mutations accumulating over time.', false, 3), ('D', 'the movement of individuals from one habitat to another.', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', '_________________________is the main goal of quantitative proteomics.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2023 - questions only, expert to add answers", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Biotechnology", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Determination of three-dimensional structure of proteins', false, 1), ('B', 'Identification of all proteins in a sample', false, 2), ('C', 'Measurement of changes in protein abundance between different conditions', false, 3), ('D', 'Study of the protein-protein interactions', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'In a DNA molecule, which end is known as the 3’ end?', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2023 - questions only, expert to add answers", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Biotechnology", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'The end where adenine is found', false, 1), ('B', 'The end where guanine is found Deoxyribose sugars', false, 2), ('C', 'The end with a free phosphate group attached to the deoxyribose sugar', false, 3), ('D', 'The end with a free hydroxyl group attached to the deoxyribose sugar', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'During binary fission, the bacterial DNA__________________.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2023 - questions only, expert to add answers", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Biotechnology", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'remains unchanged', false, 1), ('B', 'undergoes mitosis', false, 2), ('C', 'replicates and segregates into two daughter cells', false, 3), ('D', 'condenses into a single chromosome', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'All of the following statements are true EXCEPT (bacteria and fermentation)', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2023 - questions only, expert to add answers", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Biotechnology", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Bacteria protect themselves from viruses by fragmenting the viral DNA with endonuclease', false, 1), ('B', 'Most bacteria reproduce through budding', false, 2), ('C', 'Fermentation refers to production of organic acids by microorganism', false, 3), ('D', 'Generation time represents the time required for a bacterial population to double in number', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'During which stage of drug production are drugs tested on animals to evaluate safety and efficacy?', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2023 - questions only, expert to add answers", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Biotechnology", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Drug discovery', false, 1), ('B', 'Clinical trials', false, 2), ('C', 'Drug Formulation', false, 3), ('D', 'Preclinical testing', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'Which of the following amino acids contain a sulfur atom in its side chain?', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2023 - questions only, expert to add answers", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Biotechnology", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Aspartate', false, 1), ('B', 'Methionine', false, 2), ('C', 'Tyrosine', false, 3), ('D', 'Glutamine', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'The process by which a molecule gains an electron and become negatively charged is called', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2023 - questions only, expert to add answers", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Biotechnology", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Oxidation', false, 1), ('B', 'Endothermic', false, 2), ('C', 'Reduction', false, 3), ('D', 'Combustion', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'The human genome project was launched in the year ___________.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2023 - questions only, expert to add answers", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Biotechnology", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '1990', false, 1), ('B', '1972', false, 2), ('C', '1980', false, 3), ('D', '1989', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'Restriction enzymes are discovered by', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2023 - questions only, expert to add answers", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Biotechnology", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Berg', false, 1), ('B', 'Gellert and Lehman', false, 2), ('C', 'Hamilton Smith and Nathans', false, 3), ('D', 'Hoffmann-Berling', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'Huntington’s Disease is caused by mutation in', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2023 - questions only, expert to add answers", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Biotechnology", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'RNA', false, 1), ('B', 'DNA', false, 2), ('C', 'cDNA', false, 3), ('D', 'mRNA', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'Which of the following bacterial structures play a role in the attachment of bacteria to surfaces during biofilm formation?', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2023 - questions only, expert to add answers", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Biotechnology", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Capsule', false, 1), ('B', 'Plasmid', false, 2), ('C', 'Flagella', false, 3), ('D', 'Spores', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'short_answer', 'How has biotechnology revolutionized agriculture? (5 marks)', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5, 540,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2023 - questions only, expert to add answers", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Biotechnology", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.t, v.m, v.p from nq, (values ('Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1), ('Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2), ('Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3)) as v(l, t, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'short_answer', 'What are the differences between reverse transcription and reverse transcriptase PCR (RT-PCR),
and when are each of these techniques used? (5 marks)', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5, 540,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2023 - questions only, expert to add answers", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Biotechnology", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.t, v.m, v.p from nq, (values ('Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1), ('Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2), ('Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3)) as v(l, t, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'short_answer', 'Discuss the significance of microbial diversity in biotechnology. How can the exploration of unique
microbial strains lead to the development of novel biotechnological applications and products? (5
Marks)', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5, 540,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2023 - questions only, expert to add answers", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Biotechnology", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.t, v.m, v.p from nq, (values ('Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1), ('Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2), ('Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3)) as v(l, t, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'short_answer', 'Explore the challenges and opportunities of using extremophiles (microorganisms thriving in
extreme environments) in biotechnology. (5 marks)', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5, 540,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2023 - questions only, expert to add answers", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Biotechnology", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.t, v.m, v.p from nq, (values ('Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1), ('Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2), ('Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3)) as v(l, t, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'passage', 'Case I
"Biotechnology is transforming modern agriculture by offering innovative solutions. Through genetic
engineering, precision breeding techniques, and advancements in biotech tools, agriculture is evolving
to meet the growing global demand for sustainable and resilient food production systems.” In this
context, answer the following questions.
1. How can biotechnology help address emerging food safety issues, such as the impact of climate change
on food production and distribution? (10 marks)
2. What are the potential risks associated with genetically modified foods, and how are they assessed
and managed? (10 marks)
3. How are biotechnological techniques, such as DNA testing and sequencing, used to trace and identify
sources of foodborne illnesses? (10 marks)
4. Define and briefly explain the following terms/processes: (5x3=15 marks)
a) Bioprocessing
b) Biosafety
c) Marker-Assisted Selection (MAS)
d) Selective Breeding
e) Genetic Diversity
5. Are there any successful examples of commercially available genetically modified animals, and what
are their applications? (5 marks)', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 50, 5400,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2023 - questions only, expert to add answers", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Biotechnology", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-biotech2023-case1', 1, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.t, v.m, v.p from nq, (values ('Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 30.0, 1), ('Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 12.5, 2), ('Expression', 'Clear, organised answer; units and labels where needed.', 7.5, 3)) as v(l, t, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'passage', 'Case II
“Biotechnology is a multidisciplinary science that draws upon knowledge and techniques from various
fields of biology, chemistry, genetics, engineering, and more. This multidisciplinary nature is a
fundamental characteristic of biotechnology and is essential for its success and versatility”. In this
context, answer the following questions.
1. Explain the concept of bioprocessing and its role in the production of biopharmaceuticals and other
biotechnology products (5 Marks).
2. How is Biotechnology different from traditional breeding methods in agriculture? (5 marks)
3. What is Single Cell Protein (SCP), and how is it different from conventional protein sources? (5
marks)
4. Define the following: (5x3 marks=15 marks)
a) Morphogenesis
b) Horizontal Gene Transfer
c) Precursor Metabolite
d) Selectable Marker
e) BLAST
5. How can biotechnology be utilized to address the challenges of soil degradation and nutrient
depletion in agriculture? (10 marks)
6. What is site-directed mutagenesis, and how is it used to modify specific genes for functional studies
or protein engineering? (10 marks)', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 50, 5400,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2023 - questions only, expert to add answers", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Biotechnology", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-biotech2023-case2', 1, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.t, v.m, v.p from nq, (values ('Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 30.0, 1), ('Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 12.5, 2), ('Expression', 'Clear, organised answer; units and labels where needed.', 7.5, 3)) as v(l, t, m, p);
commit;

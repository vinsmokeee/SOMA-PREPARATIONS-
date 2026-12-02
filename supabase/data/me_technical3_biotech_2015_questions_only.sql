-- ME Paper III (Technical, Biotechnology): BCSE 2015 - questions only, expert to add answers: question text only, as DRAFTS; a subject expert adds answers in the admin editor.
begin;
do $$ begin if (select id from public.specialisations where code = 'biotechnology') is null then raise exception 'unknown specialisation biotechnology'; end if; end $$;
delete from public.questions where specialisation_id = (select id from public.specialisations where code = 'biotechnology') and paper_id = (select id from public.exam_papers where code = 'me-technical-3') and status = 'draft' and ai_review ->> 'batch' = 'ME Paper III (Technical, Biotechnology): BCSE 2015 - questions only, expert to add answers';
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'The gene formed by combining two different segment from different source are called', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2015 - questions only, expert to add answers", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Biotechnology", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Recombinant gene', false, 1), ('B', 'Joined gene', false, 2), ('C', 'Both “a” and “b”', false, 3), ('D', 'Chimaeric gene', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'Highest capacity vector is', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2015 - questions only, expert to add answers", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Biotechnology", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Cosmid', false, 1), ('B', 'Yeast integrative vector', false, 2), ('C', 'Bacteriophage vector', false, 3), ('D', 'YAC', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'Which one of the following enzymes is used to cut DNA molecules in rDNA technology?', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2015 - questions only, expert to add answers", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Biotechnology", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Ligase', false, 1), ('B', 'Phosphatase', false, 2), ('C', 'Ribonuclease', false, 3), ('D', 'Restriction enzyme', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'The heterozygosity of any locus can be determined by', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2015 - questions only, expert to add answers", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Biotechnology", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'SNPs', false, 1), ('B', 'RFLPs', false, 2), ('C', 'Either RFLPs analysis or SNP', false, 3), ('D', 'FISH', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'Embryo rescue is a technique to', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2015 - questions only, expert to add answers", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Biotechnology", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Grow /generate hybrids between different plant species', false, 1), ('B', 'Complete the growth of embryos', false, 2), ('C', 'Break the dormancy of seeds', false, 3), ('D', 'All of the above', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'PCR technique was developed by', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2015 - questions only, expert to add answers", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Biotechnology", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Kohler', false, 1), ('B', 'Milstein', false, 2), ('C', 'Kary Mullis', false, 3), ('D', 'Altman', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'PCR is', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2015 - questions only, expert to add answers", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Biotechnology", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'DNA degradation technique', false, 1), ('B', 'DNA amplification technique', false, 2), ('C', 'DNA sequencing technique', false, 3), ('D', 'All of these', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'Two bacteria mostly used in genetic engineering', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2015 - questions only, expert to add answers", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Biotechnology", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Rhizobium and Azotobacter', false, 1), ('B', 'Nitrosomonas and Klebsiella', false, 2), ('C', 'Escherichia and Agrobacterium', false, 3), ('D', 'Rhizobium and Diplococcus', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'Single Nucleotide Polymorphisms (SNPs) is a detection method based on the extending a primer by a single base pair, often referred as', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2015 - questions only, expert to add answers", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Biotechnology", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Restriction fragment length polymorphisms (RFLPs)', false, 1), ('B', 'Micro sequencing', false, 2), ('C', 'AFLP', false, 3), ('D', 'Dot-matrix analysis', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'Which of the following enzyme is used for synthesis of mRNA', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2015 - questions only, expert to add answers", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Biotechnology", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Alkaline Phosphatase', false, 1), ('B', 'RNA primase', false, 2), ('C', 'Reverse transcriptase', false, 3), ('D', 'Taq Polymerase', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'Under alkaline conditions, DNA is more stable than RNA because', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2015 - questions only, expert to add answers", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Biotechnology", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'RNA forms secondary structures', false, 1), ('B', 'RNA is a single stranded molecule', false, 2), ('C', 'RNA has uracil in place of thymidine', false, 3), ('D', 'RNA is susceptible to hydrolysis', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'Gene pairs on separate chromosome pairs assort independently at', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2015 - questions only, expert to add answers", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Biotechnology", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Gene pairing', false, 1), ('B', 'Mitosis', false, 2), ('C', 'Meiosis', false, 3), ('D', 'Random fertilization', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'Most suited method to produce virus free plants is', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2015 - questions only, expert to add answers", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Biotechnology", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Embryo culture', false, 1), ('B', 'Anther culture', false, 2), ('C', 'Ovule culture', false, 3), ('D', 'Meristem culture', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'Phenotype of two heterozygote are intermediate purple colour flower cross with white produces pink flower progeny, this describes', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2015 - questions only, expert to add answers", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Biotechnology", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Complete dominance', false, 1), ('B', 'Codominance', false, 2), ('C', 'Autosomal dominance', false, 3), ('D', 'Incomplete dominance', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'Haploid plants are produced in large number through', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2015 - questions only, expert to add answers", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Biotechnology", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Ovary culture', false, 1), ('B', 'Anther culture', false, 2), ('C', 'Ovule culture', false, 3), ('D', 'Both a and b', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'Vectors designed to replicate in cells of two different species are called.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2015 - questions only, expert to add answers", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Biotechnology", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Phasmids', false, 1), ('B', 'Shuttle vectors', false, 2), ('C', 'Transfer vectors', false, 3), ('D', 'Phagemids', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'Plasmids are important in biotechnology because they are', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2015 - questions only, expert to add answers", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Biotechnology", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Recognition sites on recombinant DNA strands.', false, 1), ('B', 'Surfaces for protein synthesis in eukaryotic recombinants.', false, 2), ('C', 'A vehicle for the insertion of recombinant DNA into bacteria.', false, 3), ('D', 'Proviruses incorporated into the host DNA.', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'Reverse transcriptase PCR uses', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2015 - questions only, expert to add answers", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Biotechnology", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'mRNA as a template to form cDNA', false, 1), ('B', 'DNA as a template to form ssDNA', false, 2), ('C', 'DNA templates to form m RNA', false, 3), ('D', 'RNA as a template to form DNA', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'Time between onset of infection process and reproduction of pathogen is called as', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2015 - questions only, expert to add answers", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Biotechnology", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'compounding period', false, 1), ('B', 'period of illness', false, 2), ('C', 'Latency period', false, 3), ('D', 'none of the above', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'The term “Genome” was coined by H. Winkler in the year;', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2015 - questions only, expert to add answers", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Biotechnology", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '1962', false, 1), ('B', '1996', false, 2), ('C', '1920', false, 3), ('D', '1990', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'Controversy regarding genetically modified organism is mainly due to', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2015 - questions only, expert to add answers", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Biotechnology", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Contamination of water', false, 1), ('B', 'Contamination of soil', false, 2), ('C', 'Its potential cause of allergen to humans and living organisms', false, 3), ('D', 'None of the above', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'Which of the following statements is true regarding genomics?', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2015 - questions only, expert to add answers", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Biotechnology", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Genomics of animals and microorganisms are advanced than plant genomics', false, 1), ('B', 'Genomic information are used by researchers even when entire genome of an organism is not known', false, 2), ('C', 'Wheat genome is being researched currently', false, 3), ('D', 'All of the above', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'A unit of measure of recombination frequency', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2015 - questions only, expert to add answers", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Biotechnology", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'LOD score', false, 1), ('B', 'CentiRay (cR)', false, 2), ('C', 'Karyogram', false, 3), ('D', 'CentiMorgan (cM)', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'Plants derived sexually from the same plant are____ while those derived from somatic tissue from the same plant are____.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2015 - questions only, expert to add answers", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Biotechnology", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'different, identical', false, 1), ('B', 'identical, different', false, 2), ('C', 'different, also different', false, 3), ('D', 'identical and identical also', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'The first field tests were conducted with which of the following genetically altered organism?', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2015 - questions only, expert to add answers", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Biotechnology", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Bt Corn', false, 1), ('B', 'Vaccinia virus containing a gene from the rabies virus', false, 2), ('C', 'Strawberry seedlings sprayed with ice-minus bacteria', false, 3), ('D', 'The Flavr Savr tomato', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'The position of a gene whose variant alleles contribute to quantitative variation of some character is known as', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2015 - questions only, expert to add answers", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Biotechnology", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'R plasmid', false, 1), ('B', 'QTL', false, 2), ('C', 'Proteome', false, 3), ('D', 'SARs', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'The process of binding of primer to denatured strand is called', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2015 - questions only, expert to add answers", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Biotechnology", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Denaturation', false, 1), ('B', 'Annealing', false, 2), ('C', 'substitution', false, 3), ('D', 'none of the above', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'Antibody diversity is generated by', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2015 - questions only, expert to add answers", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Biotechnology", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'protein splicing', false, 1), ('B', 'somatic mutations', false, 2), ('C', 'allelic exclusion', false, 3), ('D', 'interchromosomal recombination', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'Father of Plant Tissue culture', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2015 - questions only, expert to add answers", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Biotechnology", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Parkinson', false, 1), ('B', 'Mendel', false, 2), ('C', 'Haberlandt', false, 3), ('D', 'Kohler', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'short_answer', 'How does Biology differ from Biotechnology? Describe briefly applications of modern biotechnology in (1 x 5 = 5 marks)
a) Microbes
b) Plant
c) Animal
d) Health', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5, 540,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2015 - questions only, expert to add answers", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Biotechnology", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.t, v.m, v.p from nq, (values ('Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1), ('Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2), ('Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3)) as v(l, t, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'short_answer', 'What are the basic steps of polymerase chain reaction (PCR)? Explain. Why are thermostable polymerases used in PCR? Write two applications of PCR. (3+1+1 = 5 marks)', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5, 540,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2015 - questions only, expert to add answers", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Biotechnology", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.t, v.m, v.p from nq, (values ('Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1), ('Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2), ('Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3)) as v(l, t, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'short_answer', 'Write short notes on the following: (1 x 5 = 5 marks)
a) Transgenic plants / GM plant
b) GM food
c) Genomic DNA library
d) Cloning
e) Somatic hybrid', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5, 540,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2015 - questions only, expert to add answers", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Biotechnology", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.t, v.m, v.p from nq, (values ('Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1), ('Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2), ('Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3)) as v(l, t, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'short_answer', 'What is the key function of mitosis? What are the two key functions of meiosis? Who defined the law of "Independent Assortment" and the law of "Segregation of Characteristics"? Explain each law. (1+1+3 = 5 marks)', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5, 540,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2015 - questions only, expert to add answers", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Biotechnology", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.t, v.m, v.p from nq, (values ('Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1), ('Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2), ('Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3)) as v(l, t, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'passage', 'Case I
You are a researcher in one of the research centres of the Renewable Natural Resources Research and Development Centre (RNR-RDC) of the Ministry of Agriculture and Forests. In this context answer the following.
1. You made a monohybrid cross of red and white flowers and got only red flowers in the F1 generation. F2 plants were selfed, which produced progenies having red flowers and white flowers. Explain the basis of using RR and rr symbols to represent the genotype of plants of the parental generation. What does it tell us about the nature of the alleles involved? Justify your answer. (10 marks)
2. Is the use of genetic engineering different from classical breeding of plants and animals? Explain in brief how plant breeding developed from the past to current advancements with a view of GMO. Is GMO the answer to current agricultural problems? (2+4+4 = 10 marks)
3. In a certain population, the frequency of three genotypes is as follows: BB 22%, Bb 62%, bb 16%. What is the likely frequency of the B and b alleles? (5 marks)
(The printed RCSC paper left out the genotype table; the standard textbook data are used here.)
4. In animal husbandry, if two closely related animals are mated for a few generations, it results in loss of fertility and vigour. Why is it so? Given below are the events that are observed in an artificial hybridisation programme: (a) re-bagging; (b) selection of parents; (c) bagging; (d) dusting the pollen on stigma; (e) emasculation; (f) collection of pollen from male parent. Arrange them in the correct sequential order in which they are followed in the hybridisation programme. (2+3 = 5 marks)
5. You are given wheat cultivar A with a resistance gene for stripe rust disease of wheat and cultivar B, which is susceptible to the same disease but has other desirable traits liked by Bhutanese farmers. Explain the conventional breeding and selection methods, together with biotechnology tools, used to obtain a cultivar resistant to stripe rust that keeps all the desirable traits liked by our farmers. (10 marks)
6. Assume that there is an insect problem in rice-growing areas in Bhutan. One of the international research centres working on rice has genetically engineered a GMO rice which is resistant to that particular insect. This GMO can solve the problem of this insect infestation on rice; however, there is gene flow from this insect-resistant rice which can be transferred to another native plant in the community. Would you bring that GMO for Bhutanese farmers? Explain, keeping in mind the Seed Act of Bhutan. (10 marks)', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 50, 5400,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2015 - questions only, expert to add answers", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Biotechnology", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-biotech20152015-case1', 1, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.t, v.m, v.p from nq, (values ('Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 30.0, 1), ('Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 12.5, 2), ('Expression', 'Clear, organised answer; units and labels where needed.', 7.5, 3)) as v(l, t, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'passage', 'Case II
You have been given all the resources used in the application of biotechnology in the Ministry of Agriculture and Forests. Answer the following, to be utilised in the breeding and pathological aspects.
1. What is plant tissue culture? List the various steps involved in it and the factors affecting propagation. How would you use this technique to produce virus-free potato plants? (3+3+4 = 10 marks)
2. What is MAS? Expand it. How will you use marker-assisted breeding in producing a cultivar resistant to diseases? Explain, keeping in mind new developments of biotechnology in plant breeding, why it is preferred over conventional breeding. (2+4+4 = 10 marks)
3. Expand GMO. Is biotechnology fundamentally different from other breeding techniques, and does it pose unacceptable risks? How is a GMO different from a hybrid? (10 marks)
4. In order to obtain the F1 generation, Mendel pollinated a true-breeding, say, tall plant with a true-breeding dwarf plant. But for getting the F2 generation, he simply self-pollinated the tall F1 plants. Why? (5 marks)
5. Describe the role of Agrobacterium tumefaciens in transforming a plant cell. What do you understand by the term bio-pesticide? Name and explain the mode of action of Bt toxin. (2+1+2 = 5 marks)
6. For producing a recombinant protein (for therapeutic purposes) on a large scale, which vector would you choose - a low-copy-number or a high-copy-number vector - and why? Give any two microbes that are useful in biotechnology. How are alleles of a particular gene different? Explain its significance. Based on genomic studies, why do people say that different species and organisms had a common ancestor? (2+1+3+4 = 10 marks)', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 50, 5400,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Biotechnology): BCSE 2015 - questions only, expert to add answers", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Biotechnology", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-biotech20152015-case2', 1, (select id from public.specialisations where code = 'biotechnology'))
  returning id
)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.t, v.m, v.p from nq, (values ('Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 30.0, 1), ('Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 12.5, 2), ('Expression', 'Clear, organised answer; units and labels where needed.', 7.5, 3)) as v(l, t, m, p);
commit;

-- ME Paper III (Technical, Microbiology): BCSE 2021 - questions only, expert to add answers: question text only, as DRAFTS; a subject expert adds answers in the admin editor.
begin;
do $$ begin if (select id from public.specialisations where code = 'microbiology') is null then raise exception 'unknown specialisation microbiology'; end if; end $$;
delete from public.questions where specialisation_id = (select id from public.specialisations where code = 'microbiology') and paper_id = (select id from public.exam_papers where code = 'me-technical-3') and status = 'draft' and ai_review ->> 'batch' = 'ME Paper III (Technical, Microbiology): BCSE 2021 - questions only, expert to add answers';
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'The methods of strain improvement is', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Microbiology): BCSE 2021 - questions only, expert to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Microbiology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'microbiology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Protoplast fusion', false, 1), ('B', 'Recombinant DNA technique', false, 2), ('C', 'Genetic recombination', false, 3), ('D', 'All of the above', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'First genetically engineered and biotechnologically produced vaccine was against', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Microbiology): BCSE 2021 - questions only, expert to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Microbiology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'microbiology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'AIDS', false, 1), ('B', 'Small pox', false, 2), ('C', 'Herpes simplex', false, 3), ('D', 'Hepatitis B', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'Which of the following cytochrome is observed in bacteria and can react with molecular oxygen?', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Microbiology): BCSE 2021 - questions only, expert to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Microbiology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'microbiology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Cyt b', false, 1), ('B', 'Cyt c', false, 2), ('C', 'Cyt d', false, 3), ('D', 'Cyt o', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'Community acquired atypical pneumonia can be caused by which one of the following organisms?', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Microbiology): BCSE 2021 - questions only, expert to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Microbiology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'microbiology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Legionella pneumophilia', false, 1), ('B', 'Staphylococcus aureus', false, 2), ('C', 'Klebsiella pneumonia', false, 3), ('D', 'Mycoplasma pneumonia', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'The technique involved in comparing the DNA components of two samples is known as', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Microbiology): BCSE 2021 - questions only, expert to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Microbiology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'microbiology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Monoclonal antibody techniques', false, 1), ('B', 'Genetic finger printing', false, 2), ('C', 'Recombinant DNA technology', false, 3), ('D', 'Polymerase chain reaction', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'The bases Adenine and Thymine are paired with', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Microbiology): BCSE 2021 - questions only, expert to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Microbiology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'microbiology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Double hydrogen bonds', false, 1), ('B', 'Single hydrogen bonds', false, 2), ('C', 'Triple hydrogen bonds', false, 3), ('D', 'Both b) and c)', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'Salmonella typhi is causative organism of', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Microbiology): BCSE 2021 - questions only, expert to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Microbiology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'microbiology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Undulent fever', false, 1), ('B', 'Remittent fever', false, 2), ('C', 'Dengue fever', false, 3), ('D', 'Enteric fever', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'Virulent factor in pneumococcus is', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Microbiology): BCSE 2021 - questions only, expert to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Microbiology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'microbiology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Cell wall', false, 1), ('B', 'Capsule', false, 2), ('C', 'Mesosomes', false, 3), ('D', 'Emdotoxins', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'The most important energy-yielding reaction for an aerobic organism is', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Microbiology): BCSE 2021 - questions only, expert to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Microbiology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'microbiology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Glycosis', false, 1), ('B', 'EMP', false, 2), ('C', 'KDPG', false, 3), ('D', 'both b) and c)', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'Differential staining of bacteria spore is related to', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Microbiology): BCSE 2021 - questions only, expert to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Microbiology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'microbiology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Albert’s staining', false, 1), ('B', 'Lugol’ s staining', false, 2), ('C', 'Moller’s staining', false, 3), ('D', 'Indian ink preparation', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'Nagler’s reaction detects', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Microbiology): BCSE 2021 - questions only, expert to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Microbiology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'microbiology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Coagulase', false, 1), ('B', 'Hyaluronidase', false, 2), ('C', 'Lecithinase', false, 3), ('D', 'None of the above', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'L-Lysine is produced from', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Microbiology): BCSE 2021 - questions only, expert to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Microbiology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'microbiology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Corynebacterium glutamicum', false, 1), ('B', 'Clostridium botulinum', false, 2), ('C', 'Mycobacterium sps', false, 3), ('D', 'Pseudomonas', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'Treponema pallidum can be best identified using', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Microbiology): BCSE 2021 - questions only, expert to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Microbiology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'microbiology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Fluorescence microscope', false, 1), ('B', 'Bright field microscope', false, 2), ('C', 'Dark field microscope', false, 3), ('D', 'Fluorescence microscope', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'Which of the following is a neutral stain?', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Microbiology): BCSE 2021 - questions only, expert to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Microbiology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'microbiology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Picric acid', false, 1), ('B', 'Gmiemsa', false, 2), ('C', 'Neutral red', false, 3), ('D', 'Malachite green', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'Multiple antibiotic resistance is mediated by', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Microbiology): BCSE 2021 - questions only, expert to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Microbiology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'microbiology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Episome', false, 1), ('B', 'Plasmid', false, 2), ('C', 'Colplasmid', false, 3), ('D', 'both b) and c)', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'Which one of the following organisms requires tryptophan for growth?', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Microbiology): BCSE 2021 - questions only, expert to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Microbiology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'microbiology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'H.influenza', false, 1), ('B', 'Vibrio', false, 2), ('C', 'Gonococci', false, 3), ('D', 'S.typhi', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'Plasmids are ideal vectors for gene cloning as they', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Microbiology): BCSE 2021 - questions only, expert to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Microbiology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'microbiology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'can be multiplied by culturing.', false, 1), ('B', 'can be multiplied in the laboratory using enzymes.', false, 2), ('C', 'can replicate freely outside the bacterial cell.', false, 3), ('D', 'are self-replicating within the bacterial cell.', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'The enzyme required for DNA from RNA template is', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Microbiology): BCSE 2021 - questions only, expert to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Microbiology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'microbiology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'RNA polymerase', false, 1), ('B', 'Reverse transcriptase', false, 2), ('C', 'DNA polymerase', false, 3), ('D', 'Terminal transferase', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'The gene transfer occurs by', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Microbiology): BCSE 2021 - questions only, expert to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Microbiology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'microbiology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Transformation', false, 1), ('B', 'Transduction', false, 2), ('C', 'Conjugation', false, 3), ('D', 'Cell fusion', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'The antibody that is first formed after infection is', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Microbiology): BCSE 2021 - questions only, expert to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Microbiology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'microbiology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'IgG', false, 1), ('B', 'IgM', false, 2), ('C', 'IgD', false, 3), ('D', 'IgE', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'Which of the following contains structures composed of N-acetylmuramic acid and N- acetylglucosamine?', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Microbiology): BCSE 2021 - questions only, expert to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Microbiology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'microbiology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Mycoplasmas', false, 1), ('B', 'Amoeba', false, 2), ('C', 'E.coli', false, 3), ('D', 'Spheroplast', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'Which one of the following statements regarding gram staining is wrong?', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Microbiology): BCSE 2021 - questions only, expert to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Microbiology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'microbiology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Mycobacterium tuberculosis stains blue because of the thick lipid layer.', false, 1), ('B', 'Streptococcus pyogenes stains blue because of a thick peptidoglycan layer.', false, 2), ('C', 'Escherichia coli stains pink because of a thin peptidoglycan layer.', false, 3), ('D', 'Mycoplasma pneumoniae is not visible in the Gram’s stain because it has no cell wall.', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'Which bacterial components is least likely to contain useful antigens?', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Microbiology): BCSE 2021 - questions only, expert to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Microbiology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'microbiology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Cell wall', false, 1), ('B', 'Flagella', false, 2), ('C', 'Ribosomes', false, 3), ('D', 'Capsule', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'The association of endotoxin in gram-negative bacteria is due to the presence of', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Microbiology): BCSE 2021 - questions only, expert to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Microbiology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'microbiology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Steroids', false, 1), ('B', 'Peptidoglycan', false, 2), ('C', 'Lipopolysaccharides', false, 3), ('D', 'Polypeptide', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'The prokaryotic cell membrane', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Microbiology): BCSE 2021 - questions only, expert to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Microbiology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'microbiology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'contains metabolic enzymes.', false, 1), ('B', 'is selectively permeable.', false, 2), ('C', 'regulates the entry and exit of materials.', false, 3), ('D', 'contains proteins and phospholipids.', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'Cytochromes are', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Microbiology): BCSE 2021 - questions only, expert to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Microbiology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'microbiology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Oxygen acceptors', false, 1), ('B', 'ATP acceptors', false, 2), ('C', 'Electron acceptors', false, 3), ('D', 'Protein acceptors', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'Attenuation means', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Microbiology): BCSE 2021 - questions only, expert to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Microbiology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'microbiology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'killing of the bacteria (microorganism)', false, 1), ('B', 'inactivation of bacteria', false, 2), ('C', 'activating the bacteria', false, 3), ('D', 'both a) and b)', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'The properties which is common to Gram positive and negative cell walls are', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Microbiology): BCSE 2021 - questions only, expert to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Microbiology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'microbiology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'equal susceptibility to hydrolysis by lysozyme.', false, 1), ('B', 'peptide crosslinks between polysaccharides.', false, 2), ('C', 'rigid peptoglycon activity.', false, 3), ('D', 'greater resistance to drying than vegetative cell.', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'Drug resistance in bacteria is mainly determined by factor', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Microbiology): BCSE 2021 - questions only, expert to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Microbiology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'microbiology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'F', false, 1), ('B', 'R', false, 2), ('C', 'Col', false, 3), ('D', 'Lysogenic factor', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'mcq', 'The major immunoglobulin present in the human serum is', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Microbiology): BCSE 2021 - questions only, expert to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Microbiology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'microbiology'))
  returning id
)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'IgG', false, 1), ('B', 'IgA', false, 2), ('C', 'IgE', false, 3), ('D', 'IgG', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'short_answer', 'Define serial dilution and its objectives. What is the dilution factor if you add 0.2 mL of a stock
solution to 3.8 mL of diluent?', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5, 540,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Microbiology): BCSE 2021 - questions only, expert to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Microbiology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'microbiology'))
  returning id
)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.t, v.m, v.p from nq, (values ('Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1), ('Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2), ('Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3)) as v(l, t, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'short_answer', 'What is IMViC test? Explain its procedures for Escherichia coli.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5, 540,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Microbiology): BCSE 2021 - questions only, expert to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Microbiology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'microbiology'))
  returning id
)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.t, v.m, v.p from nq, (values ('Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1), ('Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2), ('Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3)) as v(l, t, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'short_answer', 'What are the types of Staining Techniques used in Microbiology?', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5, 540,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Microbiology): BCSE 2021 - questions only, expert to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Microbiology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'microbiology'))
  returning id
)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.t, v.m, v.p from nq, (values ('Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1), ('Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2), ('Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3)) as v(l, t, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'short_answer', 'What are the different types of bacterial culture media? State its classification, types and uses with
examples.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5, 540,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Microbiology): BCSE 2021 - questions only, expert to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Microbiology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'microbiology'))
  returning id
)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.t, v.m, v.p from nq, (values ('Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1), ('Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2), ('Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3)) as v(l, t, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'passage', 'Case I
A 65-year-old dairy farmer and his family develops a severe headache, muscle ache, neck stiffness,
possibly after eating contaminated food. He has no papilledema. A lumbar puncture is performed, and
a Gram stain of the CSF obtained shows many short, gram-positive rods.
Question 1
Based on the clinical findings presented, what is the most likely causative agent and the condition of
the case above? Define outbreak and state reasons for investigating the outbreak. (20 marks)
Question 2
What is hypothesis generation and explain how it can be done .What are the ways by which you can
evaluate your hypothesis. (20 marks)
Question 3
As a Microbiologist, the main goal of outbreak investigation is to minimize the public health impact of
disease outbreaks. When investigating, an outbreak approach to investigation should be very
systematic. What would be some of the steps you would take to investigate the outbreak? (10 marks)', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 50, 5400,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Microbiology): BCSE 2021 - questions only, expert to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Microbiology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-microbio2021-case1', 1, (select id from public.specialisations where code = 'microbiology'))
  returning id
)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.t, v.m, v.p from nq, (values ('Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 30.0, 1), ('Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 12.5, 2), ('Expression', 'Clear, organised answer; units and labels where needed.', 7.5, 3)) as v(l, t, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id)
  values ('ME', 'passage', 'Case II
A non-lactose fermenting microorganism on MacConkey was isolated from the sputum of a 75-year-
old man admitted in a medical ward. The man has a previous history of admission in hospital and
received various antibiotics during the visits. The direct microscopy of the sputum showed
15WBSc/HPF and more than 10 epithelial cells/HPF. Subsequent antimicrobial susceptibility result
showed that the isolate was highly resistant to most of the antibiotic prescribed by the physician.
Question 1
What are the components of MacConkey agar that supports the growth of different microorganism?
(20 marks)
Question 2
What is Minimum Inhibitory Concentration (MIC) and what are the types of test carried out to
determine MIC? How would you interpret the Antimicrobial susceptibility test results? (20 marks)
Question 3
Name two non-lactose and lactose fermentative bacteria. What are the two main pathways through
which AMR is achieved? (10 marks)', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 50, 5400,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a subject expert must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Microbiology): BCSE 2021 - questions only, expert to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Microbiology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-microbio2021-case2', 1, (select id from public.specialisations where code = 'microbiology'))
  returning id
)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.t, v.m, v.p from nq, (values ('Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 30.0, 1), ('Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 12.5, 2), ('Expression', 'Clear, organised answer; units and labels where needed.', 7.5, 3)) as v(l, t, m, p);
commit;

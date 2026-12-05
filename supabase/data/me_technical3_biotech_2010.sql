-- ME Paper III (Technical, Biotechnology): BCSE 2010, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'biotechnology', 'Biotechnology' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'biotechnology') is null then raise exception 'unknown specialisation biotechnology'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Evolutionary relation between different organism can be determined by using', null, 'A phylogenetic tree shows the evolutionary relationships (common ancestry) among organisms or genes, built from morphological or sequence data.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biotechnology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biotechnology): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Biotechnology", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biotechnology'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Maternity tree', false, 1), ('B', 'Phylogenetic tree', true, 2), ('C', 'Paternity tree', false, 3), ('D', 'Family tree', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Main determinant of basic structural and physiological properties of an organism', null, 'Proteins (enzymes, structural and transport proteins) carry out almost all functions and build structures; DNA carries the information, but the proteins it encodes determine the structural and physiological properties.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biotechnology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biotechnology): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Biotechnology", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biotechnology'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Ribonucleic acid (RNA)', false, 1), ('B', 'Deoxyribonucleic acid (DNA)', false, 2), ('C', 'Genome', false, 3), ('D', 'Protein', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Truly different version of the same basic genes which differ from each other generally in small ways. This specific forms of genes are called', null, 'Alleles are alternative forms of the same gene at the same locus, usually differing by small changes in sequence.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biotechnology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biotechnology): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Biotechnology", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biotechnology'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Race', false, 1), ('B', 'Forma Specialis', false, 2), ('C', 'Alleles', true, 3), ('D', 'Isolates', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'RNA is composed of nucleotide which contains', null, 'RNA nucleotides contain the sugar ribose (DNA contains deoxyribose), a phosphate and a base (A, G, C, U).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biotechnology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biotechnology): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Biotechnology", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biotechnology'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Gene', false, 1), ('B', 'Amino acid', false, 2), ('C', 'Sugar ribose', true, 3), ('D', 'Deoxyribose', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The polymerization of Ribonucleotides are catalyzed by enzyme known as', null, 'RNA polymerase joins ribonucleotides into RNA during transcription, using DNA as the template.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biotechnology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biotechnology): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Biotechnology", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biotechnology'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Reverse transcriptase', false, 1), ('B', 'RNA polymerase', true, 2), ('C', 'Ribosome', false, 3), ('D', 'DNA polymerase', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Mendel’s experiment describes two pure-breeding parental lines that differed in one character, such lines produce progeny that are heterozygous for one gene, such heterozygote are also called', null, 'Crossing two pure lines differing in one character gives F1 heterozygous for one gene - monohybrids.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biotechnology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biotechnology): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Biotechnology", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biotechnology'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Monohybrids', true, 1), ('B', 'Dihybrid', false, 2), ('C', 'None of the above', false, 3), ('D', 'Meiosis', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'During cell division (Mitosis) sister chromatids which lie side by side do not become visible during', null, 'In interphase the chromatin is uncoiled, so the two sister chromatids (after S phase) are not visible; they condense and become visible from prophase.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biotechnology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biotechnology): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Biotechnology", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biotechnology'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Metaphase', false, 1), ('B', 'Telophase', false, 2), ('C', 'Prophase', false, 3), ('D', 'Interphase', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Region of chromosome to which spindle fiber attaches are called', null, 'The centromere carries the kinetochore, to which spindle microtubules attach during cell division.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biotechnology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biotechnology): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Biotechnology", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biotechnology'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Heterochromatin', false, 1), ('B', 'Centromeres', true, 2), ('C', 'Chromomeres', false, 3), ('D', 'Euchromatin', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'How many chromosome pairs are present in Triticum aestivum', null, 'Bread wheat (Triticum aestivum) is hexaploid, 2n = 6x = 42, i.e. 21 pairs of chromosomes (A, B and D genomes).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biotechnology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biotechnology): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Biotechnology", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biotechnology'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '30', false, 1), ('B', '31', false, 2), ('C', '21', true, 3), ('D', '16', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Independent assortment or crossing over results into', null, 'Independent assortment of unlinked genes and crossing over between linked genes both produce recombinant combinations of alleles - recombination.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biotechnology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biotechnology): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Biotechnology", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biotechnology'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Linkage', false, 1), ('B', 'Coupling', false, 2), ('C', 'Recombination', true, 3), ('D', 'Interlocus', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A situation in which the differential phenotypic expression of genotypes at one locus depends on the genotypes at another locus is', null, 'Epistasis is the interaction in which the genotype at one locus alters (masks or modifies) the expression of genotypes at another locus.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biotechnology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biotechnology): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Biotechnology", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biotechnology'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Epistasis', true, 1), ('B', 'Alleles', false, 2), ('C', 'Archea', false, 3), ('D', 'Replicons', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A virus for which the natural host is a bacterial cell', null, 'A bacteriophage (phage) is a virus that infects bacteria.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biotechnology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biotechnology): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Biotechnology", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biotechnology'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Clone genes', false, 1), ('B', 'DNA probe', false, 2), ('C', 'Plasmid', false, 3), ('D', 'Phage', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Primary structure of proteins are composed of an arrangement of', null, 'The primary structure of a protein is its linear sequence of amino acids joined by peptide bonds.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biotechnology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biotechnology): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Biotechnology", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biotechnology'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Amino Acid', true, 1), ('B', 'Lipoproteins', false, 2), ('C', 'Monosaccharides', false, 3), ('D', 'Nucleic Acid', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'One important approach to gene cloning uses', null, 'Plasmids are widely used cloning vectors: the gene is inserted into a plasmid, which is introduced into bacteria and replicated.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biotechnology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biotechnology): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Biotechnology", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biotechnology'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Whole chromosomes.', false, 1), ('B', 'Noncoding nucleotide sequences.', false, 2), ('C', 'Plasmids.', true, 3), ('D', 'DNA strand', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Specific amino acid changes can be detected in protein by', null, 'A specific amino acid change can be found by sequencing the protein, or by peptide fingerprinting (Ingram found the sickle-cell glutamate-to-valine change this way).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biotechnology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biotechnology): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Biotechnology", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biotechnology'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'both a and c', true, 1), ('B', 'fingerprinting', false, 2), ('C', 'chromosomal walking', false, 3), ('D', 'Amino acid sequencing', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The association of complementary DNA (or RNA) strands to form a double helix is known as', null, 'Annealing (hybridisation) is the pairing of complementary single strands of DNA or RNA by hydrogen bonds to form a double helix.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biotechnology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biotechnology): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Biotechnology", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biotechnology'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'QTL', false, 1), ('B', 'Amplimers', false, 2), ('C', 'Anticodon', false, 3), ('D', 'Annealing', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A family of programs that search sequence databases for matches to a query sequence is known as', null, 'BLAST (Basic Local Alignment Search Tool) is a family of programs (blastn, blastp, blastx...) that search sequence databases for matches to a query.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biotechnology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biotechnology): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Biotechnology", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biotechnology'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'None of the above', false, 1), ('B', 'SPSS', false, 2), ('C', 'BLAST', true, 3), ('D', 'PALMS', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A measure of the likelihood of genetic linkage between loci.', null, 'The LOD (logarithm of odds) score measures the likelihood of linkage between loci; a LOD of 3 or more is usual evidence of linkage.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biotechnology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biotechnology): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Biotechnology", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biotechnology'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'LOD score', true, 1), ('B', 'Prior probability', false, 2), ('C', 'Quantitative trait locus', false, 3), ('D', 'Recombination fraction', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Enzymes that can make a DNA strand using an RNA template. Used to make cDNA libraries and for RT-PCR', null, 'Reverse transcriptase is an RNA-dependent DNA polymerase that copies RNA into complementary DNA, used for cDNA libraries and RT-PCR.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biotechnology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biotechnology): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Biotechnology", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biotechnology'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'DNA polymerase', false, 1), ('B', 'RNA polymerase', false, 2), ('C', 'PCR polymerase', false, 3), ('D', 'Reverse transcriptase', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A microarray of oligonucleotides or cDNA clones fixed on a glass surface.', null, 'A DNA chip (DNA microarray) is a glass slide or chip carrying thousands of oligonucleotides or cDNA probes, used to study expression of many genes at once.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biotechnology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biotechnology): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Biotechnology", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biotechnology'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'DNA footprinting', false, 1), ('B', 'DNA chip', true, 2), ('C', 'DNA profiling', false, 3), ('D', 'DNA fingerprinting', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A chromosomal region that remains highly condensed throughout the cell cycle and shows little or no evidence of active gene expression.', null, 'Heterochromatin stays highly condensed through the cell cycle and is mostly transcriptionally inactive (e.g. centromeric regions).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biotechnology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biotechnology): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Biotechnology", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biotechnology'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Heterochromatin', true, 1), ('B', 'Imprinting', false, 2), ('C', 'Intron', false, 3), ('D', 'Isochromosome', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A mathematical equation describing the relation between recombination fraction and genetic distance.', null, 'A mapping function (e.g. Haldane''s or Kosambi''s) converts recombination fraction into map distance, correcting for multiple crossovers.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biotechnology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biotechnology): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Biotechnology", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biotechnology'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Recombination fraction', false, 1), ('B', 'Mapping function', true, 2), ('C', 'Centi Morgan', false, 3), ('D', 'Probability', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on homologous genes.

a) Define paralogs, orthologs, homology and analogy. (2 marks)', 'a) Homology - similarity between genes (or structures) because they descend from a common ancestor. Analogy - similarity of function or form that has arisen independently, without common ancestry (convergent evolution), e.g. wings of birds and insects. Homologous genes are of two kinds: orthologs - homologous genes in different species that separated when the species diverged (speciation), and usually keep the same function; paralogs - homologous genes that arose by duplication of a gene within one genome, and often evolve new or specialised functions.', null, '[{"point": "Homology: similarity due to shared common ancestry; analogy: similarity of function/ form without common ancestry (convergent evolution)", "marks": 1}, {"point": "Orthologs: homologous genes in different species that diverged by speciation; paralogs: homologous genes that arose by gene duplication within a genome", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biotechnology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biotechnology): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Biotechnology", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-biotech2010-s1', 1, null, null, (select id from public.specialisations where code = 'biotechnology'), null)
  returning id
)
insert into me_q select 'S1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on homologous genes.

b) Let''s consider a gene A in species 1 which at a certain moment is duplicated to form genes A1 and A2. Many million years later species 1 has evolved into different species 2 and 3. Give examples of paralogs and orthologs by examining the genes A1 and A2 in species 1, 2 and 3, supported with examples. (3 marks)', 'b) Gene A was duplicated in species 1 to give A1 and A2, which are therefore paralogs in species 1. After species 1 evolved into species 2 and 3, each new species carries A1 and A2. Paralogs: A1 and A2 within species 2; A1 and A2 within species 3; and also A1 of species 2 with A2 of species 3 (and A2 of species 2 with A1 of species 3), because their common ancestor was the duplication event. Orthologs: A1 of species 2 with A1 of species 3, and A2 of species 2 with A2 of species 3, because they diverged through speciation. Real examples: the human alpha-globin and beta-globin genes (and myoglobin) are paralogs from ancient duplications; human beta-globin and mouse beta-globin are orthologs.', null, '[{"point": "Paralogs: A1 and A2 in species 1; A1 and A2 in species 2 (and in 3); also A1 of species 2 and A2 of species 3 (related through the duplication)", "marks": 1.5}, {"point": "Orthologs: A1 of species 2 and A1 of species 3; A2 of species 2 and A2 of species 3 (related through speciation); real examples - alpha and beta globin genes are paralogs; human and mouse beta-globin are orthologs", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biotechnology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biotechnology): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Biotechnology", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-biotech2010-s1', 2, null, null, (select id from public.specialisations where code = 'biotechnology'), null)
  returning id
)
insert into me_q select 'S1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Define the following terms.

a) Inoculum (1 mark)', 'a) Inoculum - the pathogen or any part of it (spores, sclerotia, mycelium, bacterial cells, virus particles, nematode eggs) that comes into contact with a host and can cause infection; primary inoculum starts the disease in a season, secondary inoculum spreads it.', null, '[{"point": "Inoculum: the pathogen or its parts (spores, mycelium, bacteria, virus particles) that reach and can infect a host; primary and secondary inoculum", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biotechnology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biotechnology): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Biotechnology", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-biotech2010-s3', 1, null, null, (select id from public.specialisations where code = 'biotechnology'), null)
  returning id
)
insert into me_q select 'S3a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S3a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Define the following terms.

b) Necrotroph (1 mark)', 'b) Necrotroph - a pathogen that kills host cells, usually with toxins and cell-wall-degrading enzymes, and then lives on the dead tissue (e.g. Botrytis cinerea, Rhizoctonia solani); the opposite of a biotroph, which feeds on living cells.', null, '[{"point": "Necrotroph: pathogen that kills host cells (toxins, enzymes) and feeds on the dead tissue, e.g. Botrytis, Rhizoctonia, Cochliobolus", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biotechnology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biotechnology): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Biotechnology", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-biotech2010-s3', 2, null, null, (select id from public.specialisations where code = 'biotechnology'), null)
  returning id
)
insert into me_q select 'S3b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S3b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Define the following terms.

c) Race-specific resistance (1 mark)', 'c) Race-specific resistance - (vertical resistance) host resistance that is effective against certain races (strains) of a pathogen but not against others; usually controlled by single major resistance (R) genes following the gene-for-gene relationship, and can break down when a new virulent race appears.', null, '[{"point": "Race-specific (vertical) resistance: resistance effective against some races of a pathogen but not others, usually controlled by single major R genes (gene-for-gene); can break down", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biotechnology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biotechnology): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Biotechnology", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-biotech2010-s3', 3, null, null, (select id from public.specialisations where code = 'biotechnology'), null)
  returning id
)
insert into me_q select 'S3c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S3c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Define the following terms.

d) Saprophytes (1 mark)', 'd) Saprophytes - organisms that obtain their food from dead and decaying organic matter (e.g. many fungi and bacteria); they are decomposers and recycle nutrients.', null, '[{"point": "Saprophytes: organisms that obtain nutrients from dead, decaying organic matter (many fungi and bacteria; decomposers)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biotechnology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biotechnology): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Biotechnology", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-biotech2010-s3', 4, null, null, (select id from public.specialisations where code = 'biotechnology'), null)
  returning id
)
insert into me_q select 'S3d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S3d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Define the following terms.

e) Virulence (1 mark)', 'e) Virulence - the degree of pathogenicity of a pathogen, i.e. how severe a disease it can cause; in plant pathology also the ability of a pathogen race to overcome a particular resistance gene.', null, '[{"point": "Virulence: the degree of pathogenicity - the ability/ severity with which a pathogen causes disease; in plant pathology, ability of a race to overcome a specific resistance gene", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biotechnology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biotechnology): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Biotechnology", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-biotech2010-s3', 5, null, null, (select id from public.specialisations where code = 'biotechnology'), null)
  returning id
)
insert into me_q select 'S3e', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S3e' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on Mendelian inheritance.

a) Explain one of Mendel''s laws. (2 marks)', 'a) Mendel''s law of segregation: every individual carries two alleles (Mendel''s ''factors'') for each character, one from each parent. During gamete formation (meiosis) the two alleles separate, so each gamete receives only one of them; at fertilisation the pairs are restored at random. In a heterozygote, the dominant allele determines the phenotype, but the recessive allele is not lost and reappears in the next generation. (Mendel''s second law, independent assortment, states that alleles of different genes assort independently into gametes.)', null, '[{"point": "Law of segregation: each individual has two alleles (factors) for a character; they separate (segregate) during gamete formation so each gamete carries one; fertilisation restores the pair; (or law of independent assortment / dominance explained correctly)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biotechnology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biotechnology): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Biotechnology", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-biotech2010-s4', 1, null, null, (select id from public.specialisations where code = 'biotechnology'), null)
  returning id
)
insert into me_q select 'S4a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S4a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S4a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on Mendelian inheritance.

b) Two black guinea pigs were mated and over several years produced 29 black and 9 white offspring. Explain these results, giving the genotypes of the parents and progeny. (3 marks)', 'b) The offspring are 29 black : 9 white, about 3 : 1 (expected 28.5 : 9.5 out of 38), the classical monohybrid ratio. Black (B) is dominant over white (b). Both black parents must be heterozygous, Bb - otherwise white (bb) offspring could not appear. Bb x Bb gives gametes B and b from each parent; the progeny are 1 BB : 2 Bb : 1 bb. BB and Bb (three-quarters) are black, bb (one-quarter) is white. Black offspring can be BB or Bb (one-third BB, two-thirds Bb); white offspring are all bb.', null, '[{"point": "29 : 9 is close to 3 : 1 (expected 28.5 : 9.5) - typical monohybrid F2 ratio; black (B) dominant over white (b)", "marks": 1}, {"point": "Both parents heterozygous Bb x Bb; gametes B and b; progeny 1 BB : 2 Bb : 1 bb; black = BB and Bb (3/4), white = bb (1/4)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biotechnology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biotechnology): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Biotechnology", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-biotech2010-s4', 2, null, null, (select id from public.specialisations where code = 'biotechnology'), null)
  returning id
)
insert into me_q select 'S4b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S4b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S4b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
There are two ways of enhancing desired traits in varieties of crops: one is through conventional plant breeding and the other is genetic engineering. The best known example of genetic engineering is the use of Bt genes in corn and other crops against the corn borer.

1. Should Bhutan go for GMOs or conventional breeding in order to produce resistant cultivars for fighting against diseases and insects and ultimately raise its food self-sufficiency? Explain your answer and support it with justification for the position you have chosen. (15 marks)', 'Position: in Bhutan''s present situation I would choose conventional breeding, strengthened by modern non-GM biotechnology tools (marker-assisted selection, tissue culture, participatory varietal selection), rather than genetically modified crops.
Justification:
1. Law and policy: the Biosafety Act of Bhutan 2015 prohibits the import, transit, use, intentional introduction and research of GMOs capable of reproducing (i.e. GM seeds and plants); only non-reproducible GM food and feed can be imported after risk assessment. Bhutan follows a precautionary, organic/ natural-farming direction under Gross National Happiness and its Constitution''s commitment to environmental conservation.
2. Biodiversity: Bhutan is rich in crop landraces (red rice, maize, buckwheat varieties) and wild relatives; GM crops risk gene flow and genetic erosion.
3. Farmers: most are smallholders who save their own seed; GM seed is costly, patented and must be bought every season; dependence on foreign companies would increase.
4. Markets: an organic and ''GMO-free'' image adds value to Bhutanese produce and tourism.
5. Capacity: strong regulatory, testing and monitoring capacity is needed for GMOs.
Arguments on the other side: genetic engineering is faster and can introduce genes from unrelated organisms - e.g. Bt (cry) genes give insect resistance and cut insecticide use, herbicide tolerance simplifies weeding - so yields may rise quickly. However, pests can develop resistance, there may be effects on non-target organisms and possible allergenicity concerns, and benefits depend on management.
Conclusion: food self-sufficiency depends as much on irrigation, mechanisation, soil fertility, integrated pest management, post-harvest handling and extension as on varieties. Bhutan can breed resistant, high-yielding varieties from its own and introduced germplasm with conventional methods and marker-assisted selection, and review GM crops case by case under the Biosafety Act if conditions change.', null, '[{"point": "Clear position stated with justification (either is acceptable if well argued); most answers: conventional breeding (+ marker-assisted selection, participatory breeding) for Bhutan now", "marks": 3}, {"point": "Arguments for conventional/ MAS: Biosafety Act of Bhutan 2015 prohibits import, use, release and research of reproducible GMOs; national organic/ natural farming direction, GNH, biodiversity conservation (landraces, red rice); small farms, farmer-saved seed; consumer and export (organic) image; cheaper, no IPR dependence", "marks": 5}, {"point": "Arguments/ facts on GMOs: faster, can bring genes from unrelated species (Bt cry toxins, herbicide tolerance), higher yield and less pesticide; but biosafety risks - gene flow to wild relatives, resistance in pests, non-target effects, allergenicity, seed dependence, capacity for regulation lacking", "marks": 4}, {"point": "Strategy: conventional + MAS, tissue culture, use of local germplasm, IPM, irrigation, mechanisation, extension; review GMOs case by case under the Act in future", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biotechnology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan law points (Biosafety Act 2015) and GURT facts from ADB/ FAO/ CBD pages: the Biotechnology expert should check them."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biotechnology): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Biotechnology", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-biotech2010-case1', 1, null, null, (select id from public.specialisations where code = 'biotechnology'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
There are two ways of enhancing desired traits in varieties of crops: one is through conventional plant breeding and the other is genetic engineering. The best known example of genetic engineering is the use of Bt genes in corn and other crops against the corn borer.

2. What is a genetically modified organism (GMO)? Give one example and explain how to make a GMO. (20 marks)', 'A genetically modified organism (GMO) is an organism whose genetic material has been changed by genetic engineering (recombinant DNA technology) in a way that does not happen naturally through mating or natural recombination - usually by inserting one or more genes from another organism (a transgenic organism), or by deleting or editing its own genes.
Example: Bt cotton (or Bt maize) carries a cry gene from the soil bacterium Bacillus thuringiensis that makes a protein toxic to bollworms/ corn borers, so the crop resists these insects. (Others: Golden Rice with beta-carotene; glyphosate-tolerant soybean; bacteria making human insulin.)
How a GM plant is made:
1. Identify and isolate the gene of interest - e.g. the cry gene - by PCR or by cutting it from DNA with restriction enzymes; the codon usage may be optimised for plants.
2. Make the gene construct: join the gene to a promoter (e.g. CaMV 35S for constant expression or a tissue-specific promoter), a terminator (e.g. nos) and a selectable marker gene (e.g. nptII for kanamycin resistance or hpt for hygromycin), and insert it into a vector - usually the T-DNA region of a binary Ti plasmid - using DNA ligase; multiply the plasmid in E. coli.
3. Transformation: introduce the construct into plant cells, usually by Agrobacterium tumefaciens - the bacterium''s vir genes transfer the T-DNA carrying the gene into the plant genome - or by direct methods such as the gene gun (biolistics, gold particles coated with DNA), electroporation or PEG treatment of protoplasts. Explants such as leaf discs, immature embryos or calli are used.
4. Selection and regeneration: grow the cells on a medium with the antibiotic or herbicide, so only transformed cells survive, and regenerate whole plants by tissue culture (shoot and root induction).
5. Confirmation: PCR and Southern blotting to show the gene is integrated (and its copy number); RT-PCR, Western blot or ELISA to show it is expressed; bioassays (e.g. insect feeding) to show the trait works.
6. Evaluation: grow in contained greenhouses and confined field trials over several generations, select stable lines, back-cross into good varieties, and carry out food, feed and environmental safety assessments before regulatory approval (in Bhutan, under the Biosafety Act 2015).', null, '[{"point": "Definition: organism whose genetic material has been altered by genetic engineering (recombinant DNA) in a way that does not occur naturally by mating/ recombination, usually adding a gene from another species (transgenic)", "marks": 3}, {"point": "Example: Bt cotton/ Bt maize (cry gene from Bacillus thuringiensis - insect resistance); Golden Rice (beta-carotene); Roundup Ready soybean (EPSPS from Agrobacterium CP4 - glyphosate tolerance); insulin-producing E. coli", "marks": 2}, {"point": "Steps: identify and isolate gene of interest (PCR/ restriction enzymes); build construct - promoter (CaMV 35S), gene, terminator, selectable marker (nptII/ hpt), ligate into vector (Ti plasmid binary vector)", "marks": 5}, {"point": "Transformation: Agrobacterium tumefaciens-mediated (T-DNA transfer, vir genes) or biolistic gene gun, electroporation/ PEG for protoplasts; into explants (calli, embryos, leaf discs)", "marks": 4}, {"point": "Selection and regeneration: antibiotic/ herbicide selection medium, tissue culture regeneration of whole plants", "marks": 3}, {"point": "Confirmation and evaluation: PCR, Southern blot (integration, copy number), RT-PCR/ Western/ ELISA (expression), bioassay; greenhouse and field trials, biosafety assessment, regulatory approval", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biotechnology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan law points (Biosafety Act 2015) and GURT facts from ADB/ FAO/ CBD pages: the Biotechnology expert should check them."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biotechnology): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Biotechnology", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-biotech2010-case1', 2, null, null, (select id from public.specialisations where code = 'biotechnology'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
There are two ways of enhancing desired traits in varieties of crops: one is through conventional plant breeding and the other is genetic engineering. The best known example of genetic engineering is the use of Bt genes in corn and other crops against the corn borer.

3. Some seed companies use biotechnology to sterilise second-generation seed. Should the Bhutan Government support this research and promote genetically modified seed which has three-fold more production than the present production, making it easy for the Ministry of Agriculture and Livestock to attain 100% food self-sufficiency within a year? Explain the consequences of this kind of technology in Bhutan. (15 marks)', 'The technology described is genetic use restriction technology (GURT), popularly called ''terminator technology'': variety-level GURT (V-GURT) makes the seed of the next generation sterile, so farmers cannot save and replant it; trait-level GURT switches a trait on only when a chemical is applied. It has never been commercialised, and the Convention on Biological Diversity has had a moratorium on its field testing and commercial use since 2000.
Should Bhutan support it? No. The Biosafety Act of Bhutan 2015 prohibits the import, use and research of GMOs that can reproduce, and Bhutan is a party to the CBD and the Cartagena Protocol on Biosafety; the national direction is organic and natural farming. Even a seed promising three times more production would not guarantee 100% self-sufficiency in a year - yields depend on water, fertiliser, labour, pests and climate as well as seed.
Consequences of adopting such seed in Bhutan:
1. Farmers could not save seed and would have to buy new seed every season, at high and rising prices, increasing costs and debt for smallholders.
2. Dependence on one or a few foreign companies for the national food supply - any delay in import, price change or trade problem would threaten food security (loss of seed sovereignty).
3. Loss of local landraces and agrobiodiversity (red rice, traditional maize) as farmers abandon them; loss of traditional knowledge and seed exchange.
4. Possible gene flow to neighbouring crops or wild relatives, and new pest or disease problems on a narrow genetic base.
5. Conflict with Bhutan''s organic image, export markets and GNH values; difficult regulation and monitoring.
Possible advantages claimed: high yields, protection of the company''s investment, and biocontainment (sterile seed prevents transgenes spreading). On balance, Bhutan should rely on improved conventional varieties, farmer-saved seed systems, irrigation, mechanisation and extension.', null, '[{"point": "Explains the technology: genetic use restriction technology (GURT, ''terminator'') - V-GURT makes second-generation seed sterile; T-GURT switches traits on/ off; not commercialised (moratorium under the CBD since 2000)", "marks": 3}, {"point": "Position with justification: should not support/ promote - contrary to Biosafety Act 2015 (reproducible GMOs prohibited), CBD/ Cartagena Protocol commitments, organic policy", "marks": 3}, {"point": "Consequences: farmers cannot save seed - must buy every season, cost and debt, dependence on foreign companies, loss of seed sovereignty; loss of landraces and agrobiodiversity; risk of gene flow (sterility to neighbours'' crops); single-variety vulnerability to new pests/ climate; seed supply risk (imports, delays) - food security worse", "marks": 6}, {"point": "Some possible benefits: higher yield, biocontainment (prevents spread of transgenes), protects company investment; but 3-fold yield claim unrealistic without inputs; better: conventional high-yield varieties, irrigation, inputs, extension", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biotechnology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan law points (Biosafety Act 2015) and GURT facts from ADB/ FAO/ CBD pages: the Biotechnology expert should check them."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biotechnology): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Biotechnology", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-biotech2010-case1', 3, null, null, (select id from public.specialisations where code = 'biotechnology'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Sochum (Potamogeton distinctus, printed ''Sorchum'') is one of the problematic weeds of rice production fields in Bhutan and is extremely difficult to control. There have been advances in biotechnology, and rice has been genetically engineered to have a herbicide-resistant gene. An international donor agency funded the research that engineered herbicide resistance in rice, but after examining the potential consequences to Japanese rice production, it refused to allow the rice to be released for Japanese rice production.
A scientist from RNR-RDC Bajo learned of the herbicide-resistant rice and requested and received seeds for commercial production. The scientist wanted the seed because using it would eliminate the chemical load on the environment and reduce production costs.

1. What are the potential harms that could occur from using herbicide-resistant rice? Who would be harmed? Explain. (10 marks)', 'Potential harms:
1. Gene flow: rice is mainly self-pollinated but crosses at low rates with neighbouring rice, weedy (red) rice and wild relatives; the herbicide-resistance gene could move into weedy rice and wild species, creating herbicide-resistant weeds that are even harder to control.
2. Herbicide-resistant weeds and more chemicals: relying on one herbicide selects resistant weeds (as with glyphosate-resistant weeds elsewhere), so farmers may end up using more and stronger herbicides - the opposite of the scientist''s aim; residues can enter soil, irrigation water, fish and food, and drift can damage nearby crops.
3. Biodiversity: native aquatic and field plants (some used as fodder or food) and the organisms depending on them may be reduced; traditional rice landraces may be contaminated or abandoned.
4. Economic and legal: contamination of non-GM and organic rice could close premium or export markets; farmers may depend on costly, patented seed and its partner herbicide; releasing reproducible GM seed is against the Biosafety Act of Bhutan 2015.
Who would be harmed: farmers (those growing the rice and their neighbours, especially organic and traditional growers), consumers (possible residues, loss of choice and trust), the environment and biodiversity, exporters and the national image of ''organic Bhutan'', and future generations who inherit resistant weeds and lost landraces.', null, '[{"point": "Gene flow of the resistance gene to weedy/ red rice and wild relatives (rice cross-pollinates with weedy rice) - herbicide-resistant ''superweeds''", "marks": 2.5}, {"point": "Herbicide-resistant weeds from repeated use of one herbicide; more herbicide use, not less; residues in soil, water, fish, food; harm to non-target plants, aquatic life, biodiversity", "marks": 2.5}, {"point": "Loss of landraces, contamination of non-GM/ organic rice, loss of markets; illegal under Biosafety Act 2015; seed cost and dependence", "marks": 2.5}, {"point": "Who: farmers (neighbours, organic growers), consumers (residues, trust), the environment and biodiversity, exporters, the country (law, image), future generations", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biotechnology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Ethics answers: any well-argued position earns marks; the Biotechnology expert should check them."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biotechnology): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Biotechnology", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-biotech2010-case2', 1, null, null, (select id from public.specialisations where code = 'biotechnology'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Sochum (Potamogeton distinctus, printed ''Sorchum'') is one of the problematic weeds of rice production fields in Bhutan and is extremely difficult to control. There have been advances in biotechnology, and rice has been genetically engineered to have a herbicide-resistant gene. An international donor agency funded the research that engineered herbicide resistance in rice, but after examining the potential consequences to Japanese rice production, it refused to allow the rice to be released for Japanese rice production.
A scientist from RNR-RDC Bajo learned of the herbicide-resistant rice and requested and received seeds for commercial production. The scientist wanted the seed because using it would eliminate the chemical load on the environment and reduce production costs.

2. What are the potential benefits that could occur from using herbicide-resistant rice? Who would benefit from using the herbicide-resistant rice? (10 marks)', 'Potential benefits:
1. Better weed control: Sochum (Potamogeton distinctus) is the most serious weed of Bhutanese rice and hard to remove by hand because its rhizomes regrow; a herbicide-resistant rice lets the farmer spray a broad-spectrum herbicide over the crop and kill the weeds without harming the rice.
2. Less labour and lower cost: hand weeding takes much labour, which is scarce in rural Bhutan because of migration; fewer weedings reduce production costs.
3. Higher yields: weeds can reduce rice yields by up to a third or more; better control raises yields, income and national food self-sufficiency, reducing rice imports.
4. Environmental claims: one or two applications of a less persistent herbicide may replace several applications of others, and herbicide use allows reduced tillage, conserving soil and moisture; timely weed control.
Who would benefit: rice farmers (less drudgery, lower cost, higher yields); consumers (more local rice, possibly lower prices); the country (less dependence on imported rice); the seed and herbicide companies who sell the technology; researchers and extension services.', null, '[{"point": "Effective control of Sochum and other weeds with one broad-spectrum herbicide applied over the crop; less hand weeding (labour shortage), lower cost", "marks": 3}, {"point": "Higher yields (weed losses up to 30-50% avoided), more food self-sufficiency, income", "marks": 2.5}, {"point": "Can allow less total chemical/ less persistent herbicides, reduced tillage (soil conservation), timely planting", "marks": 2}, {"point": "Who benefits: rice farmers (labour, cost, yield), consumers (supply, price), the nation (import substitution), seed and herbicide companies, researchers", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biotechnology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Ethics answers: any well-argued position earns marks; the Biotechnology expert should check them."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biotechnology): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Biotechnology", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-biotech2010-case2', 2, null, null, (select id from public.specialisations where code = 'biotechnology'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Sochum (Potamogeton distinctus, printed ''Sorchum'') is one of the problematic weeds of rice production fields in Bhutan and is extremely difficult to control. There have been advances in biotechnology, and rice has been genetically engineered to have a herbicide-resistant gene. An international donor agency funded the research that engineered herbicide resistance in rice, but after examining the potential consequences to Japanese rice production, it refused to allow the rice to be released for Japanese rice production.
A scientist from RNR-RDC Bajo learned of the herbicide-resistant rice and requested and received seeds for commercial production. The scientist wanted the seed because using it would eliminate the chemical load on the environment and reduce production costs.

3. If you were the international research agency executive who decided to ban its use in Japan, how would you defend your position on moral grounds? (10 marks)', 'Moral defence of the ban:
1. Precautionary principle: when an action may cause serious or irreversible harm (escape of the resistance gene into weedy and wild rice, resistant weeds), lack of full scientific certainty is not a reason to go ahead; it is right to wait until safety is shown.
2. Do no harm and stewardship: as the funder, the agency is responsible for the consequences of its technology; we owe care to the environment, biodiversity and the genetic resources of rice, and to future generations who cannot consent.
3. Respect for people''s rights and choices: rice is central to Japan''s food culture and farmers'' livelihoods; consumers there do not want GM rice, and farmers growing conventional rice could lose markets through contamination; their autonomy and economic interests deserve respect.
4. Justice and responsibility: benefits would go mostly to companies while risks fall on farmers and the public.
5. Consistency: a decision made on moral grounds must apply equally everywhere - it would be a double standard to refuse release in Japan but supply the same seed to Bhutan or other developing countries. The agency should therefore also advise caution to the RNR-RDC scientist and follow Bhutan''s biosafety law.', null, '[{"point": "Precautionary principle - uncertain, possibly irreversible harms (gene flow) justify not releasing", "marks": 2.5}, {"point": "Duty of non-maleficence/ responsibility to the environment, biodiversity and future generations; protect wild and weedy rice gene pool", "marks": 2.5}, {"point": "Respect for farmers'' and consumers'' rights and choice (non-GM/ cultural importance of rice in Japan), economic harm to growers and exporters, rule of law/ national regulation", "marks": 2.5}, {"point": "Consistency/ fairness: the same reasoning should apply to other countries - should not release in Bhutan if not safe in Japan (double standard); transparency", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biotechnology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Ethics answers: any well-argued position earns marks; the Biotechnology expert should check them."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biotechnology): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Biotechnology", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-biotech2010-case2', 3, null, null, (select id from public.specialisations where code = 'biotechnology'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Sochum (Potamogeton distinctus, printed ''Sorchum'') is one of the problematic weeds of rice production fields in Bhutan and is extremely difficult to control. There have been advances in biotechnology, and rice has been genetically engineered to have a herbicide-resistant gene. An international donor agency funded the research that engineered herbicide resistance in rice, but after examining the potential consequences to Japanese rice production, it refused to allow the rice to be released for Japanese rice production.
A scientist from RNR-RDC Bajo learned of the herbicide-resistant rice and requested and received seeds for commercial production. The scientist wanted the seed because using it would eliminate the chemical load on the environment and reduce production costs.

4. Suppose you are a member of the Sierra Club, which opposes using herbicide-resistant crops. What arguments would you use to oppose its use? (10 marks)', 'Arguments against herbicide-resistant rice:
1. Environmental risks: the resistance gene can spread to weedy and wild rice by pollen, creating ''superweeds''; repeated use of one herbicide quickly selects resistant weeds (seen with glyphosate-tolerant crops), leading to more and stronger herbicides; herbicides pollute soil and water, harm aquatic life and non-target plants, and reduce farmland biodiversity (birds, insects, amphibians in paddies).
2. Health and food safety: more herbicide residues in rice and water; uncertainty about long-term health effects of residues; consumers'' right to know and to choose non-GM food.
3. Social and economic: herbicide-resistant crops are sold as a package with the company''s herbicide under patents; farmers must buy seed every season and become dependent on companies; organic and traditional farmers face contamination and lost markets; local landraces are displaced.
4. It treats the symptom, not the cause: weeds can be managed by integrated methods - good land preparation, water management (keeping fields flooded), timely transplanting, hand and mechanical weeding, crop rotation, mulches, competitive varieties bred conventionally, and careful use of approved herbicides.
5. Legal and ethical: releasing such seed in Bhutan would break the Biosafety Act 2015 and the precautionary principle; the international agency''s own refusal in Japan shows the risks are real.', null, '[{"point": "Environmental: gene flow to weedy/ wild relatives, superweeds, herbicide-resistant weeds, increased herbicide use, pollution of water/ soil, harm to wildlife, aquatic plants, biodiversity loss", "marks": 3.5}, {"point": "Health/ food safety: herbicide residues (e.g. glyphosate debate), long-term effects not fully known, labelling and consumer right to know", "marks": 2}, {"point": "Socio-economic: corporate control of seed and herbicide packages, patents, cost to farmers, loss of farmer-saved seed and landraces, contamination of organic farms", "marks": 2.5}, {"point": "Alternatives exist: integrated weed management - water management, transplanting, hand/ mechanical weeding, crop rotation, cover crops, resistant varieties by conventional breeding; Bhutan law (Biosafety Act 2015)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biotechnology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Ethics answers: any well-argued position earns marks; the Biotechnology expert should check them."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biotechnology): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Biotechnology", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-biotech2010-case2', 4, null, null, (select id from public.specialisations where code = 'biotechnology'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Sochum (Potamogeton distinctus, printed ''Sorchum'') is one of the problematic weeds of rice production fields in Bhutan and is extremely difficult to control. There have been advances in biotechnology, and rice has been genetically engineered to have a herbicide-resistant gene. An international donor agency funded the research that engineered herbicide resistance in rice, but after examining the potential consequences to Japanese rice production, it refused to allow the rice to be released for Japanese rice production.
A scientist from RNR-RDC Bajo learned of the herbicide-resistant rice and requested and received seeds for commercial production. The scientist wanted the seed because using it would eliminate the chemical load on the environment and reduce production costs.

5. Assume that the herbicide-resistant rice can be effectively grown for a long time, but the herbicide resistance is transferred to another native plant in the community. What are the moral implications of allowing this change in the native species to occur? Explain. (10 marks)', 'Moral implications:
1. Irreversible change to nature: once the resistance gene has moved into a native species, it cannot be recalled. People would be deliberately allowing a human-made change in the genetic make-up of a wild species and the ecosystem, which many see as a violation of the integrity of nature and of our duty of stewardship.
2. Harm to others without consent: the native plant could become a herbicide-resistant weed that invades other farms, pastures or waterways; farmers, communities and ecosystems that gained nothing from the GM rice would bear the costs. Future generations would inherit the problem - an issue of intergenerational justice.
3. Unfair distribution of benefits and risks: a few rice growers (and the company) gain, while society and the environment carry the risks.
4. Responsibility and liability: it must be clear who is responsible - the scientist, the institute, the donor, the company or the government - and who pays to control the problem (''polluter pays''); allowing release without monitoring and remedies would be irresponsible.
5. Precaution and respect for life: the precautionary principle, Bhutan''s constitutional duty to conserve the environment, Buddhist values of respect for all life and GNH, and legal obligations under the Biosafety Act 2015 and the Cartagena Protocol all argue against allowing such a change; if there is a real risk of gene transfer, the crop should not be released or should be strictly contained.', null, '[{"point": "Irreversible human-caused change to a native species/ ecosystem without consent - interferes with nature, integrity of species", "marks": 2.5}, {"point": "Harm to others: the native plant may become an invasive herbicide-resistant weed, affecting other farmers, ecosystems, future generations - intergenerational justice", "marks": 2.5}, {"point": "Responsibility and liability: who is accountable (scientist, agency, government, company)? polluter pays; duty of care and monitoring", "marks": 2.5}, {"point": "Weighing benefits to rice growers vs costs to others; precautionary principle; respect for biodiversity and Bhutanese values (GNH, Buddhist respect for life), legal obligations (Biosafety Act, Cartagena Protocol)", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biotechnology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Ethics answers: any well-argued position earns marks; the Biotechnology expert should check them."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biotechnology): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Biotechnology", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-biotech2010-case2', 5, null, null, (select id from public.specialisations where code = 'biotechnology'), null)
  returning id
)
insert into me_q select 'C2Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C2Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Transfer of bacterial genes from one bacterium to another carried inside a bacteriophage particle is called', null, 'In transduction a phage packages host DNA and carries it to a new bacterium; transformation is uptake of free DNA, conjugation is transfer through cell contact (plasmid, pilus), and transposition is movement of a transposon within a genome.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biotechnology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biotechnology): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biotechnology'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Transposition', false, 1), ('B', 'Transduction', true, 2), ('C', 'Conjugation', false, 3), ('D', 'Transformation', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
commit;

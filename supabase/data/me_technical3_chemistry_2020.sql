-- ME Paper III (Technical, Chemistry): BCSE 2020, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'chemistry', 'Chemistry' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'chemistry') is null then raise exception 'unknown specialisation chemistry'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'According to IUPAC rules, the name of the molecule shown below is', null, 'C₆H₅-CO-O-CH₂CH₂CH₃: the acid part is benzoic acid and the alkyl group on oxygen is propyl - propyl benzoate.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Chemistry", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'chemistry'), '/papers/me/tech3-chem-2020-ester.png')
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Benzyl propanoate.', false, 1), ('B', 'Propyl benzoate.', true, 2), ('C', 'Phenyl propanoate.', false, 3), ('D', 'Phenyl butanoate.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is TRUE of the cell shown below?', null, 'Electrons flow from M to N in the wire, so M is the anode and is oxidised (M → M²⁺ + 2e⁻); N²⁺ ions are reduced at N.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Chemistry", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'chemistry'), '/papers/me/tech3-chem-2020-cell.png')
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'M²⁺ ions are being reduced', false, 1), ('B', 'N²⁺ ions are being oxidised', false, 2), ('C', 'Metal N is a reducing agent', false, 3), ('D', 'Metal M is being oxidised', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a DNA double helix, guanine and cytosine are paired together by', null, 'G and C are held together by three hydrogen bonds.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Chemistry", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Peptide bond.', false, 1), ('B', 'Hyperconjugation bond.', false, 2), ('C', 'Hydrogen bond.', true, 3), ('D', 'Covalent bond.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'From the following ions, which has the smallest radius?', null, 'K⁺, Ca²⁺ and Sc³⁺ are isoelectronic (18 electrons); Sc³⁺ has the highest nuclear charge, so it is smallest. Rb⁺ is larger than K⁺.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Chemistry", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'K⁺', false, 1), ('B', 'Rb⁺', false, 2), ('C', 'Sc³⁺', true, 3), ('D', 'Ca²⁺', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is/are TRUE about a binary liquid mixture that obeys Raoult''s law?
I. The partial pressure of each component at equilibrium is proportional to its mole fraction in the liquid mixture.
II. Volume of mixture is equal to the sum of the volumes of each component before mixing.
III. Intermolecular interactions in the mixture are identical to the intermolecular interactions in the pure components.', null, 'A mixture obeying Raoult''s law is ideal: partial pressure ∝ mole fraction, no volume change on mixing, and like/unlike interactions are the same.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Chemistry", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'I, II & III', true, 1), ('B', 'I & III only', false, 2), ('C', 'II & III only', false, 3), ('D', 'I only', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Elements with partially filled 4f and 5f orbitals include the following EXCEPT', null, 'Cu has 3d¹⁰4s¹ - no f electrons. Gd and Eu (4f) and Cm (5f) have partly filled f orbitals.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Chemistry", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Cm', false, 1), ('B', 'Gd', false, 2), ('C', 'Eu', false, 3), ('D', 'Cu', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In the compound shown below (CH₃-CH=CH-CH(CH₃)-CH₃, carbons numbered 1 to 5), which hydrogen is most easily abstracted during a free radical bromination reaction?', null, 'H on C4 is both tertiary and allylic, so its radical is the most stable and it is abstracted most easily.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Chemistry", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'chemistry'), '/papers/me/tech3-chem-2020-bromination.png')
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1 & 5', false, 1), ('B', '4', true, 2), ('C', '3', false, 3), ('D', '2', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Infrared (IR) spectroscopy is useful in determining certain aspects of certain structure of organic molecules because', null, 'Functional groups absorb at characteristic IR frequencies, which identifies them.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Chemistry", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'each element absorbs IR at a characteristic region.', false, 1), ('B', 'IR Peak intensities are related to molecular mass.', false, 2), ('C', 'most organic functional groups absorb in the characteristic regions of IR Spectrum.', true, 3), ('D', 'all molecular bonds absorb IR radiations.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The rate, r, of a zero order chemical reaction A → B can be expressed as which of the following?', null, 'For a zero order reaction the rate is independent of concentration: r = k.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Chemistry", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'r = k[A]¹', false, 1), ('B', 'r = k[B]¹', false, 2), ('C', 'r = k', true, 3), ('D', 'r = k ln[A]', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following are the major products of the reaction shown below (methoxybenzene, C₆H₅OCH₃, heated with HI)?', null, 'HI cleaves the alkyl-oxygen bond of an aryl methyl ether: C₆H₅OCH₃ + HI → C₆H₅OH + CH₃I (the phenyl-O bond is not broken).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Chemistry", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'chemistry'), '/papers/me/tech3-chem-2020-anisole-hi.png')
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Phenol + CH₃I', true, 1), ('B', 'Benzene + CH₃I', false, 2), ('C', 'Phenol + CH₄', false, 3), ('D', 'Benzene + CH₃OH', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Considering a 0.1M solution of each of the following, which solution will have the lowest pH?', null, 'Na₂CO₃ and Na₃PO₄ are basic, NaCl is neutral, CH₃COOH is acidic - lowest pH.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Chemistry", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Na₃PO₄', false, 1), ('B', 'CH₃COOH', true, 2), ('C', 'NaCl', false, 3), ('D', 'Na₂CO₃', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In which of the following are the molecules shown below (1 phenol, 2 toluene, 3 methyl benzoate, 4 benzene) listed in the order of increasing reactivity towards electrophilic aromatic substitution?', null, '-COOCH₃ deactivates (3), benzene (4) is the reference, -CH₃ activates (2) and -OH strongly activates (1): 3 < 4 < 2 < 1.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Chemistry", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'chemistry'), '/papers/me/tech3-chem-2020-eas-order.png')
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1<2<4<3', false, 1), ('B', '3<4<2<1', true, 2), ('C', '2<4<1<3', false, 3), ('D', '4<3<1<2', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Cobalt-60 is used in the radiation therapy of cancer and can be produced by the bombardment of Cobalt-59 with which of the following?', null, '⁵⁹Co + n → ⁶⁰Co (neutron capture in a reactor).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Chemistry", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Neutrons', true, 1), ('B', 'Beta particles', false, 2), ('C', 'Alpha particles', false, 3), ('D', 'Gamma particles', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'For EDTA titrations, the analyte solution and titrant solutions are both buffered at the same pH for which of the following reasons?
I. The conditional formation constant is affected by pH.
II. The fraction of EDTA in the fully deprotonated form Y⁴⁻ varies with pH.
III. When EDTA reacts to form a metal complex, H⁺ is a product in most cases.', null, 'All three: K′ depends on pH, the fraction of Y⁴⁻ depends on pH, and complex formation releases H⁺, so a buffer is needed.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Chemistry", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'I & III only', false, 1), ('B', 'II & III only', false, 2), ('C', 'I, II & III', true, 3), ('D', 'I & II only', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following best depicts the initial nucleophilic addition step in the acid-catalysed hydrolysis of acetonitrile (CH₃CN + H₂O, H⁺, heat → CH₃CO₂H)? See the structures a) to d).', null, 'In acid the nitrile N is first protonated; water (neutral, not OH⁻) then attacks the nitrile carbon while the C≡N π electrons move onto N⁺ - structure a).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Chemistry", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'chemistry'), '/papers/me/tech3-chem-2020-nitrile-hydrolysis.png')
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Structure c)', false, 1), ('B', 'Structure a)', true, 2), ('C', 'Structure b)', false, 3), ('D', 'Structure d)', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'From the following compounds, which is LEAST likely to behave as a Lewis acid?', null, 'SCl₂ has lone pairs on S and a filled octet - least Lewis acidic; Mg, Be and Zn chlorides are electron-pair acceptors.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Chemistry", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'SCl₂', true, 1), ('B', 'ZnCl₂', false, 2), ('C', 'MgCl₂', false, 3), ('D', 'BeCl₂', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The compound shown below is XYZ, a drug used in the treatment of Acquired Immunodeficiency Syndrome (AIDS). What is the total number of stereoisomers for this compound?', null, 'Zidovudine (AZT) has three stereocentres (C1′, C3′, C4′ of the sugar ring): 2³ = 8 stereoisomers.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Chemistry", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'chemistry'), '/papers/me/tech3-chem-2020-azt.png')
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '10', false, 1), ('B', '6', false, 2), ('C', '4', false, 3), ('D', '8', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The compound shown below is', null, 'Three amino acid residues (Ser, Ala, Leu) joined by two peptide bonds: a tripeptide.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Chemistry", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'chemistry'), '/papers/me/tech3-chem-2020-tripeptide.png')
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Tripeptide', true, 1), ('B', 'Triglyceride', false, 2), ('C', 'Trisaccharide', false, 3), ('D', 'Trinucleotide', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'An intern performs redox titrations and obtains a mean result of 0.110M for five titrations with a standard deviation of 0.001M. If the actual concentration of titrated solution is 0.100M, which of the following is TRUE?', null, 'Small standard deviation (precise) but the mean is 10% from the true value (not accurate).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Chemistry", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Accurate but not precise.', false, 1), ('B', 'Not accurate and not precise.', false, 2), ('C', 'None of above.', false, 3), ('D', 'Precise but not accurate.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following statements about the lanthanide element is NOT TRUE?', null, 'Atomic radii of the lanthanides DEcrease across the series (lanthanide contraction).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Chemistry", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Lanthanide complexes often have high coordination number.', false, 1), ('B', 'All of the above.', false, 2), ('C', 'The atomic radii of lanthanide elements increase across the period.', true, 3), ('D', 'The most common oxidation state of lanthanide element is +3', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following are the propagation steps in the free radical chlorination of methane, CH₄ + Cl₂ → (light) CH₃Cl + HCl?
I. Cl₂ → (light) 2 Cl•
II. CH₄ + Cl• → CH₃• + HCl
III. CH₃• + Cl₂ → CH₃Cl + Cl•
IV. 2 CH₃• → CH₃CH₃', null, 'II and III each consume one radical and form another - propagation; I is initiation, IV is termination.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Chemistry", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'I & II', false, 1), ('B', 'I & III', false, 2), ('C', 'III & IV', false, 3), ('D', 'II & III', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is the primary standard for use in standardization of bases?', null, 'Potassium hydrogen phthalate is the usual primary standard for bases (NaOH).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Chemistry", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Potassium hydrogen phthalate', true, 1), ('B', 'Nitric acid', false, 2), ('C', 'Ammonium hydrogen sulphate', false, 3), ('D', 'Sulphuric acid', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following:

a) Define electronegativity? What is its trend for the period and group in a periodic table? (1.5 marks)', 'a) Electronegativity is the tendency of an atom in a covalent bond to attract the shared pair of electrons towards itself (Pauling scale; F = 4.0 is highest). Across a period it increases from left to right (nuclear charge increases, radius decreases); down a group it decreases (atoms are larger and outer electrons are more shielded).', null, '[{"point": "Tendency of an atom in a covalent bond to attract the shared electron pair to itself; increases across a period (left to right), decreases down a group (F highest)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Chemistry", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-chem2020-s1', 1, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'S1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following:

b) What are nanomaterials and its importance? What is the key difference between nanosciences and nanotechnology? (1.5 marks)', 'b) Nanomaterials are materials with at least one dimension in the range of about 1-100 nm (e.g. nanoparticles, nanotubes, quantum dots, graphene). Their very large surface area and size-dependent optical, electrical, magnetic and catalytic properties make them important in drug delivery and diagnostics, electronics, catalysts, solar cells and batteries, sensors, coatings and water purification. Nanoscience is the study of the phenomena and properties of matter at the nanoscale; nanotechnology is the design, production and application of materials, devices and systems that use those properties.', null, '[{"point": "Materials with at least one dimension about 1-100 nm; high surface area and size-dependent properties - uses in medicine, electronics, catalysis, energy, water treatment; nanoscience = study of phenomena at the nanoscale, nanotechnology = design and application/ manufacture of devices and products using them", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Chemistry", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-chem2020-s1', 2, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'S1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following:

c) What is Grignard reagent? How is it prepared? Write two applications and examples. (2 marks)', 'c) A Grignard reagent is an organomagnesium halide, RMgX (R = alkyl or aryl, X = Cl, Br, I). It is prepared by reacting an alkyl or aryl halide with magnesium turnings in dry (anhydrous) diethyl ether or THF: CH₃Br + Mg → CH₃MgBr; moisture must be excluded because water destroys it. Applications: (1) making alcohols from carbonyl compounds - with methanal a primary alcohol (CH₃MgBr + HCHO, then H₃O⁺ → CH₃CH₂OH), with other aldehydes secondary and with ketones tertiary alcohols; (2) making carboxylic acids with CO₂ (CH₃MgBr + CO₂, then H₃O⁺ → CH₃COOH); also alkanes with water (CH₃MgBr + H₂O → CH₄).', null, '[{"point": "RMgX (alkyl/ aryl magnesium halide); prepared from R-X + Mg turnings in dry ether (anhydrous); two applications with examples, e.g. aldehyde/ ketone → alcohols (CH₃MgBr + HCHO → ethanol after hydrolysis), CO₂ → carboxylic acid (CH₃MgBr + CO₂ → CH₃COOH)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Chemistry", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-chem2020-s1', 3, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'S1c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S1c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following:

a) What do you understand by hardness in water? What are the types and differences between two types? Which ions are responsible for the cause of these hardness? (2.5 marks)', 'a) Hardness is the property of water that prevents it from forming lather with soap (it forms scum) and causes scale; it is due mainly to dissolved calcium and magnesium salts. Temporary (carbonate) hardness is caused by calcium and magnesium hydrogen carbonates; it is removed by boiling, which precipitates CaCO₃: Ca(HCO₃)₂ → CaCO₃ + H₂O + CO₂. Permanent (non-carbonate) hardness is caused by chlorides and sulphates of calcium and magnesium; it is not removed by boiling and needs washing soda, lime-soda or ion exchange. The ions responsible are Ca²⁺ and Mg²⁺ (with minor contributions from Fe²⁺, Mn²⁺, Sr²⁺).', null, '[{"point": "Hardness: property of water that prevents lather with soap (forms scum) due to dissolved Ca²⁺ and Mg²⁺ salts; temporary (carbonate) hardness - bicarbonates of Ca/Mg, removed by boiling; permanent (non-carbonate) - chlorides/ sulphates of Ca/Mg, not removed by boiling (needs ion exchange, washing soda); ions Ca²⁺ and Mg²⁺ (also Fe²⁺, Mn²⁺ minor)", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Chemistry", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-chem2020-s2', 1, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'S2a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S2a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following:

b) Which titration is used for the determination of hardness in water? What is the indicator used? During this titration, which color is discharged at the end point? Why? (2.5 marks)', 'b) Hardness is determined by complexometric titration with standard EDTA (disodium salt) at pH about 10 (ammonia-ammonium chloride buffer), using Eriochrome Black T (EBT) as indicator. At the start EBT forms a wine-red complex with Mg²⁺/Ca²⁺. EDTA forms more stable complexes with these ions, so as it is added it first binds the free ions and at the end point removes the metal from the metal-EBT complex; the wine-red colour is discharged and the blue colour of the free indicator appears.', null, '[{"point": "Complexometric EDTA titration at pH 10 (NH₃/NH₄Cl buffer); indicator Eriochrome Black T; wine red colour is discharged and blue appears at the end point because EDTA takes the metal ions from the weaker metal-EBT complex (wine red), releasing the free blue indicator", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Chemistry", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-chem2020-s2', 2, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'S2b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S2b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following:

a) What is the difference between enantiomers and diastereomers? Give structural examples of each. (2.5 marks)', 'a) Enantiomers are stereoisomers that are non-superimposable mirror images of each other (they differ at every stereocentre). They have identical physical and chemical properties except that they rotate plane-polarised light by equal amounts in opposite directions and react differently with other chiral substances. Example: (R)- and (S)-lactic acid, CH₃-C*H(OH)-COOH, drawn as mirror images about the chiral carbon. Diastereomers are stereoisomers that are not mirror images (they differ at some but not all stereocentres, or are cis/trans isomers); they have different physical properties (melting point, solubility). Examples: cis- and trans-but-2-ene; D-erythrose and D-threose (two stereocentres, only one differing).', null, '[{"point": "Enantiomers: stereoisomers that are non-superimposable mirror images, same physical properties except rotation of plane-polarised light (equal and opposite), e.g. (R)- and (S)-lactic acid/ alanine; diastereomers: stereoisomers that are not mirror images, different physical properties, e.g. cis- and trans-but-2-ene, D-erythrose and D-threose; structures drawn", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Chemistry", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-chem2020-s3', 1, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'S3a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S3a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following:

b) What is an invert sugar? (1 mark)', 'b) Invert sugar is the equimolar mixture of glucose and fructose formed when sucrose is hydrolysed by acid or the enzyme invertase. Sucrose is dextrorotatory (+66.5°) but the mixture is laevorotatory (about -20°) because fructose (-92°) rotates more strongly than glucose (+52.7°); the sign of rotation is ''inverted''.', null, '[{"point": "Equimolar mixture of glucose and fructose from hydrolysis of sucrose (acid or invertase); rotation changes (inverts) from dextro (+66.5°) to laevo (about -20°)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Chemistry", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-chem2020-s3', 2, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'S3b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S3b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following:

c) How many lattice points are there in a unit cell in each of the following lattices: I. Face centered cubic, II. Face centered tetragonal, III. Body centered? (1.5 marks)', 'c) I. Face-centred cubic: 8 corners x 1/8 + 6 faces x 1/2 = 4 lattice points. II. Face-centred tetragonal: also 8 x 1/8 + 6 x 1/2 = 4 (it is equivalent to a smaller body-centred tetragonal lattice). III. Body-centred: 8 x 1/8 + 1 = 2 lattice points.', null, '[{"point": "I. 4 (8 x 1/8 + 6 x 1/2); II. 4; III. 2 (8 x 1/8 + 1) - 0.5 each", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Chemistry", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-chem2020-s3', 3, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'S3c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S3c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S3c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following:

a) How will you prepare 0.1N H₂SO₄ in 250mL? The purity of the acid is 95% and its density is 1.83g/cm³. What will be the volume required if you prepare the same concentration in molarity? (3.5 marks)', 'a) Molar mass of H₂SO₄ = 98 g/mol; it is diprotic, so equivalent mass = 98/2 = 49 g/eq.
Equivalents needed = N x V = 0.1 x 0.250 L = 0.025 eq; mass of pure H₂SO₄ = 0.025 x 49 = 1.225 g.
The concentrated acid contains 1.83 g/mL x 0.95 = 1.7385 g of H₂SO₄ per mL (molarity = 1738.5/98 ≈ 17.7 M, normality ≈ 35.5 N).
Volume of concentrated acid = 1.225 / 1.7385 ≈ 0.70 mL (check: 0.1 x 250 / 35.5 ≈ 0.70 mL).
Procedure: put about 150 mL of distilled water in a 250 mL volumetric flask, add 0.70 mL of concentrated acid slowly with a graduated pipette (always acid to water), swirl, cool to room temperature, make up to the mark and mix; standardise against a primary standard such as anhydrous Na₂CO₃.
For 0.1 M: moles = 0.1 x 0.250 = 0.025 mol; mass = 0.025 x 98 = 2.45 g; volume = 2.45 / 1.7385 ≈ 1.41 mL (twice the volume for 0.1 N, because 0.1 M H₂SO₄ = 0.2 N).', null, '[{"point": "Equivalent mass H₂SO₄ = 98/2 = 49; equivalents = 0.1 x 0.250 = 0.025 eq → 1.225 g pure acid; concentrated acid contains 1.83 x 0.95 = 1.7385 g/mL (17.7 M, 35.5 N); volume = 1.225/1.7385 ≈ 0.70 mL, add slowly to about 150 mL water in a 250 mL volumetric flask, cool, make up to the mark; 0.1 M needs 0.025 mol = 2.45 g → ≈ 1.41 mL", "marks": 3.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3.5,
    378, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Chemistry", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-chem2020-s4', 1, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'S4a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S4a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.0, 1 from me_q where key = 'S4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S4a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following:

b) How will you prepare 0.5 Normal solution from the prepared solution (0.1N)? (1.5 marks)', 'b) Dilution only lowers concentration, so a 0.5 N solution cannot be prepared by diluting the 0.1 N solution. A 0.5 N solution (250 mL) must be prepared from the concentrated acid: 0.5 x 0.250 = 0.125 eq x 49 = 6.125 g → 6.125 / 1.7385 ≈ 3.52 mL made up to 250 mL. If the intended solution is 0.05 N, use N₁V₁ = N₂V₂: V₁ = 0.05 x 250 / 0.1 = 125 mL of the 0.1 N acid, made up to 250 mL with distilled water.', null, '[{"point": "A 0.5 N solution cannot be made by diluting 0.1 N (dilution only lowers concentration); prepare it from the concentrated acid (0.125 eq = 6.125 g → ≈ 3.52 mL made up to 250 mL) - or, if 0.05 N was meant, N₁V₁ = N₂V₂: 125 mL of 0.1 N made up to 250 mL", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Chemistry", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-chem2020-s4', 2, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'S4b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S4b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S4b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I: Chromatography
Chromatography is a non-destructive technique for separating complex mixtures into their individual fractions or components: the components to be separated are distributed between a mobile and a stationary phase, facilitating the separation. In ancient times these techniques were used to separate components into coloured bands, but now, besides structures with embedded chromophores, other complex structures can be separated using chromatographic techniques.

1. What is the principle of chromatography? What are mobile phases and stationary phases? (5 marks)', 'Principle: the components of a mixture are distributed differently between two phases - a stationary phase and a mobile phase - because of differences in adsorption, partition (solubility), ion exchange, size or affinity. Components that interact more strongly with the stationary phase move more slowly, while those that prefer the mobile phase move faster, so they separate into bands or peaks (characterised by Rf values or retention times). The mobile phase is the fluid (a liquid solvent or a carrier gas) that moves through the system and carries the sample. The stationary phase is the fixed phase - a solid adsorbent (silica, alumina) or a liquid held on a solid support, paper or column wall - that retains the components to different extents.', null, '[{"point": "Principle: differential distribution (partition/ adsorption/ ion exchange/ size) of components between a stationary and a moving phase, so they move at different rates and separate", "marks": 3}, {"point": "Mobile phase: fluid (liquid or gas) that carries the sample through; stationary phase: fixed solid or liquid coated on a support/ column/ paper/ plate that retains components", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Chemistry", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-chem2020-case1', 1, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I: Chromatography
Chromatography is a non-destructive technique for separating complex mixtures into their individual fractions or components: the components to be separated are distributed between a mobile and a stationary phase, facilitating the separation. In ancient times these techniques were used to separate components into coloured bands, but now, besides structures with embedded chromophores, other complex structures can be separated using chromatographic techniques.

2. Classify in general the chromatographic techniques and explain the principles of liquid chromatography. (15 marks)', 'Classification: (1) by the mobile phase - liquid chromatography (LC), gas chromatography (GC), supercritical fluid chromatography (SFC); (2) by the separation mechanism - adsorption (solid stationary phase, e.g. silica), partition (liquid stationary phase on a support), ion-exchange (charged resin), size-exclusion/gel permeation (porous gel separating by molecular size) and affinity chromatography (specific biological binding); (3) by the physical arrangement - column chromatography (classical gravity column, HPLC, UPLC) and planar chromatography (paper chromatography, thin-layer chromatography). Principle of liquid chromatography: a liquid mobile phase flows through a bed of stationary phase packed in a column (or spread on a plate). The sample is applied at the top or injected; as the solvent flows, each component repeatedly distributes between the two phases according to its affinity - by adsorption, partition, ion exchange or size. Components with a weaker interaction with the stationary phase are eluted first and those with stronger interaction later, so they leave the column at different retention times. In classical column chromatography the solvent flows by gravity and fractions are collected; in HPLC the mobile phase is pumped at high pressure through small particles for fast, high-resolution separation. Elution may be isocratic (constant composition) or gradient. The separated components are detected (UV, refractive index, fluorescence) and identified by retention time and quantified by peak area.', null, '[{"point": "Classification by physical state of mobile phase: liquid (LC), gas (GC), supercritical fluid (SFC)", "marks": 3}, {"point": "By mechanism: adsorption, partition, ion exchange, size exclusion (gel permeation), affinity", "marks": 3}, {"point": "By technique/ bed: column, planar - paper (PC), thin layer (TLC); HPLC/ UPLC", "marks": 3}, {"point": "LC principle: liquid mobile phase passes through a column/ bed of stationary phase; separation by adsorption/ partition/ ion exchange/ size; gravity or pumped; elution order by polarity/ affinity; detection and collection of fractions; retention time and resolution", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Chemistry", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-chem2020-case1', 2, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I: Chromatography
Chromatography is a non-destructive technique for separating complex mixtures into their individual fractions or components: the components to be separated are distributed between a mobile and a stationary phase, facilitating the separation. In ancient times these techniques were used to separate components into coloured bands, but now, besides structures with embedded chromophores, other complex structures can be separated using chromatographic techniques.

3. What is the principle of HPLC? Pictorially represent each component sequentially explaining how concentration of components is determined. (15 marks)', 'Principle: HPLC is column liquid chromatography in which the liquid mobile phase is pumped at high pressure (up to about 400 bar or more) through a column packed with very small particles (about 3-5 µm), giving fast and highly efficient separation. Components separate by partition or adsorption between the mobile phase and the stationary phase - most often reverse phase (non-polar C18 silica with a polar water-methanol/acetonitrile mobile phase). Components (drawn as a sequential block diagram): 1. Solvent reservoirs with filters; 2. degasser (removes dissolved air); 3. high-pressure pump (with gradient mixing valve) giving a constant, pulse-free flow; 4. injector (manual loop or autosampler) introducing a precise sample volume; 5. guard column; 6. analytical column in a column oven; 7. detector - UV-Vis or photodiode-array, fluorescence, refractive index or mass spectrometer; 8. data system that records the chromatogram (signal against time); 9. waste/fraction collector. Determining concentration: each component gives a peak at its retention time (identification). The detector signal, and so the peak area (or height), is proportional to the amount of the component. A series of standard solutions of known concentration is injected and a calibration curve of peak area against concentration is drawn (external standard method); the sample''s peak area is read from the curve, and dilution factors are applied. An internal standard can be added to correct for injection and preparation variations.', null, '[{"point": "Principle: high-pressure liquid mobile phase through column packed with small particles (3-5 µm); components separated by partition/ adsorption (mostly reverse phase C18); high resolution, speed", "marks": 4}, {"point": "Diagram in sequence: solvent reservoir → degasser → high-pressure pump (gradient mixer) → injector/ autosampler → (guard column) → analytical column (in oven) → detector (UV-Vis/ PDA, fluorescence, RI, MS) → data system/ chromatogram, waste", "marks": 6}, {"point": "Quantification: detector response proportional to concentration; chromatogram peak area/ height; calibration curve with standards (external standard) or internal standard; identify by retention time; calculate unknown concentration", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Chemistry", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-chem2020-case1', 3, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I: Chromatography
Chromatography is a non-destructive technique for separating complex mixtures into their individual fractions or components: the components to be separated are distributed between a mobile and a stationary phase, facilitating the separation. In ancient times these techniques were used to separate components into coloured bands, but now, besides structures with embedded chromophores, other complex structures can be separated using chromatographic techniques.

4. What is the difference between Normal phase and Reverse phase Chromatography? (10 marks)', 'Normal phase chromatography uses a polar stationary phase (bare silica, alumina, or amino/cyano/diol bonded silica) and a non-polar or weakly polar mobile phase (hexane, heptane, chloroform, ethyl acetate). Polar components interact more strongly with the stationary phase and elute later; non-polar components elute first; increasing the polarity of the mobile phase shortens retention. It is useful for separating isomers, lipids, and compounds that are not soluble in or are unstable in water. Reverse phase chromatography uses a non-polar stationary phase (silica bonded with C18 or C8 chains) and a polar mobile phase (water or buffer mixed with methanol or acetonitrile). Non-polar (hydrophobic) components are retained longer and polar components elute first; increasing the organic solvent content shortens retention. Reverse phase is the most widely used HPLC mode because it is reproducible, works with aqueous samples and suits most drugs, food contaminants (e.g. aflatoxins) and biomolecules.', null, '[{"point": "Normal phase: polar stationary phase (silica, alumina, amino/ cyano), non-polar mobile phase (hexane, chloroform); polar compounds retained longer, non-polar elute first; increasing mobile-phase polarity decreases retention", "marks": 4}, {"point": "Reverse phase: non-polar stationary phase (C18/ C8 bonded silica), polar mobile phase (water with methanol/ acetonitrile); non-polar compounds retained longer, polar elute first; increasing organic solvent decreases retention", "marks": 4}, {"point": "Uses/ comparison: RP most common (reproducible, aqueous samples, drugs, aflatoxins); NP for isomers, lipids, water-sensitive compounds; equilibration, cost", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Chemistry", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-chem2020-case1', 4, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I: Chromatography
Chromatography is a non-destructive technique for separating complex mixtures into their individual fractions or components: the components to be separated are distributed between a mobile and a stationary phase, facilitating the separation. In ancient times these techniques were used to separate components into coloured bands, but now, besides structures with embedded chromophores, other complex structures can be separated using chromatographic techniques.

5. How will you prepare 10, 20, 30, 40 and 50 ppm of aflatoxin standard in 250mL methanol by sequential dilution of stock solution? (5 marks)', 'The stock concentration is not given, so assume a 1000 ppm (1000 µg/mL) aflatoxin stock in methanol and use C₁V₁ = C₂V₂, with each standard made up to 250 mL in a volumetric flask with methanol.
50 ppm: V = 50 x 250 / 1000 = 12.5 mL of stock → 250 mL.
40 ppm (from 50 ppm): V = 40 x 250 / 50 = 200 mL → 250 mL.
30 ppm (from 40 ppm): V = 30 x 250 / 40 = 187.5 mL → 250 mL.
20 ppm (from 30 ppm): V = 20 x 250 / 30 = 166.7 mL → 250 mL.
10 ppm (from 20 ppm): V = 10 x 250 / 20 = 125 mL → 250 mL.
Each step uses less than the 250 mL made before, so the series works. Use calibrated volumetric glassware and HPLC-grade methanol, mix each flask well, label and store in amber bottles in the cold and dark. Aflatoxins are highly toxic and carcinogenic: work in a fume hood with gloves and decontaminate glassware and spills with sodium hypochlorite.', null, '[{"point": "Use C₁V₁ = C₂V₂ with a stated stock concentration (e.g. 1000 ppm = 1000 µg/mL); 50 ppm: 12.5 mL stock made up to 250 mL with methanol", "marks": 2}, {"point": "Sequential dilution: 40 ppm = 200 mL of 50 ppm → 250 mL; 30 ppm = 187.5 mL of 40 ppm → 250 mL; 20 ppm = 166.7 mL of 30 ppm → 250 mL; 10 ppm = 125 mL of 20 ppm → 250 mL (or equivalent correct scheme)", "marks": 2}, {"point": "Good practice: volumetric flasks and pipettes, HPLC-grade methanol, mix well, label, store cold and dark (amber), safety - aflatoxins are carcinogenic (gloves, fume hood, decontaminate with hypochlorite)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Chemistry", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-chem2020-case1', 5, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'C1Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C1Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II: Distillation
Distillation is a method for separating mixtures based on differences in the conditions required to change the phase of components of the mixture. The liquid is heated to force components, which have different boiling points, into the gas phase. The gas is then condensed back into liquid form and further treated for the purification process.

1. What is the principle of distillation? How distillation is applied to separate compounds from complex mixtures. Explain with a diagram. (7 marks)', 'Principle: the components of a liquid mixture have different volatilities (boiling points). When the mixture is heated, the vapour formed is richer in the more volatile component (Raoult''s and Dalton''s laws); this vapour is condensed in a condenser and collected as the distillate, leaving the less volatile components behind. Application to complex mixtures: simple distillation separates liquids with very different boiling points (more than about 25 °C) or a liquid from dissolved solids; fractional distillation uses a fractionating column (with many vaporisation-condensation cycles, theoretical plates) to separate liquids with close boiling points - e.g. crude oil into gas, petrol, kerosene, diesel; ethanol from fermented mash; vacuum distillation lowers boiling points for high-boiling or heat-sensitive compounds; steam distillation isolates essential oils. Fractions are collected over set temperature ranges. Diagram: heat source (heating mantle) → round-bottom distillation flask with boiling chips → (fractionating column) → still head with thermometer bulb at the level of the side arm → Liebig condenser (cooling water in at the bottom, out at the top) → receiver flask.', null, '[{"point": "Principle: components have different volatilities/ boiling points; heating produces vapour richer in the more volatile component (Raoult''s law), which is condensed and collected", "marks": 3}, {"point": "Application: simple distillation (large b.p. difference), fractional distillation with fractionating column for close boiling points (crude oil, alcohol), vacuum and steam distillation for high-boiling/ heat-sensitive compounds; fractions collected by temperature", "marks": 2}, {"point": "Labelled diagram: heat source, distillation flask, thermometer at side-arm, (fractionating column), condenser with water in at bottom/ out at top, receiver", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 7,
    756, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Chemistry", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-chem2020-case2', 1, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 4.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II: Distillation
Distillation is a method for separating mixtures based on differences in the conditions required to change the phase of components of the mixture. The liquid is heated to force components, which have different boiling points, into the gas phase. The gas is then condensed back into liquid form and further treated for the purification process.

2. Define boiling point of a liquid? Under what condition will a liquid boil? (5 marks)', 'The boiling point of a liquid is the temperature at which its vapour pressure becomes equal to the external pressure on its surface; the normal boiling point is measured at 1 atm (101.3 kPa), e.g. water 100 °C. A liquid boils when it is heated until its vapour pressure equals the surrounding pressure: vapour bubbles can then form throughout the body of the liquid and the temperature stays constant while heat supplies the latent heat of vaporisation. If the external pressure is lower (high altitude, such as in Bhutan''s mountains, or under vacuum) the liquid boils at a lower temperature; in a pressure cooker the boiling point is raised.', null, '[{"point": "Boiling point: temperature at which the vapour pressure of the liquid equals the external (atmospheric) pressure; normal b.p. at 1 atm (101.3 kPa)", "marks": 3}, {"point": "A liquid boils when its vapour pressure equals the surrounding pressure - bubbles of vapour form throughout the liquid; lower pressure (high altitude/ vacuum) lowers b.p., higher pressure raises it", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Chemistry", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-chem2020-case2', 2, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II: Distillation
Distillation is a method for separating mixtures based on differences in the conditions required to change the phase of components of the mixture. The liquid is heated to force components, which have different boiling points, into the gas phase. The gas is then condensed back into liquid form and further treated for the purification process.

3. Why is it impossible to completely purify a mixture by a distillation? (5 marks)', 'At any temperature every component of a liquid mixture has a vapour pressure (Raoult''s law), so the vapour above the mixture always contains some of each component - it is only richer in the more volatile one. Each vaporisation-condensation step therefore enriches rather than completely separates, and an infinite number of theoretical plates would be needed for 100% purity. In addition, many mixtures form azeotropes (constant-boiling mixtures), e.g. ethanol and water at about 95.6% ethanol, whose vapour has the same composition as the liquid, so distillation cannot separate them further; droplet entrainment and hold-up in the column also carry impurities.', null, '[{"point": "Every component has a vapour pressure, so the vapour always contains some of each component (Raoult''s/ Dalton''s laws) - each step only enriches", "marks": 3}, {"point": "Azeotropes (e.g. 95.6% ethanol-water) boil at constant composition and cannot be separated further; also entrainment, column hold-up, close boiling points", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Chemistry", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-chem2020-case2', 3, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II: Distillation
Distillation is a method for separating mixtures based on differences in the conditions required to change the phase of components of the mixture. The liquid is heated to force components, which have different boiling points, into the gas phase. The gas is then condensed back into liquid form and further treated for the purification process.

4. What is a partial pressure? State Dalton''s law of partial pressure and write down its applications. (10 marks)', 'Partial pressure is the pressure that one gas in a mixture would exert if it alone occupied the whole volume at the same temperature; p_i = x_i x P_total, where x_i is its mole fraction. Dalton''s law of partial pressures: for a mixture of non-reacting gases, the total pressure equals the sum of the partial pressures of the individual gases, P_total = p₁ + p₂ + p₃ + ... Applications: (1) finding the pressure of a dry gas collected over water (p_gas = P_total - vapour pressure of water); (2) calculating vapour composition above liquid mixtures in distillation (with Raoult''s law); (3) respiration - gas exchange in the lungs and blood depends on partial pressures of O₂ and CO₂; (4) high-altitude physiology (lower pO₂ in the mountains) and deep-sea diving gas mixtures and decompression; (5) anaesthetic and medical gas mixtures; (6) humidity and air composition; (7) equilibrium constants in terms of partial pressures (Kp).', null, '[{"point": "Partial pressure: pressure a gas in a mixture would exert if it alone occupied the whole volume at the same temperature; p_i = x_i P", "marks": 3}, {"point": "Dalton''s law: total pressure of a mixture of non-reacting gases = sum of partial pressures, P = p₁ + p₂ + p₃ ...", "marks": 3}, {"point": "Applications (any 4): collecting gases over water (subtract vapour pressure), distillation/ vapour composition of liquid mixtures, respiration and gas exchange (pO₂, pCO₂), diving/ decompression and high-altitude physiology, anaesthesia gas mixtures, air composition/ humidity, chemical equilibria (Kp)", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Chemistry", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-chem2020-case2', 4, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II: Distillation
Distillation is a method for separating mixtures based on differences in the conditions required to change the phase of components of the mixture. The liquid is heated to force components, which have different boiling points, into the gas phase. The gas is then condensed back into liquid form and further treated for the purification process.

5. A distillation flask contains a mixture boiled at 340°F. Calculate the value in degree centigrade. (3 marks)', '°C = (°F - 32) x 5/9 = (340 - 32) x 5/9 = 308 x 5/9 = 171.1 °C (about 171 °C).', null, '[{"point": "°C = (°F - 32) x 5/9", "marks": 1}, {"point": "(340 - 32) x 5/9 = 308 x 5/9 = 171.1 °C", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Chemistry", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-chem2020-case2', 5, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'C2Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C2Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II: Distillation
Distillation is a method for separating mixtures based on differences in the conditions required to change the phase of components of the mixture. The liquid is heated to force components, which have different boiling points, into the gas phase. The gas is then condensed back into liquid form and further treated for the purification process.

6. Write down the principle, working, applications and advantages of steam distillation. (20 marks)', 'Principle: steam distillation applies to compounds that are volatile in steam and immiscible with water. In a mixture of immiscible liquids each liquid exerts its own vapour pressure independently of the other, so the total vapour pressure is p_total = p_water + p_organic. The mixture boils when this sum equals atmospheric pressure - at a temperature below 100 °C and well below the boiling point of the organic compound. The ratio of masses in the distillate is m_A/m_B = (p_A M_A)/(p_B M_B), so even a compound with a low vapour pressure but high molar mass distils in useful amounts. Working: steam from a steam generator (or water boiled with the material) is passed through the flask containing the mixture or plant material; the steam carries the volatile compound as vapour; the vapours pass to a water-cooled condenser; the condensate (water plus the compound) is collected in a receiver or Florentine flask/ separating funnel where the immiscible oil separates from water; the organic layer is separated, dried (e.g. with anhydrous Na₂SO₄) and, if needed, further purified. Applications: extraction of essential oils from plants (lemongrass, eucalyptus, rose, mint, artemisia, citrus peel) for perfumes, flavours and medicines; purification of aniline, nitrobenzene, o-nitrophenol and turpentine; separating volatile compounds from non-volatile tars or salts. Advantages: heat-sensitive and high-boiling compounds are distilled below 100 °C without decomposition; simple and cheap equipment; no organic solvents, so the product is solvent-free and safer; effective separation of volatile from non-volatile substances and suitable for large scale.', null, '[{"point": "Principle: immiscible liquids - each exerts its own vapour pressure independently; mixture boils when p_water + p_organic = atmospheric pressure, so it boils below 100 °C and below the b.p. of the organic compound; mass ratio in distillate = (p_A M_A)/(p_B M_B)", "marks": 6}, {"point": "Working: steam generator → steam passed into flask with plant material/ mixture → vapours of steam + volatile compound → condenser → receiver/ separating funnel (Florentine flask) where oil and water separate; drying of organic layer", "marks": 6}, {"point": "Applications: extraction of essential oils (lemongrass, eucalyptus, rose, artemisia), purification of aniline, nitrobenzene, o-nitrophenol, natural flavours and perfumes, removing volatile impurities", "marks": 4}, {"point": "Advantages: heat-sensitive, high-boiling compounds distilled at lower temperature without decomposition; simple, cheap, no organic solvents; separates volatile from non-volatile substances", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Chemistry", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-chem2020-case2', 6, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'C2Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C2Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'C2Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'An acidic buffer solution can be prepared by mixing', null, 'A buffer is a weak acid with its conjugate base (or a weak base with its conjugate acid); CH₃COOH/CH₃COONa is an acidic buffer.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'nitric acid and potassium nitrate', false, 1), ('B', 'acetic acid and sodium acetate', true, 2), ('C', 'sodium hydroxide and sodium chloride', false, 3), ('D', 'hydrochloric acid and sodium chloride', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'For a process at constant temperature and pressure to be spontaneous, the Gibbs free energy change ΔG must be', null, 'At constant T and p a process is spontaneous when ΔG = ΔH - TΔS < 0.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'equal to ΔH', false, 1), ('B', 'negative', true, 2), ('C', 'positive', false, 3), ('D', 'zero', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'According to the Gibbs phase rule (F = C - P + 2), the number of degrees of freedom at the triple point of pure water is', null, 'C = 1, P = 3: F = 1 - 3 + 2 = 0 (invariant point).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '3', false, 1), ('B', '2', false, 2), ('C', '1', false, 3), ('D', '0', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following elements has the highest (most exothermic) electron affinity?', null, 'Chlorine has the highest electron affinity (about 349 kJ/mol); fluorine is lower because of electron repulsion in its small 2p shell.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Cl', true, 1), ('B', 'O', false, 2), ('C', 'Br', false, 3), ('D', 'F', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
commit;

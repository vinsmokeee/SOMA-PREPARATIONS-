-- ME Paper III (Technical, Dental Surgery): BCSE 2011, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'dental-surgery', 'Dental Surgery' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'dental-surgery') is null then raise exception 'unknown specialisation dental-surgery'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Within a tooth root, the space occupied by the pulp tissue is called:', null, 'Within the root the pulp occupies the pulp (root) canal; the pulp chamber is in the crown and both together form the pulp cavity.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Dentistry", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Pulp space', false, 1), ('B', 'Pulp canal', true, 2), ('C', 'Pulp cavity', false, 3), ('D', 'Pulp chamber', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The peg shaped lateral incisor is formed by:', null, 'A peg-shaped lateral incisor results from failure of development of the lobes (the middle labial lobe), so the mesial and distal lobes converge.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Dentistry", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Deficient matrix formation.', false, 1), ('B', 'Deficient calcification in the formation stage.', false, 2), ('C', 'Deficient development of lobes.', true, 3), ('D', 'Wear and tear of enamel after eruption.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Calcification of Permanent First molar begins:', null, 'Calcification of the permanent first molar begins at birth.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Dentistry", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '3-4 months after birth', false, 1), ('B', '10-12 months after birth.', false, 2), ('C', 'At 4 months in utero', false, 3), ('D', 'At birth', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Erythromycin is:', null, 'Erythromycin is bacteriostatic at low concentrations and bactericidal at high concentrations.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Dentistry", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Static in low but cidal in high concentration.', true, 1), ('B', 'Bacterio-cidal in action.', false, 2), ('C', 'Cidal in high concentration.', false, 3), ('D', 'Bacterio-static in action.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The first sign of human tooth development is seen during:', null, 'The dental lamina, the first sign of tooth development, appears at about the 6th week of embryonic life.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Dentistry", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '14th week of embryonic life.', false, 1), ('B', '10th week of embryonic life.', false, 2), ('C', '6th week of embryonic life.', true, 3), ('D', '8th week of embryonic life.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The permanent teeth are initiated by:', null, 'Permanent successors are initiated by the successional lamina, a lingual extension of the dental lamina.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Dentistry", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Successional lamina', true, 1), ('B', 'Dental lamina', false, 2), ('C', 'Enamel organ', false, 3), ('D', 'New tooth buds', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Enamel pearls are:', null, 'Enamel pearls are small ectopic masses of enamel, usually at the furcation of roots of permanent molars.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Dentistry", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Found in oysters', false, 1), ('B', 'None of the above.', false, 2), ('C', 'Found in the area of furcation of roots of permanent teeth.', true, 3), ('D', 'Found on the cusps of certain teeth.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following impression material is elastic:', null, 'Polysiloxane (silicone) is an elastomeric (elastic) impression material; compound, ZOE paste and wax are rigid/ inelastic.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Dentistry", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Polysiloxane imp. material', true, 1), ('B', 'Alu-wax impression material', false, 2), ('C', 'Zinc-oxide eugenol paste', false, 3), ('D', 'Impression compound material', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Dental Enamel constitutes Hydroxyapatite crystals and each crystal is made of several thousands of unit cells. Unit cell of Hydroxyapatite crystal is represented as:', null, 'Hydroxyapatite Ca10(PO4)6(OH)2 can be written 3Ca3(PO4)2.Ca(OH)2.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Dentistry", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2Ca3 (PO4)2.Ca(OH)2', false, 1), ('B', '4Ca3 (PO4)2.Ca(OH)2', false, 2), ('C', 'Ca3 (PO4)2. Ca (OH)2', false, 3), ('D', '3Ca3 (PO4)2.Ca(OH)2', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following impression materials has the most dimensional stability:', null, 'Addition silicone (polyvinyl siloxane) has the best dimensional stability; pours can be delayed and repeated.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Dentistry", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Polyether imp. material', false, 1), ('B', 'Polysulphide imp. material', false, 2), ('C', 'Polyvinyl-siloxane imp. material', true, 3), ('D', 'Polysiloxane imp. material', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Ag2Hg3 phase in Amalgam mix is represented by:', null, 'In amalgam, gamma = Ag3Sn, gamma-1 = Ag2Hg3 and gamma-2 = Sn7-8Hg.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Dentistry", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'β Phase', false, 1), ('B', 'γ1 Phase', true, 2), ('C', 'γ2 Phase', false, 3), ('D', 'γ Phase', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The main disadvantage of ZnOE impression material is:', null, 'The eugenol in ZOE impression paste causes a burning/ stinging sensation (and it is sticky); its flow and detail are good.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Dentistry", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Stinging sensation.', true, 1), ('B', 'Excessive shrinkage on hardening.', false, 2), ('C', 'Inaccuracy in reproducing soft tissue details.', false, 3), ('D', 'Poor flow characteristics', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Caries free individuals show:', null, 'Caries-free individuals are classically described as having high levels of salivary (secretory) IgA.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Dentistry", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'High levels of salivary IgG', false, 1), ('B', 'Low levels of salivary IgA.', false, 2), ('C', 'High levels of salivary IgA', true, 3), ('D', 'Low levels of IgM.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Young’s formula to calculate dose of a drug for children:', null, 'Young''s rule: child''s dose = age / (age + 12) x adult dose.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Dentistry", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Age + 12/age x Adult dose.', false, 1), ('B', 'Age/12 x Adult dose x 20.', false, 2), ('C', 'Age/20 x Adult dose.', false, 3), ('D', 'Age/age + 12 x Adult dose.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Local Anaesthetic agent works by blocking:', null, 'Local anaesthetics block voltage-gated sodium channels and so prevent depolarisation and impulse conduction.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Dentistry", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Hyper polarization of nerve.', false, 1), ('B', 'Depolarization of nerve.', true, 2), ('C', 'Repolarization of nerve.', false, 3), ('D', 'All of the above.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Status epilepticus may be precipitated and can occur in a dental clinic. The first choice of drug in such an emergency is:', null, 'An intravenous benzodiazepine (diazepam, or lorazepam/ midazolam) is the first-line drug for status epilepticus.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Dentistry", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Inj. Diazepam', true, 1), ('B', 'Inj. Carbamazepine', false, 2), ('C', 'Valproic Acid', false, 3), ('D', 'Inj. Phenytoin', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Class II division 2 Malocclusion is commonly associated with:', null, 'Class II division 2 has retroclined upper central incisors and a deep (increased) overbite.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Dentistry", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Scissor bite', false, 1), ('B', 'Cross bite', false, 2), ('C', 'Deep bite', true, 3), ('D', 'Open bite', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The mechanism of action of Tetracycline and Clindamycin antimicrobial agents is by:', null, 'Tetracyclines (30S) and clindamycin (50S) inhibit bacterial protein synthesis.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Dentistry", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Inhibiting cell-wall synthesis', false, 1), ('B', 'Altering cell-wall permeability', false, 2), ('C', 'Interfering with DNA functions', false, 3), ('D', 'Inhibiting protein synthesis', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following fractures involve the Maxillary antrum?', null, 'Le Fort I and Le Fort II fracture lines pass through the walls of the maxillary sinus (antrum); Le Fort III separates the face at the orbits/ zygomatic arches.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Dentistry", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Le Fort I & II fractures', true, 1), ('B', 'Le Fort I fracture', false, 2), ('C', 'Le Fort II fracture', false, 3), ('D', 'Le Fort II & III fractures', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Odontolithiasis is also known as:', null, 'Odontolith is another name for dental calculus; odontolithiasis = calculus deposits on the teeth.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Dentistry", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Stone in the salivary gland', false, 1), ('B', 'Stone in the maxillary gland', false, 2), ('C', 'Calculus deposits on teeth', true, 3), ('D', 'There is no such term', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The role of microbial plaque is most obscure in which of the following diseases?', null, 'In juvenile (localised aggressive) periodontitis destruction is severe although plaque is scanty - the role of plaque is least clear.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Dentistry", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Periodontitis', false, 1), ('B', 'Acute Necrotizing ulcerative gingivitis', false, 2), ('C', 'Gingivitis', false, 3), ('D', 'Juvenile Periodontitis', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In Juvenile Periodontitis, the teeth earliest and severely affected are:', null, 'Localised juvenile periodontitis typically affects the first molars and incisors.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Dentistry", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Incisors & first premolars', false, 1), ('B', 'Incisors & first molars', true, 2), ('C', 'Incisors & second premolars', false, 3), ('D', 'Incisors & second molars', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'White gold alloys are :', null, 'White gold alloys contain mainly gold, whitened by palladium (and silver, or nickel in some alloys).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Dentistry", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Contains Zinc as whitener.', false, 1), ('B', 'Predominantly gold containing but whitened by the use of palladium and silver', true, 2), ('C', 'Contains only white gold', false, 3), ('D', 'Alloys with no gold at all', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on caries prevention.

a) Write down the various anti-caries agents. (2 marks)', 'a) Anti-caries agents: (1) fluorides - systemic/ community (water, salt and milk fluoridation, fluoride supplements) and topical (fluoride toothpaste, fluoride varnish 5% NaF, APF gel, fluoride mouthrinses, silver diamine fluoride); (2) pit and fissure sealants; (3) antimicrobials - chlorhexidine (varnish, gel, rinse), triclosan, povidone-iodine; (4) remineralising agents - CPP-ACP, calcium phosphate and arginine-containing products, bioactive glass; (5) sugar substitutes - xylitol and sorbitol chewing gum; (6) experimental caries vaccines and probiotics.', null, '[{"point": "Fluorides (water, salt, milk fluoridation; toothpastes, varnish, gels, mouthrinses, SDF); pit and fissure sealants", "marks": 1}, {"point": "Others: chlorhexidine (varnish/ gel/ rinse), xylitol and sugar substitutes, CPP-ACP (casein phosphopeptide-amorphous calcium phosphate), calcium phosphate/ arginine pastes, silver diamine fluoride, triclosan, iodine, vaccines (experimental)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Dentistry", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2011-s1', 1, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'S1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on caries prevention.

b) Explain the mechanism of action of fluoride as an anti-caries agent. (3 marks)', 'b) Mechanism of action of fluoride (mainly topical, after eruption):
1. Promotes remineralisation: fluoride present in saliva and plaque fluid at low levels adsorbs onto partly dissolved enamel crystals and attracts calcium and phosphate ions, so that early (white spot) lesions remineralise; the new mineral is fluorapatite/ fluorhydroxyapatite.
2. Inhibits demineralisation: fluorapatite is less soluble in acid than hydroxyapatite (critical pH about 4.5 against about 5.5), so the enamel resists acid attack; after topical applications, calcium fluoride-like globules deposit on the enamel and act as a reservoir that releases fluoride when the pH falls.
3. Antibacterial action: fluoride (as HF) enters bacteria in acidic plaque and inhibits enzymes such as enolase, reducing glycolysis, acid production and intracellular polysaccharide storage by Streptococcus mutans.
4. Pre-eruptive (minor) effects: fluoride incorporated during development gives larger, more stable crystals and possibly rounder cusps and shallower fissures.', null, '[{"point": "Topical (main) action: promotes remineralisation - fluoride in plaque/ saliva helps calcium and phosphate redeposit as fluorapatite/ fluorhydroxyapatite on demineralised enamel", "marks": 1}, {"point": "Inhibits demineralisation: fluorapatite is less soluble (critical pH about 4.5 against 5.5 for hydroxyapatite); calcium fluoride-like deposits act as a fluoride reservoir", "marks": 1}, {"point": "Antibacterial: inhibits bacterial enzymes (enolase, glycolysis), reduces acid production and polysaccharide storage; pre-eruptive: better crystal, rounder cusps and shallower fissures (minor)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Dentistry", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2011-s1', 2, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'S1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on pit and fissure sealants.

a) What is a dental sealant? (1 mark)', 'a) A dental (pit and fissure) sealant is a flowable material - usually a resin, or a glass ionomer cement - applied to the pits and fissures of the occlusal (and buccal/ lingual) surfaces of posterior teeth, where it bonds to the enamel and forms a physical barrier that keeps bacteria and food out of the fissures, preventing caries.', null, '[{"point": "A sealant is a material (resin or glass ionomer) applied to the pits and fissures of occlusal surfaces to seal them physically from bacteria and food and prevent caries", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Dentistry", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2011-s2', 1, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'S2a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S2a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on pit and fissure sealants.

b) Give the classification and the indications of sealants. (2 marks)', 'b) Classification: (1) by material - resin-based sealants (Bis-GMA or urethane dimethacrylate), glass ionomer and resin-modified glass ionomer sealants, polyacid-modified (compomer) sealants; (2) by method of polymerisation (generations) - first generation cured with ultraviolet light, second generation self-cured (chemically activated), third generation visible-light cured, fourth generation fluoride-releasing; (3) filled or unfilled; (4) clear, tinted or opaque (white).
Indications: deep, narrow, retentive pits and fissures; recently erupted permanent first and second molars (and premolars) in children and adolescents at caries risk; primary molars in high-risk young children; non-cavitated (incipient) enamel lesions in fissures; patients with high caries risk, poor hygiene or special needs; glass ionomer sealants where isolation is difficult (partly erupted teeth).', null, '[{"point": "Classification: by material - resin-based (Bis-GMA/ urethane dimethacrylate) and glass ionomer/ resin-modified GIC; by polymerisation - first generation (UV light), second (self-cure/ chemical), third (visible light), fourth (fluoride-releasing); filled/ unfilled; clear/ tinted/ opaque", "marks": 1}, {"point": "Indications: deep, narrow, retentive pits and fissures; recently erupted permanent molars/ premolars (and primary molars) in caries-risk children; incipient non-cavitated enamel lesions; patients at high caries risk or with special needs", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Dentistry", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2011-s2', 2, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'S2b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S2b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on pit and fissure sealants.

c) Write down the step-wise clinical procedure of applying a sealant in a child patient. (2 marks)', 'c) Clinical procedure (resin sealant): (1) select the tooth and explain the procedure to the child (tell-show-do); (2) clean the occlusal surface with a prophylaxis brush and pumice (no fluoride/ oil paste), wash; (3) isolate with rubber dam or cotton rolls and saliva ejector (with the help of an assistant); (4) dry; (5) etch with 37% phosphoric acid gel for 15-30 seconds (longer for primary teeth); (6) rinse thoroughly for 15-20 seconds and dry with oil-free air until the enamel looks frosty/ chalky white - if it is contaminated by saliva, re-etch; (7) apply the sealant with an applicator into the pits and fissures, avoiding air bubbles and overfilling; (8) light-cure for 20-40 seconds; (9) check with an explorer that it is retained and covers the fissures; (10) remove the isolation and check the occlusion with articulating paper, adjust high spots; (11) apply topical fluoride; (12) review at recall visits (every 6 months) and repair or replace lost sealant.', null, '[{"point": "Steps: tooth selection, clean (pumice, prophylaxis brush), wash, isolate (rubber dam/ cotton rolls), dry, etch 37% phosphoric acid 15-30 s, rinse, dry - chalky white surface, apply sealant into fissures without bubbles, light-cure (20-40 s), check retention with explorer, check occlusion and adjust, fluoride application, recall to check", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Dentistry", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2011-s2', 3, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'S2c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S2c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S2c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S2c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on dental trauma.

a) Write down the Ellis classification of tooth fractures. (2 marks)', 'a) Ellis classification of fractures of anterior teeth (Ellis and Davey):
Class I - simple fracture of the crown involving little or no dentine (enamel only).
Class II - extensive fracture of the crown involving considerable dentine but not the pulp.
Class III - extensive fracture of the crown involving considerable dentine and exposing the pulp.
Class IV - the traumatised tooth becomes non-vital, with or without loss of crown structure.
Class V - teeth lost as a result of trauma (avulsion).
Class VI - fracture of the root, with or without loss of crown structure.
Class VII - displacement of a tooth without fracture of the crown or root.
Class VIII - fracture of the crown en masse and its replacement.
Class IX - traumatic injuries to primary teeth.', null, '[{"point": "Ellis (and Davey): class I enamel only; II enamel and dentine, no pulp exposure; III with pulp exposure; IV traumatised tooth that becomes non-vital, with or without loss of crown structure", "marks": 1}, {"point": "Class V tooth lost (avulsion); VI root fracture with or without crown loss; VII displacement without fracture; VIII fracture of the crown en masse; IX injuries to primary teeth", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Dentistry", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2011-s3', 1, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'S3a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S3a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on dental trauma.

b) How do you manage an Ellis class IV fracture? (3 marks)', 'b) Management of an Ellis class IV injury (non-vital traumatised tooth):
1. Assessment - history of injury, symptoms, discolouration, sinus or swelling, mobility; sensibility tests (cold, electric pulp test - remember that a recently traumatised tooth may give a false negative, so confirm over time), percussion; periapical radiographs for root development, periapical radiolucency, root fracture and resorption.
2. Emergency care - if there is acute pain or an abscess, open the pulp chamber, extirpate the pulp, irrigate and dress with calcium hydroxide; drain any swelling; antibiotics only for spreading infection or systemic signs.
3. Definitive treatment - tooth with a mature (closed) apex: root canal treatment (cleaning, shaping, disinfection, obturation with gutta-percha and sealer) followed by restoration - composite build-up, or post and core and crown if much of the crown is lost; internal (walking) bleaching for a discoloured tooth. Tooth with an immature (open) apex: apexification with calcium hydroxide or an MTA apical plug, or a regenerative endodontic procedure to allow continued root development, then obturation and restoration.
4. Primary teeth: pulpectomy with a resorbable paste (zinc oxide-eugenol/ iodoform) if restorable, or extraction if infection threatens the permanent successor.
5. Follow-up clinically and radiographically at 3, 6 and 12 months and then yearly for healing, resorption and the permanent successor.', null, '[{"point": "Diagnosis and emergency care: history, vitality tests, radiographs; relieve pain/ drain if infected; antibiotics if spreading infection; restore lost crown temporarily", "marks": 1}, {"point": "Mature apex: root canal treatment (access, cleaning and shaping, obturation) then restoration - composite/ crown (post and core if crown loss), bleaching for discolouration", "marks": 1}, {"point": "Immature apex: apexification (calcium hydroxide or MTA apical plug) or regenerative endodontic procedure; primary teeth: pulpectomy or extraction (protect the permanent successor); follow-up", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Dentistry", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2011-s3', 2, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'S3b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S3b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'In an OPG X-ray you find a large, distinct, multilocular, non-corticated radiolucent area associated with an impacted lower third molar.

a) Give your differential diagnosis. (2 marks)', 'a) Differential diagnosis of a large multilocular radiolucency associated with an impacted mandibular third molar:
1. Ameloblastoma (solid/ multicystic) - the most likely: commonest in the mandibular molar-ramus region of young and middle-aged adults, multilocular "soap bubble" or "honeycomb" radiolucency, often associated with an unerupted third molar, root resorption and buccolingual expansion.
2. Odontogenic keratocyst - often in the ramus, may be multilocular, expands along the bone with little expansion, may surround an unerupted tooth.
3. Dentigerous cyst (large, with a multilocular appearance) or unicystic ameloblastoma arising in it.
4. Odontogenic myxoma ("tennis racket" or "stepladder" septa).
5. Central giant cell granuloma (usually anterior to the first molar, younger patients).
6. Others - ameloblastic fibroma (young patients), aneurysmal bone cyst, and malignancy (e.g. intraosseous carcinoma) if the margins are ill-defined and non-corticated.', null, '[{"point": "Ameloblastoma (most likely: multilocular ''soap bubble/ honeycomb'' radiolucency in the third molar-ramus region, often with an impacted tooth)", "marks": 1}, {"point": "Others: odontogenic keratocyst (keratocystic odontogenic tumour), dentigerous cyst (multilocular appearance) / unicystic ameloblastoma, odontogenic myxoma, central giant cell granuloma, ameloblastic fibroma, aneurysmal bone cyst, (malignancy if margins ill-defined)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Dentistry", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2011-s4', 1, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'S4a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S4a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S4a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'In an OPG X-ray you find a large, distinct, multilocular, non-corticated radiolucent area associated with an impacted lower third molar.

b) Briefly describe the management of the first lesion you mention. (3 marks)', 'b) Management of ameloblastoma:
1. Investigations - clinical examination (expansion, paraesthesia, mobility of teeth), CT or CBCT to define the extent, cortical perforation and soft-tissue spread, and an incisional biopsy for histopathological confirmation and subtype (follicular, plexiform, unicystic, desmoplastic).
2. Treatment - the solid/ multicystic ameloblastoma is benign but locally aggressive and infiltrates the marrow beyond the visible margin, so simple enucleation and curettage give a high recurrence rate. It is treated by surgical resection with a margin of about 1-1.5 cm of normal bone: marginal (rim) resection if the lower border can be preserved, or segmental mandibulectomy for large lesions, together with the impacted third molar and involved teeth; involved soft tissue is excised.
3. Reconstruction - a reconstruction plate, non-vascularised iliac crest bone graft or a vascularised free fibula flap, followed by dental rehabilitation with prostheses or implants.
4. Unicystic ameloblastoma (luminal/ intraluminal types) may be treated more conservatively by enucleation with peripheral ostectomy or Carnoy''s solution, or marsupialisation followed by enucleation.
5. Long-term follow-up with clinical and radiographic review for at least 10 years, because recurrence can occur late.', null, '[{"point": "Confirm: clinical examination, CBCT/ CT for extent and cortical perforation, incisional biopsy for histopathology (follicular/ plexiform type)", "marks": 1}, {"point": "Treatment: solid/ multicystic ameloblastoma is locally aggressive - surgical resection with 1-1.5 cm margin of normal bone (marginal or segmental mandibulectomy) with removal of the impacted tooth; reconstruction (reconstruction plate, bone graft/ free fibula flap)", "marks": 1}, {"point": "Unicystic type may be treated by enucleation with peripheral ostectomy/ Carnoy''s solution; long-term follow-up (recurrence for many years); rehabilitation (prosthesis/ implants)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Dentistry", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2011-s4', 2, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'S4b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S4b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S4b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
An old man of 65 years comes to you with a history of a progressively swollen left cheek for the last one year. He gives the following medical/dental histories:
H/O: hypertension for the past four years on regular treatment; diabetes for the last two years on dietary control.
Personal habit of only social drinking of alcohol.
Non-smoker, but has had a tobacco chewing habit for 30 years.
Doma eating habit for the last 25-30 years.
The extra-oral swelling is ill-defined; the intra-oral examination reveals a huge fungating ulcer of the right cheek of 3 cm x 3 cm in size with everted margins. It is bleeding on palpation and probing. Only the local draining lymph nodes are palpable but not fixed.

What is this patient suffering from? (5 marks)', 'He is most likely suffering from squamous cell carcinoma of the buccal mucosa (cheek) - oral cancer. Reasons: an elderly man with a 30-year tobacco-chewing habit and 25-30 years of doma (areca nut with betel leaf and slaked lime) chewing, plus alcohol, which are strong risk factors; a progressive swelling of the cheek over a year; an intra-oral fungating (proliferative) ulcer of 3 cm x 3 cm with everted, rolled margins that bleeds on palpation - the classic appearance of a malignant ulcer; and palpable (mobile) regional lymph nodes suggesting lymph node metastasis. The case describes the swelling on the left cheek but the ulcer on the right cheek - the side must be confirmed on examination. Other lesions to exclude include verrucous carcinoma, a minor salivary gland malignancy, lymphoma and chronic infective or traumatic ulcers; the final diagnosis rests on biopsy.', null, '[{"point": "Provisional diagnosis: squamous cell carcinoma of the buccal mucosa (oral cancer)", "marks": 2}, {"point": "Reasons: elderly man, long tobacco chewing and doma (areca nut, betel leaf and lime) habit, progressive swelling, fungating ulcer with everted margins bleeding on touch, palpable draining nodes (possible metastasis)", "marks": 2}, {"point": "Notes the left/ right discrepancy in the case or other conditions to exclude (verrucous carcinoma, minor salivary gland malignancy, lymphoma, chronic traumatic/ TB ulcer) - confirm by biopsy", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Dentistry", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2011-case2', 1, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
An old man of 65 years comes to you with a history of a progressively swollen left cheek for the last one year. He gives the following medical/dental histories:
H/O: hypertension for the past four years on regular treatment; diabetes for the last two years on dietary control.
Personal habit of only social drinking of alcohol.
Non-smoker, but has had a tobacco chewing habit for 30 years.
Doma eating habit for the last 25-30 years.
The extra-oral swelling is ill-defined; the intra-oral examination reveals a huge fungating ulcer of the right cheek of 3 cm x 3 cm in size with everted margins. It is bleeding on palpation and probing. Only the local draining lymph nodes are palpable but not fixed.

What are the investigations that you would like to carry out to confirm your diagnosis? (5 marks)', '1. Incisional biopsy - a wedge from the active margin of the ulcer including some adjacent normal-looking tissue, avoiding the necrotic centre, sent for histopathology; this confirms squamous cell carcinoma and gives the grade (well, moderately or poorly differentiated). Toluidine blue staining may guide the site.
2. Lymph nodes - fine-needle aspiration cytology of the palpable nodes, preferably ultrasound-guided.
3. Imaging for staging - OPG for bone involvement of the mandible/ maxilla; contrast CT or MRI of the face and neck to show the depth of invasion, bone and soft-tissue spread and cervical nodes; chest X-ray or CT chest for lung metastases; PET-CT where available for distant spread.
4. Panendoscopy (or at least careful examination of the upper aerodigestive tract) for synchronous second primary tumours, common in tobacco users.
5. Pre-treatment fitness tests - complete blood count, blood sugar and HbA1c (diabetes), renal and liver function, electrolytes, ECG and blood pressure control (hypertension), coagulation profile, viral markers (HIV, hepatitis B and C) before surgery.', null, '[{"point": "Incisional biopsy from the margin of the ulcer (including normal tissue, avoiding necrotic centre) for histopathology - the confirmatory test; grading", "marks": 2}, {"point": "Nodes: FNAC (ultrasound-guided) of palpable nodes", "marks": 1}, {"point": "Imaging for staging: OPG, CT/ MRI of face and neck (bone invasion, depth, nodes), chest X-ray/ CT; PET-CT where available", "marks": 1}, {"point": "Pre-treatment/ systemic: blood counts, blood sugar/ HbA1c, renal and liver function, ECG (hypertension, diabetes), viral markers; endoscopy for second primaries (panendoscopy)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Dentistry", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2011-case2', 2, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
An old man of 65 years comes to you with a history of a progressively swollen left cheek for the last one year. He gives the following medical/dental histories:
H/O: hypertension for the past four years on regular treatment; diabetes for the last two years on dietary control.
Personal habit of only social drinking of alcohol.
Non-smoker, but has had a tobacco chewing habit for 30 years.
Doma eating habit for the last 25-30 years.
The extra-oral swelling is ill-defined; the intra-oral examination reveals a huge fungating ulcer of the right cheek of 3 cm x 3 cm in size with everted margins. It is bleeding on palpation and probing. Only the local draining lymph nodes are palpable but not fixed.

Write down the various causes of oral cancer. (5 marks)', 'Oral cancer is multifactorial. Causes and risk factors:
1. Tobacco - smoked (cigarettes, bidis, pipes, cigars, reverse smoking) and smokeless (chewing tobacco, khaini, gutka, zarda, snuff, tobacco in betel quid); smokeless tobacco is the main cause of cheek and gingivobuccal cancer in South Asia.
2. Areca (betel) nut and betel quid - including doma/ pan (areca nut, betel leaf and slaked lime) with or without tobacco; areca nut is a Group 1 carcinogen (IARC) and causes oral submucous fibrosis.
3. Alcohol - an independent risk factor that acts synergistically with tobacco.
4. Viruses - human papillomavirus (HPV-16, especially oropharyngeal cancer); possibly Epstein-Barr virus.
5. Sunlight (ultraviolet radiation) - lip cancer.
6. Oral potentially malignant disorders - leukoplakia, erythroplakia, oral submucous fibrosis, oral lichen planus, actinic cheilitis.
7. Chronic irritation - sharp or broken teeth, ill-fitting dentures, poor oral hygiene (suggested).
8. Nutritional deficiencies - iron deficiency (Plummer-Vinson syndrome), low intake of fruits and vegetables (vitamins A, C, E).
9. Immunosuppression (HIV, transplant patients), chronic candidiasis, tertiary syphilis (historical).
10. Genetic and other factors - family history, genetic syndromes (Fanconi anaemia, dyskeratosis congenita), increasing age and male sex.', null, '[{"point": "Tobacco: smoked (cigarettes, bidi, reverse smoking) and smokeless (chewing tobacco, khaini, gutka, snuff); areca (betel) nut/ betel quid/ doma", "marks": 2}, {"point": "Alcohol (synergistic with tobacco); HPV (especially oropharynx); UV light (lip)", "marks": 1}, {"point": "Others: potentially malignant disorders (leukoplakia, erythroplakia, oral submucous fibrosis, lichen planus), chronic trauma/ sharp teeth/ ill-fitting dentures, poor oral hygiene, nutritional deficiency (iron, vitamins A/C), immunosuppression, syphilis, candidiasis, genetic factors, age/ male sex", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Dentistry", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2011-case2', 3, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
An old man of 65 years comes to you with a history of a progressively swollen left cheek for the last one year. He gives the following medical/dental histories:
H/O: hypertension for the past four years on regular treatment; diabetes for the last two years on dietary control.
Personal habit of only social drinking of alcohol.
Non-smoker, but has had a tobacco chewing habit for 30 years.
Doma eating habit for the last 25-30 years.
The extra-oral swelling is ill-defined; the intra-oral examination reveals a huge fungating ulcer of the right cheek of 3 cm x 3 cm in size with everted margins. It is bleeding on palpation and probing. Only the local draining lymph nodes are palpable but not fixed.

What are the most common oral cancers seen in the South-East Asia region? (5 marks)', 'More than 90% of oral cancers are squamous cell carcinomas. In the South-East Asia region (India, Bangladesh, Sri Lanka, Nepal, Bhutan, Myanmar, Thailand and others), where betel quid, areca nut and smokeless tobacco are widely chewed, the commonest are: squamous cell carcinoma of the buccal mucosa (cheek) and the gingivobuccal complex (gingivobuccal sulcus, lower alveolus/ gingiva), where the quid is held; and carcinoma of the tongue (lateral border), which is also common. Other sites are the floor of the mouth, the retromolar region, the palate (reverse smoking) and the lip. Verrucous carcinoma - a slow-growing, warty, well-differentiated variant - is linked to chewing tobacco, and carcinoma arising in oral submucous fibrosis is typical of areca nut users. Less common oral cancers include minor salivary gland malignancies (mucoepidermoid and adenoid cystic carcinoma), lymphomas, sarcomas and melanoma.', null, '[{"point": "Oral squamous cell carcinoma (over 90% of oral cancers)", "marks": 2}, {"point": "Commonest sites in the region: buccal mucosa/ gingivobuccal sulcus and tongue (linked to betel quid, areca nut and smokeless tobacco); also lower alveolus/ gingiva, floor of mouth, lip", "marks": 2}, {"point": "Variants/ others: verrucous carcinoma (smokeless tobacco), carcinoma arising in oral submucous fibrosis; less common minor salivary gland tumours, lymphoma, melanoma", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Dentistry", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2011-case2', 4, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
An old man of 65 years comes to you with a history of a progressively swollen left cheek for the last one year. He gives the following medical/dental histories:
H/O: hypertension for the past four years on regular treatment; diabetes for the last two years on dietary control.
Personal habit of only social drinking of alcohol.
Non-smoker, but has had a tobacco chewing habit for 30 years.
Doma eating habit for the last 25-30 years.
The extra-oral swelling is ill-defined; the intra-oral examination reveals a huge fungating ulcer of the right cheek of 3 cm x 3 cm in size with everted margins. It is bleeding on palpation and probing. Only the local draining lymph nodes are palpable but not fixed.

Write down the TNM classification for this patient. (5 marks)', 'TNM (AJCC/UICC, 8th edition) for oral cavity cancer: T describes the primary tumour (size and depth of invasion, DOI), N the regional lymph nodes and M distant metastasis.
T: the ulcer measures 3 cm x 3 cm, i.e. more than 2 cm but not more than 4 cm in greatest dimension, so it is T2 if the depth of invasion is 10 mm or less (if the DOI is more than 10 mm it becomes T3; T4a if it invades bone, skin of the face or deep structures - to be checked by imaging).
N: the local draining (ipsilateral) nodes are palpable but mobile. If there is a single ipsilateral node of 3 cm or less without extranodal extension, it is N1; if several ipsilateral nodes are involved, none more than 6 cm, it is N2b. The case gives neither number nor size, so N is confirmed by CT/ultrasound and FNAC.
M: no distant metastasis is mentioned - M0 (after chest imaging).
Likely classification: T2 N1 M0 (stage III); if multiple nodes, T2 N2b M0 (stage IVA).', null, '[{"point": "TNM explained: T primary tumour size/ depth of invasion; N regional nodes; M distant metastasis", "marks": 1}, {"point": "T: 3 x 3 cm (more than 2 cm, not more than 4 cm) = T2 (AJCC 8th: if depth of invasion is 10 mm or less; more than 10 mm = T3)", "marks": 2}, {"point": "N: palpable mobile ipsilateral nodes - N1 if single 3 cm or less (no extranodal extension); N2b if multiple ipsilateral 6 cm or less; confirmed by imaging/ FNAC", "marks": 1}, {"point": "M0 if no distant metastasis on work-up; stage: T2N1M0 = stage III (T2N2bM0 = stage IVA)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Dentistry", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2011-case2', 5, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'C2Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C2Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
An old man of 65 years comes to you with a history of a progressively swollen left cheek for the last one year. He gives the following medical/dental histories:
H/O: hypertension for the past four years on regular treatment; diabetes for the last two years on dietary control.
Personal habit of only social drinking of alcohol.
Non-smoker, but has had a tobacco chewing habit for 30 years.
Doma eating habit for the last 25-30 years.
The extra-oral swelling is ill-defined; the intra-oral examination reveals a huge fungating ulcer of the right cheek of 3 cm x 3 cm in size with everted margins. It is bleeding on palpation and probing. Only the local draining lymph nodes are palpable but not fixed.

Write down the dental precautions one has to take prior to and after subjecting the patient to radiation therapy. (5 marks)', 'Before radiotherapy (ideally 2-3 weeks before it starts):
1. Complete oral examination with OPG and periapical radiographs; plan with the radiation oncologist (fields and dose).
2. Oral hygiene instruction, scaling and polishing; motivation about lifelong care.
3. Extract teeth with poor prognosis - grossly carious, periodontally hopeless, non-restorable or partly erupted teeth in the radiation field - atraumatically, with smoothing of bone and primary closure, at least 10-14 days (ideally 2-3 weeks) before radiotherapy so the sockets heal.
4. Restore carious teeth, treat endodontically teeth that can be saved, smooth sharp cusps and restorations; remove orthodontic bands and metallic restorations that cause scatter if needed.
5. Make custom fluoride trays and start daily fluoride; check and adjust dentures (often left out during treatment).
After (and during) radiotherapy:
1. Daily topical fluoride - 1.1% neutral sodium fluoride gel in custom trays or high-fluoride (5000 ppm) toothpaste - for life, against radiation caries; chlorhexidine rinses; strict oral hygiene with a soft brush.
2. Mucositis care - bland mouthwashes (saline-soda), topical anaesthetics, analgesics, nutrition support; treat candidiasis with antifungals.
3. Xerostomia - frequent sips of water, saliva substitutes, sugar-free gum, pilocarpine where suitable; avoid sugary foods, alcohol and tobacco.
4. Trismus - jaw-opening exercises (tongue blades, devices).
5. Avoid extractions and surgery in irradiated bone because of the risk of osteoradionecrosis; prefer endodontic treatment and decoronation. If extraction is unavoidable, do it atraumatically with antibiotic cover and consider hyperbaric oxygen or pentoxifylline-tocopherol protocols.
6. New dentures only after the mucosa has healed (about 6 months or more); review every 3 months, watching for recurrence.', null, '[{"point": "Before: full oral and radiographic assessment; oral hygiene instruction and scaling; extract teeth with poor prognosis (and those in the radiation field) at least 10-14 (ideally 14-21) days before radiotherapy with primary closure; restore carious teeth; remove sharp edges; fluoride trays/ custom carriers; remove/ adjust prostheses", "marks": 2.5}, {"point": "After: daily topical fluoride (gel in trays, 5000 ppm toothpaste), chlorhexidine rinses; manage mucositis, xerostomia (saliva substitutes, sialogogues), candidiasis, trismus (jaw exercises); avoid extractions in irradiated bone - if unavoidable, atraumatic with antibiotics and/ or hyperbaric oxygen (osteoradionecrosis); dentures only after healing; regular recall", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Dentistry", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2011-case2', 6, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'C2Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C2Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
An old man of 65 years comes to you with a history of a progressively swollen left cheek for the last one year. He gives the following medical/dental histories:
H/O: hypertension for the past four years on regular treatment; diabetes for the last two years on dietary control.
Personal habit of only social drinking of alcohol.
Non-smoker, but has had a tobacco chewing habit for 30 years.
Doma eating habit for the last 25-30 years.
The extra-oral swelling is ill-defined; the intra-oral examination reveals a huge fungating ulcer of the right cheek of 3 cm x 3 cm in size with everted margins. It is bleeding on palpation and probing. Only the local draining lymph nodes are palpable but not fixed.

How would you manage such a case? What are the treatment options for him? (20 marks)', 'Management follows confirmation by biopsy and full staging, and is planned by a multidisciplinary tumour board.
1. Team and counselling - oral and maxillofacial/ head and neck surgeon, radiation oncologist, medical oncologist, dental surgeon and prosthodontist, anaesthetist, nutritionist, speech and swallowing therapist, nurse and counsellor. Explain the diagnosis, options, results and risks to the patient and family and obtain informed consent. Stop tobacco chewing, doma and alcohol completely (counselling, nicotine replacement), as continuing them worsens healing and raises the risk of recurrence and second cancers.
2. Medical optimisation - control blood pressure (continue antihypertensives) and diabetes (blood sugar and HbA1c; switch from diet control to insulin around major surgery), assess cardiac and renal function and fitness for general anaesthesia; nutritional support (nasogastric feeding if intake is poor); pre-radiation dental assessment and extractions.
3. Treatment options:
a) Surgery - the main treatment for resectable buccal mucosa carcinoma (T2 with nodes): wide local excision of the tumour with 1-1.5 cm margins of normal tissue (through-and-through cheek excision if skin is involved), with marginal mandibulectomy or segmental mandibulectomy/ partial maxillectomy if the bone is close or involved; frozen-section checks of the margins. Neck dissection on the same side - modified radical neck dissection for clinically positive nodes (selective neck dissection, levels I-III/ IV, for a node-negative neck). Temporary tracheostomy may be needed to protect the airway.
b) Reconstruction - buccal fat pad or nasolabial flap for small defects; pectoralis major myocutaneous flap (widely used, reliable); free flaps such as the radial forearm or anterolateral thigh flap for the cheek lining, and the free fibula flap if a segment of mandible is removed.
c) Adjuvant therapy - post-operative radiotherapy (about 60 Gy in 30 fractions over 6 weeks) for advanced T stage, positive nodes, close margins, perineural or lymphovascular invasion; concurrent chemoradiotherapy with cisplatin for positive margins or extranodal extension.
d) Non-surgical options - radical radiotherapy or chemoradiotherapy if he is unfit for or refuses surgery; brachytherapy for selected small lesions; targeted therapy (cetuximab) or immunotherapy in recurrent/ metastatic disease.
e) Palliative care if the disease is incurable - pain control, palliative radiotherapy or chemotherapy, nutrition and wound care, psychosocial and family support.
4. Rehabilitation and follow-up - speech and swallowing therapy, jaw exercises for trismus, prosthetic rehabilitation (dentures, obturators, implants in reconstructed bone), nutrition; review every 1-3 months in the first year, every 2-4 months in the second year and less often later, with clinical examination and imaging for recurrence and second primaries; lifelong tobacco and areca-nut abstinence and fluoride care after radiotherapy.', null, '[{"point": "Multidisciplinary team (oral and maxillofacial/ head and neck surgeon, radiation and medical oncologist, dentist/ prosthodontist, nutritionist, counsellor); counselling and consent; stop tobacco, doma and alcohol", "marks": 3}, {"point": "Pre-operative optimisation of hypertension and diabetes (insulin around surgery), anaesthesia fitness; pre-radiation dental care", "marks": 3}, {"point": "Surgery (main treatment for resectable buccal mucosa cancer): wide local excision with 1-1.5 cm margins (with marginal/ segmental mandibulectomy or maxillectomy if bone involved) + neck dissection (selective/ modified radical depending on N stage) ; tracheostomy if needed", "marks": 5}, {"point": "Reconstruction: local/ regional flaps (buccal fat pad, nasolabial, pectoralis major myocutaneous) or free flaps (radial forearm, anterolateral thigh, fibula for bone)", "marks": 3}, {"point": "Adjuvant: post-operative radiotherapy (T3/T4, N+, close margins, perineural/ lymphovascular invasion), concurrent chemoradiation with cisplatin for positive margins or extranodal extension; radical chemoradiation or palliative care if unresectable/ unfit", "marks": 4}, {"point": "Follow-up and rehabilitation: regular review (every 1-3 months first year), speech and swallowing therapy, prosthetic rehabilitation (obturator/ implants), nutrition, psychosocial support, screening for second primary", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Dentistry", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2011-case2', 7, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'C2Q7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C2Q7' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'C2Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'C2Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'C2Q7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Root formation of the primary second molars is completed at about', null, 'Primary roots are completed from about 1.5 years (central incisors) to about 3 years (second molars) (Logan and Kronfeld chronology).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '7 years of age', false, 1), ('B', '5 years of age', false, 2), ('C', '1 year of age', false, 3), ('D', '3 years of age', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The immunoglobulin present in the highest concentration in saliva is', null, 'Secretory IgA (a dimer with J chain and secretory component) is the main immunoglobulin of saliva and other secretions.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'secretory IgA', true, 1), ('B', 'IgE', false, 2), ('C', 'IgG', false, 3), ('D', 'IgM', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'During intraoral radiography, the main source of radiation exposure to the dental operator standing outside the primary beam is', null, 'The patient''s tissues scatter X-rays in all directions; the operator stands at least 2 m away, at 90-135 degrees to the beam, or behind a barrier.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'the X-ray tube when it is switched off', false, 1), ('B', 'scatter radiation from the patient', true, 2), ('C', 'the film or sensor after exposure', false, 3), ('D', 'radiation from the processing solutions', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In the TNM classification of oral cancer, M1 indicates', null, 'M describes distant metastasis: M0 none, M1 present; N describes regional lymph nodes and T the primary tumour.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'the tumour is larger than 4 cm', false, 1), ('B', 'distant metastasis is present', true, 2), ('C', 'the margins are clear of tumour', false, 3), ('D', 'one ipsilateral lymph node is involved', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
commit;

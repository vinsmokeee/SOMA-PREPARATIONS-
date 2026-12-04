-- ME Paper III (Technical, Law): BCSE 2011, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'law', 'Law' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'law') is null then raise exception 'unknown specialisation law'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The act of recognition by other States that creates a new State and endows it with legal personality, and not the process by which it actually obtained independence, is:', null, 'Under the constitutive theory, recognition by other States creates the new State''s legal personality; under the declaratory theory recognition only acknowledges a State that already exists in fact.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Law", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'International legal theory', false, 1), ('B', 'Constitutive theory', true, 2), ('C', 'Theory of compliance', false, 3), ('D', 'Declaratory theory', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The mandate of the International Committee of the Red Cross conferred by the international community is to:', null, 'The Geneva Conventions and the Statutes of the Movement give the ICRC a mandate to protect and assist victims of armed conflict - in short, to limit human suffering in war.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Law", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Intervene in the affairs of any State on suspicion of persecution of its citizens', false, 1), ('B', 'Mediate between the two warring States', false, 2), ('C', 'Assist the States in framing humanitarian law', false, 3), ('D', 'Limit human suffering in times of armed conflict', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which ONE of the following countries initially signed the Rome Statute but later withdrew its signature?', null, 'The United States signed the Rome Statute on 31 December 2000 and in May 2002 informed the UN Secretary-General that it did not intend to become a party (''unsigning'').', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Law", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Bhutan', false, 1), ('B', 'China', false, 2), ('C', 'United States of America', true, 3), ('D', 'India', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which one is NOT a principle of the UN Framework Convention on Climate Change?', null, 'UNFCCC Art. 3(3) says the opposite: lack of full scientific certainty should NOT be used as a reason for postponing precautionary measures.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Law", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The Parties should protect the climate system for the benefit of present and future generations of humankind', false, 1), ('B', 'Even if there are threats of serious or irreversible damage, lack of full scientific certainty could be used as a reason for postponing the obligation to take measures to prevent climate change', true, 2), ('C', 'The Parties should take precautionary measures to anticipate, prevent or minimize the causes of climate change and mitigate its adverse effects', false, 3), ('D', 'The developed country Parties should take the lead in combating climate change and the adverse effects thereof', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The UN General Assembly meets in regular sessions:', null, 'The General Assembly meets in a regular session every year (Charter Art. 20), opening in September, with special and emergency special sessions when needed.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Law", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Bi-annually', false, 1), ('B', 'Annually', true, 2), ('C', 'Three times a year', false, 3), ('D', 'Once in two years', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The UN Commission on International Trade Law deals with:', null, 'UNCITRAL works on private law rules for international commercial transactions between private parties (sales, arbitration, e-commerce); trade policy between States is the WTO''s field.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Law", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The trade policy issues usually related to public law', false, 1), ('B', 'Disputes between the countries', false, 2), ('C', 'The laws applicable to private parties in international transactions', true, 3), ('D', 'State-to-State issues such as anti-dumping, countervailing duties, or import quota', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which ONE of the following can call on UN members to apply economic sanctions and other measures not involving the use of force to prevent or stop aggression?', null, 'Under Chapter VII (Art. 41) the Security Council may call on members to apply economic sanctions and other measures not involving force; Art. 42 allows military action.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Law", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The Economic and Social Council', false, 1), ('B', 'The General Assembly', false, 2), ('C', 'The Security Council', true, 3), ('D', 'The International Court of Justice', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The UN Economic and Social Council consists of:', null, 'Charter Art. 61 (as amended in 1973): ECOSOC has 54 members elected by the General Assembly for three-year terms.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Law", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '44 Members', false, 1), ('B', '45 Members', false, 2), ('C', '55 Members', false, 3), ('D', '54 Members', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The UN Secretary-General shall make an annual report on the work of the Organisation to:', null, 'Charter Art. 98: the Secretary-General makes an annual report to the General Assembly on the work of the Organization.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Law", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The Economic and Social Council', false, 1), ('B', 'The Trusteeship Council', false, 2), ('C', 'The General Assembly', true, 3), ('D', 'The Security Council', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Berne Convention protects:', null, 'The Berne Convention (1886) protects the rights of authors in their literary and artistic works (copyright); it does not protect news of the day, ideas or methods.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Law", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Industrial design', false, 1), ('B', 'Ideas, procedures, methods of operation or mathematical concepts', false, 2), ('C', 'News of the day or miscellaneous facts having the character of items of press information', false, 3), ('D', 'Rights of authors in their literary and artistic works', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The general mandate of the UN Commission on International Trade Law is to:', null, 'General Assembly resolution 2205 (XXI) of 1966 gave UNCITRAL the general mandate to further the progressive harmonization and unification of the law of international trade.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Law", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Further the progressive harmonization and unification of the law of international trade', true, 1), ('B', 'Arbitrate trade disputes', false, 2), ('C', 'Settle disputes related to trade and business between the States', false, 3), ('D', 'Manage the International Law Institute', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The right of land-locked States to have access to the sea is governed by:', null, 'Part X of UNCLOS 1982 (Arts. 124-132) gives land-locked States the right of access to and from the sea and freedom of transit through transit States.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Law", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'London Convention on the Dumping of Wastes at Sea', false, 1), ('B', '1982 Convention on the Law of the Sea', true, 2), ('C', '1954 Convention for the Prevention of Pollution of Seas by Oil', false, 3), ('D', '1974 Paris Convention for the Prevention of Marine Pollution from Land-Based Sources', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'One of the legal bases of the international environmental law on the “polluter pays principle” is:', null, 'Principle 16 of the Rio Declaration 1992 states that the polluter should, in principle, bear the cost of pollution.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Law", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The Rio Declaration on Environment and Development', true, 1), ('B', 'The Convention on Biological Diversity', false, 2), ('C', 'The Convention on International Trade in Endangered Species of Wild Fauna and Flora', false, 3), ('D', 'The UN Framework Convention on Climate Change', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Convention which imposes a duty on the States to ensure that persons who have not attained the age of fifteen years do not take a direct part in hostilities is:', null, 'Art. 38(2) of the Convention on the Rights of the Child: States shall take all feasible measures so that persons under fifteen do not take a direct part in hostilities (the 2000 Optional Protocol raised this to eighteen).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Law", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The International Covenant on Economic, Social and Cultural Rights', false, 1), ('B', 'The Convention on the Rights of the Child', true, 2), ('C', 'The Universal Declaration of Human Rights', false, 3), ('D', 'The International Covenant on Civil and Political Rights', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'There are … Geneva Conventions, drawn up in 1949, providing for the armed forces on land and at sea, prisoners of war, civilians, the wounded and sick etc.', null, 'There are four Geneva Conventions of 1949: wounded and sick on land, wounded, sick and shipwrecked at sea, prisoners of war, and civilians.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Law", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '4', true, 1), ('B', '5', false, 2), ('C', '2', false, 3), ('D', '3', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The core of international humanitarian law is:', null, 'The four Geneva Conventions of 1949 and their Additional Protocols are the core of international humanitarian law.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Law", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The 1951 Refugee Convention', false, 1), ('B', 'The Universal Declaration of Human Rights', false, 2), ('C', 'The United Nations Charter', false, 3), ('D', 'The Geneva Conventions of 1949 and their Additional Protocols', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which ONE of the following prohibits imprisonment merely on the ground of inability to fulfil a contractual obligation?', null, 'ICCPR Art. 11: no one shall be imprisoned merely on the ground of inability to fulfil a contractual obligation (a non-derogable right).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Law", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The International Covenant on Civil and Political Rights', true, 1), ('B', 'The Penal Code of Bhutan', false, 2), ('C', 'The Refugee Convention 1951', false, 3), ('D', 'The Universal Declaration of Human Rights', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The primary purpose of establishing the International Centre for Settlement of Investment Disputes is to:', null, 'ICSID, set up under the 1965 Washington Convention (World Bank Group), provides facilities for conciliation and arbitration of investment disputes between States and foreign investors.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Law", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Provide legal advice to the parties on investment', false, 1), ('B', 'Litigate before the court of law on behalf of the parties', false, 2), ('C', 'Determine whether a State has enough competence to invest in a particular field', false, 3), ('D', 'Provide facilities for conciliation and arbitration of international investment disputes', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The International Criminal Tribunal for the Former Yugoslavia and the International Criminal Tribunal for Rwanda were established by:', null, 'The Security Council set up the ICTY (resolution 827, 1993) and the ICTR (resolution 955, 1994) under Chapter VII.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Law", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The International Criminal Court', false, 1), ('B', 'The Security Council', true, 2), ('C', 'The General Assembly', false, 3), ('D', 'The European Court of Human Rights', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The International Tribunal for the Law of the Sea is located in:', null, 'ITLOS sits in Hamburg, Germany (UNCLOS Annex VI, Art. 1).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Law", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'United States of America', false, 1), ('B', 'United Kingdom', false, 2), ('C', 'Japan', false, 3), ('D', 'Germany', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Human Rights Council is:', null, 'The Human Rights Council (created 2006 by GA resolution 60/251) is an inter-governmental body of 47 member States elected by the General Assembly.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Law", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'An inter-governmental body within the UN system made up of 47 States', true, 1), ('B', 'A body consisting of human rights judges', false, 2), ('C', 'A Council consisting of human rights activists of a few States', false, 3), ('D', 'A non-governmental body, consisting of 47 private individuals', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The UN Commission on International Trade Law is a subsidiary body of:', null, 'UNCITRAL was established in 1966 by the General Assembly as its subsidiary body.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Law", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The General Agreement on Tariffs and Trade', false, 1), ('B', 'The UN Conference on Trade and Development', false, 2), ('C', 'The World Trade Organisation', false, 3), ('D', 'The UN General Assembly', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The INCOTERMS (International Commercial Terms) are developed by:', null, 'INCOTERMS are published by the International Chamber of Commerce (ICC), Paris, first in 1936; the current edition is Incoterms 2020.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Law", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M33', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M33' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The International Law Commission', false, 1), ('B', 'The International Chamber of Commerce', true, 2), ('C', 'The World Trade Organization', false, 3), ('D', 'The UN Commission on International Trade Law', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M33';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is NOT TRUE of the International Treaty on Plant Genetic Resources for Food and Agriculture?', null, 'The Treaty (2001) does recognise farmers'' rights (Art. 9), so (d) is not true; (a)-(c) are its objectives (Art. 1).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Law", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M35', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M35' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'It provides for the sustainable use of plant genetic resources for food and agriculture', false, 1), ('B', 'It does not recognise farmers'' rights', true, 2), ('C', 'It provides for the fair and equitable sharing of benefits derived from the use of plant genetic resources', false, 3), ('D', 'It provides for the conservation of plant genetic resources for food and agriculture', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M35';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The UN Secretary-General is appointed by the:', null, 'Charter Art. 97: the Secretary-General is appointed by the General Assembly upon the recommendation of the Security Council.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Law", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M36', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M36' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Security Council', false, 1), ('B', 'Secretariat', false, 2), ('C', 'General Assembly on the recommendation of the Security Council', true, 3), ('D', 'General Assembly', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M36';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which ONE of the following is an example of State sovereignty?', null, 'Sovereignty is the supreme authority of a State over its territory and people - shown by its power to make laws for its citizens.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Law", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M37', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M37' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A nation making laws for its citizens', true, 1), ('B', 'Citizens'' right to vote in an election', false, 2), ('C', 'Right of the Government to ignore the Constitution', false, 3), ('D', 'Customary law', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M37';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which ONE of the following will settle the issue in the event of a dispute as to whether the International Court of Justice has jurisdiction?', null, 'ICJ Statute Art. 36(6): in the event of a dispute as to whether the Court has jurisdiction, the matter is settled by the decision of the Court.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Law", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M38', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M38' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The President of the Court', false, 1), ('B', 'Both the President and the Vice-President together', false, 2), ('C', 'The Court itself', true, 3), ('D', 'The Vice-President of the Court', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M38';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Decisions of the UN General Assembly on important questions shall be made by:', null, 'Charter Art. 18(2): decisions on important questions are made by a two-thirds majority of the members present and voting.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Law", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M39', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M39' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Simple majority', false, 1), ('B', 'Two-thirds majority of the total members', false, 2), ('C', 'Simple majority present and voting', false, 3), ('D', 'Two-thirds majority of the members present and voting', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M39';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The privileges and immunities of the UN are conferred by:', null, 'The Convention on the Privileges and Immunities of the United Nations was adopted by the General Assembly on 13 February 1946 (Charter Art. 105).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Law", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M40', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M40' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The Convention on the Privileges and Immunities of the United Nations 1946, adopted by the General Assembly', true, 1), ('B', 'A Geneva Convention on privileges and immunities', false, 2), ('C', 'A Stockholm Convention on privileges and immunities', false, 3), ('D', 'The Vienna Convention on Diplomatic Relations', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M40';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The subject matter of the replacement of one State by another in the responsibility for the international relations of territory is covered by:', null, 'Both Vienna Conventions (1978, Art. 2(1)(b); 1983, Art. 2(1)(a)) define succession of States as the replacement of one State by another in the responsibility for the international relations of territory.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Law", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M41', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M41' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Both (a) and (b)', true, 1), ('B', 'The UN Charter', false, 2), ('C', 'The Vienna Convention on Succession of States in respect of Treaties 1978', false, 3), ('D', 'The Vienna Convention on Succession of States in respect of State Property, Archives and Debts 1983', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M41';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The admission of any State to UN membership will be effected by a decision of the General Assembly upon the recommendation of:', null, 'Charter Art. 4(2): admission is effected by a decision of the General Assembly upon the recommendation of the Security Council.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Law", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M43', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M43' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The Economic and Social Council', false, 1), ('B', 'The Security Council', true, 2), ('C', 'The Trusteeship Council', false, 3), ('D', 'The UN Secretary-General', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M43';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'There are currently ... full, voting members of the UN General Assembly:', null, 'The UN has 193 member States since South Sudan joined on 14 July 2011; each has one vote in the General Assembly.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Law", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M45', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M45' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '189', false, 1), ('B', '195', false, 2), ('C', '193', true, 3), ('D', '190', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M45';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Convention on the Rights of the Child:', null, 'The CRC (Art. 32) protects children from economic exploitation and hazardous work, but children may help at home in ways that are safe and suitable for their age.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Law", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M46', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M46' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Allows children to work at home in ways that are safe and appropriate to their age', true, 1), ('B', 'Allows children to work in hazardous conditions if monitored by parents', false, 2), ('C', 'Does not recognise social development as a right of the child', false, 3), ('D', 'Totally prohibits parents from expecting their children to help at home', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M46';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The UN General Assembly has:', null, 'The General Assembly has six Main Committees (disarmament, economic and financial, social-humanitarian-cultural, special political and decolonization, administrative and budgetary, legal).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Law", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M48', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M48' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '6 Main Committees', true, 1), ('B', '5 Main Committees', false, 2), ('C', '7 Main Committees', false, 3), ('D', '4 Main Committees', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M48';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The international carriage of goods by sea is NOT governed by:', null, 'The Warsaw Convention (1929) governs international carriage by air; the Hague, Hague-Visby and Hamburg Rules govern carriage of goods by sea.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Law", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M49', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M49' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The Hamburg Rules', false, 1), ('B', 'The Hague Rules', false, 2), ('C', 'The Warsaw Convention', true, 3), ('D', 'The Hague-Visby Rules', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M49';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Under the World Trade Organisation agreements, the national treatment principle means:', null, 'National treatment (GATT Art. III, GATS Art. XVII, TRIPS Art. 3): imported and locally produced goods (and foreign and local nationals) must be treated equally once on the market.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Law", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M50', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M50' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Two foreign nationals must be treated equally', false, 1), ('B', 'Two locals must be treated equally', false, 2), ('C', 'Foreign nationals and locals cannot be treated equally', false, 3), ('D', 'To treat foreign nationals and locals equally', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M50';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Compare and contrast the jurisdiction of the International Criminal Court and the International Court of Justice.', 'International Court of Justice (ICJ): the principal judicial organ of the United Nations, set up by the Charter in 1945 and sitting in The Hague. Its jurisdiction is over disputes between States only - individuals and organisations cannot be parties (Statute Art. 34). Contentious jurisdiction rests on the consent of the States, given by a special agreement, a jurisdiction clause in a treaty, or declarations accepting compulsory jurisdiction under the optional clause (Art. 36(2)). It also gives advisory opinions on legal questions asked by the General Assembly, the Security Council and authorised UN bodies and agencies (Art. 65). Its judgments decide the responsibility of States and bind only the parties (Art. 59).
International Criminal Court (ICC): an independent, permanent court created by a treaty, the Rome Statute 1998 (in force 1 July 2002), also in The Hague; it is not a UN organ. Its jurisdiction is over individuals (natural persons over 18) for the most serious crimes: genocide, crimes against humanity, war crimes and the crime of aggression (Art. 5). It covers crimes committed after 1 July 2002 on the territory or by a national of a State Party, of a State accepting jurisdiction by declaration, or anywhere if the Security Council refers the situation (Art. 13(b)). Cases are started by a State Party, the Security Council or the Prosecutor (proprio motu, with Pre-Trial Chamber approval). It is complementary: it acts only when national courts are unwilling or unable to prosecute (Art. 17).
Comparison: both are permanent international courts in The Hague that depend on State cooperation to enforce their decisions. The ICJ deals with State responsibility (civil in nature: declarations, reparation), the ICC with individual criminal responsibility (imprisonment, fines, reparations to victims). The same events can engage both - for example genocide cases against a State before the ICJ and against individuals before an international criminal court.', null, '[{"point": "ICJ: principal judicial organ of the UN (1945, The Hague); only States are parties (Statute Art. 34); contentious jurisdiction by consent - special agreement, treaty clause, optional clause (Art. 36); advisory opinions for UN organs and agencies (Art. 65)", "marks": 2}, {"point": "ICC: independent treaty court (Rome Statute 1998, in force 2002, The Hague); tries individuals (Art. 25) for genocide, crimes against humanity, war crimes and aggression (Art. 5); crimes after 1 July 2002; on territory or by nationals of States Parties, by Art. 12(3) declaration, or on Security Council referral (Art. 13(b)); complementary to national courts (Art. 17)", "marks": 2}, {"point": "Contrast/ similarity: State responsibility (civil) vs individual criminal responsibility; ICJ judgments binding on the parties, ICC imposes imprisonment, fines, reparations; both in The Hague, both rely on State cooperation; a situation may come before both (e.g. Bosnia genocide case vs ICTY/ ICC trials)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Law", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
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
  values ('ME', 'short_answer', 'The seat of the International Criminal Court is at The Hague, the Netherlands. How many judges are there in its Judicial Divisions? What is the term of their office? How is the President of the Court chosen, and for what term?', 'The International Criminal Court has eighteen judges (Rome Statute Art. 36(1)), who work in three Judicial Divisions (Art. 39): the Appeals Division (the President and four other judges), the Trial Division (not fewer than six judges) and the Pre-Trial Division (not fewer than six judges).
The judges are elected by the Assembly of States Parties by secret ballot from candidates of high moral character with competence in criminal law or international law. They hold office for a term of nine years and are not eligible for re-election (Art. 36(9)); one third of the bench is elected every three years.
The President, the First Vice-President and the Second Vice-President are elected by an absolute majority of the judges. Each serves for three years or until the end of his or her term as a judge, whichever is earlier, and may be re-elected once (Art. 38). The three form the Presidency, which is responsible for the administration of the Court (except the Office of the Prosecutor).', null, '[{"point": "18 judges (Rome Statute Art. 36(1)), organised in the Appeals Division (President + 4 judges), Trial Division (at least 6) and Pre-Trial Division (at least 6) (Art. 39)", "marks": 2}, {"point": "Elected by the Assembly of States Parties for a term of nine years and not eligible for re-election (Art. 36(9)); one third elected every three years", "marks": 1.5}, {"point": "President (with First and Second Vice-Presidents) elected by an absolute majority of the judges for three years or until the end of their term, re-eligible once (Art. 38); the Presidency administers the Court", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Law", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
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
  values ('ME', 'short_answer', 'Explain what is meant by reprisal under international law.', 'A reprisal is an act by a State that would itself be unlawful, but which is excused because it is taken in response to an earlier unlawful act of another State, in order to make that State stop the wrong or make reparation. Today peaceful reprisals are called countermeasures.
Conditions (Naulilaa arbitration 1928; ILC Articles on State Responsibility 2001, Arts. 22 and 49-53): there must be a prior internationally wrongful act by the target State; the injured State must first call on it to comply (and offer negotiation); the measure must be proportionate to the injury; it must be temporary and, as far as possible, reversible, and must end when the other State complies; and it must not affect obligations to refrain from the use of force, fundamental human rights, humanitarian obligations or peremptory norms, or diplomatic inviolability. Example: suspending a trade treaty or freezing assets of a State that has seized one''s property.
Armed reprisals in peacetime are unlawful under Article 2(4) of the UN Charter, as the 1970 Friendly Relations Declaration confirms; force is permitted only in self-defence or with Security Council authority. In armed conflict, belligerent reprisals are strictly limited and are forbidden against prisoners of war, the wounded, civilians and civilian objects (Geneva Conventions and Additional Protocol I).
A reprisal differs from retorsion, which is an unfriendly but lawful act (for example expelling diplomats or cutting aid).', null, '[{"point": "Definition: an act by an injured State that would otherwise be unlawful, taken against a State that has committed an earlier wrongful act, to make it stop or make reparation; lawful only as a response (now called countermeasures)", "marks": 2}, {"point": "Conditions (Naulilaa 1928; ILC Articles 2001 Arts. 49-53): prior wrongful act, demand for redress unmet, proportionality, reversible, ended when the wrong ends; must not involve force or breach peremptory norms, human rights or humanitarian obligations", "marks": 2}, {"point": "Armed reprisals in peacetime are unlawful under Charter Art. 2(4) (Friendly Relations Declaration 1970); belligerent reprisals in war are strictly limited - forbidden against prisoners, civilians, the wounded (Geneva Conventions, AP I); contrast retorsion (unfriendly but lawful act)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Law", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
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
  values ('ME', 'short_answer', 'What are the different approaches or criteria for determining whether a regime is to be recognized as the “government” of the State?', 'When a regime comes to power, especially by unconstitutional means, other States decide whether to treat it as the government of the State. The main approaches are:
1. Effective control (the de facto or objective test): a regime is recognised if it is in effective and stable control of most of the territory and population, is generally obeyed, and is likely to last. The Tinoco arbitration (Great Britain v Costa Rica, 1923) held that the Tinoco regime was the government because it had effective control, whatever its origin.
2. Legitimacy tests: the Tobar doctrine (1907, Ecuadorian foreign minister Carlos Tobar) said that governments which came to power by revolution or coup should not be recognised until they were legitimised constitutionally, for example by free elections (applied in the Central American treaties of 1907 and 1923, and by the US under Wilson). Modern practice also looks at democratic legitimacy, respect for human rights and willingness to fulfil international obligations, and the Stimson doctrine refuses recognition of situations created by unlawful force.
3. The Estrada doctrine (1930, Mexico): recognising governments is an insult to sovereignty, so a State should not grant or withhold recognition but simply decide whether to keep or withdraw its diplomatic relations. Many States, such as the United Kingdom since 1980, now formally recognise States only and judge governments by their dealings with them.
Recognition may be de facto (provisional, of a regime in actual control) or de jure (full and formal). Collective practice, such as the UN credentials committee accepting a delegation, also matters.', null, '[{"point": "Effective control (de facto) test: regime in effective, stable control of territory and population, with habitual obedience and prospect of permanence (Tinoco arbitration 1923)", "marks": 1.5}, {"point": "Legitimacy/ constitutionality tests: Tobar doctrine (1907) - no recognition of governments that came to power unconstitutionally until legitimised by free elections; democratic legitimacy and willingness to fulfil international obligations; Stimson doctrine (no recognition of situations created by force)", "marks": 1.5}, {"point": "Estrada doctrine (1930): no express recognition of governments - only continuing or ending diplomatic relations; many States (UK 1980) now recognise States, not governments; de jure vs de facto recognition; collective practice, e.g. UN credentials", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Law", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'S4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case Study 1
Mr. Dawa, a journalist from Bhutan, was covering the ongoing violent protests by the members of the Environment-Savers, a non-governmental organization of Noland, against the Government of Noland. Despite warnings from the Prime Minister of Noland, Dawa moved around Noland to take pictures of the protest. In the process, Dawa was hit by a sharp metallic object which came from the Environment-Savers, and died on the spot. Nima, wife of the deceased (Dawa), argued that under international law, the State of Noland is responsible for her husband''s death and sought relief.

1. You are the legal adviser of the Government of Noland. Advise the Government as to its responsibility or liability. (15 marks)', 'Advice to the Government of Noland:
1. The rule: a State is internationally responsible only for an internationally wrongful act that is attributable to it and breaches its international obligations (ILC Articles on State Responsibility 2001, Arts. 1-2). The fatal object came from members of the Environment-Savers, a private non-governmental organisation. Acts of private persons are not acts of the State unless they act on the State''s instructions or under its direction or control (Art. 8), exercise governmental authority (Art. 5), or the State later acknowledges and adopts the conduct as its own (Art. 11). None of these applies: the protesters were acting against the Government.
2. Noland''s own obligation is one of due diligence: to take reasonable measures to protect foreigners on its territory against violence and, after an injury, to investigate and punish the offenders. This is an obligation of conduct, not a guarantee of safety. Tribunals have held States responsible only where they failed to take reasonable precautions or failed to punish (Janes claim, 1925; Home Missionary Society, 1920, where no liability arose from a sudden rebellion; contrast the Tehran Hostages case, 1980, where Iran did nothing to protect the embassy). Here the Prime Minister warned of the danger, and the protest was violent; if the police were deployed to keep order, Noland met its duty.
3. Contributory conduct: Dawa ignored the warnings and moved into the protest area. Under Art. 39 the injured person''s wilful or negligent contribution to the injury reduces or removes reparation.
4. Procedure: Nima, as an individual, cannot bring a claim against Noland before an international court. Only Bhutan, as Dawa''s State of nationality, may espouse the claim by diplomatic protection, and only after local remedies in Noland have been exhausted (Interhandel case, 1959; ILC Articles on Diplomatic Protection 2006, Arts. 1, 14).
5. Practical advice: Noland is not liable for the killing as such, but it must show due diligence now: investigate the death promptly, arrest and prosecute those responsible, give the family access to its courts, keep evidence of the warnings and security measures, and consider an ex gratia payment of condolence without admitting liability. Failure to investigate and punish could itself make Noland responsible.', null, '[{"point": "State responsibility needs an internationally wrongful act attributable to the State (ILC Articles 2001, Arts. 1-2); acts of private persons/ an NGO are not attributable (Arts. 4-11) unless directed or controlled by the State (Art. 8) or adopted by it (Art. 11)", "marks": 4}, {"point": "Noland''s only duty: due diligence to protect aliens on its territory (prevent, and punish/ investigate) - not a guarantee of safety; it warned journalists; protests were violent; standard is reasonable care in the circumstances (Home Missionary Society 1920, Janes claim 1925, Tehran Hostages 1980 by contrast)", "marks": 5}, {"point": "Defences: no attribution; reasonable measures taken; Dawa''s own conduct contributed (Art. 39 contribution to injury; assumed risk); claim must come from Bhutan by diplomatic protection after exhaustion of local remedies; Nima has no standing as an individual before an international court", "marks": 4}, {"point": "Advice: investigate the death, prosecute those responsible, keep records of warnings and police action, offer ex gratia help without admitting liability, cooperate with Bhutan diplomatically", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["ILC Articles on State Responsibility and diplomatic protection given as standard textbook statements: legal expert to confirm."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Law", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-law2011-case1', 1, null, null, (select id from public.specialisations where code = 'law'), null)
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
  values ('ME', 'passage', 'Case Study 1
Mr. Dawa, a journalist from Bhutan, was covering the ongoing violent protests by the members of the Environment-Savers, a non-governmental organization of Noland, against the Government of Noland. Despite warnings from the Prime Minister of Noland, Dawa moved around Noland to take pictures of the protest. In the process, Dawa was hit by a sharp metallic object which came from the Environment-Savers, and died on the spot. Nima, wife of the deceased (Dawa), argued that under international law, the State of Noland is responsible for her husband''s death and sought relief.

2. You are the lawyer of Nima. How would you advise her? (15 marks)', 'Advice to Nima:
1. Under international law Noland is not automatically responsible because a foreigner died on its territory. The blow came from private protesters, whose acts are not acts of the State. To hold Noland responsible you must show its own failure: that it did not take reasonable steps to protect people in a violent protest it knew about (for example no police present, or police who stood by), or that after the killing it failed to investigate, arrest and punish the offenders or denied you access to justice. Such failures are breaches of Noland''s duty of due diligence and, where Noland is a party to the ICCPR, of its duty to protect the right to life and to investigate deaths (Art. 6).
2. First use the remedies in Noland: lodge a criminal complaint so that the attackers are identified and prosecuted, and file a civil suit for compensation against the persons responsible and, if the police were negligent, against the State under Noland''s law. This is also needed because international claims require exhaustion of local remedies.
3. Then request the Royal Government of Bhutan, through the Ministry of Foreign Affairs, to exercise diplomatic protection. Bhutan may take up the claim of its national: diplomatic correspondence, a demand for a proper investigation, apology and compensation, and if Noland agrees, arbitration or the International Court of Justice. Bhutan has discretion whether to do so. If Noland accepts individual complaints under a human rights treaty, a communication to the treaty body may also be possible.
4. Prepare for the weak points: Dawa ignored the Prime Minister''s warnings, which Noland will argue contributed to his death and may reduce any compensation. Collect evidence: his press accreditation, eyewitness statements, photographs, the post-mortem report, police deployment records and the progress of the investigation. Organisations that protect journalists and the UN can add pressure for accountability.
Conclusion: her strongest case is against the individual attackers and, internationally, on Noland''s failure (if proved) to protect or to bring the killers to justice, pursued through Bhutan''s diplomatic protection.', null, '[{"point": "Honest assessment: the killing by private protesters is not, by itself, an act of Noland; she must show Noland failed in due diligence - no or inadequate police protection in a known danger, failure to investigate, arrest and prosecute, denial of justice", "marks": 5}, {"point": "Remedies in Noland first: criminal complaint against the attackers, civil suit for compensation against them (and against the State if its police were negligent), use of local courts - exhaustion of local remedies", "marks": 4}, {"point": "Then ask the Royal Government of Bhutan (Ministry of Foreign Affairs) to take up the claim by diplomatic protection: negotiation, demand for investigation, apology, compensation; arbitration/ ICJ only with Noland''s consent; human rights bodies if Noland is a party (ICCPR right to life - duty to investigate)", "marks": 4}, {"point": "Weak points to prepare for: Dawa ignored warnings (contribution may reduce compensation); gather evidence - press credentials, witnesses, police deployment, medical and investigation reports; UN/ press-freedom organisations can add pressure (journalists'' safety)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["ILC Articles on State Responsibility and diplomatic protection given as standard textbook statements: legal expert to confirm."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Law", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-law2011-case1', 2, null, null, (select id from public.specialisations where code = 'law'), null)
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
  values ('ME', 'passage', 'Case Study 2
Mr. Karma, while walking along the footpath of Thimphu Town at dusk, fell into a pit dug by the road workers during the daytime under the supervision of the Department of Roads.
Both the Road Act 2011 and the Municipal Act provide that: “If a pit is dug while constructing a road, the warning sign shall be posted at the site”.
There was no such warning sign posted at the site.
Karma does not know what kind of legal action to pursue and against whom, and he approaches you for legal advice. Give reasons for your answers.

1. Can Karma initiate criminal prosecution? (7 marks)', 'Karma cannot himself prosecute in the usual way: in Bhutan criminal cases are prosecuted by the State through the Office of the Attorney General after investigation by the Royal Bhutan Police. What he can do is lodge a complaint with the police, who will investigate and forward the case to the OAG if an offence appears to have been committed.
Whether there is an offence depends on the fault. Leaving an open pit on a public footpath without the warning sign required by law could amount to an offence of negligence or reckless endangerment causing bodily injury under the Penal Code of Bhutan 2004, if the person responsible (for example the supervising engineer, foreman or contractor) was aware of the risk and disregarded it, or grossly failed to perceive it. Criminal liability is personal and needs proof beyond reasonable doubt; minor carelessness usually does not lead to prosecution.
So Karma may initiate the process by reporting to the police, but the decision to charge rests with the police and the OAG. His more practical remedy is a civil claim for compensation for his injuries and losses.', null, '[{"point": "Crimes are prosecuted by the State (Office of the Attorney General) on a police report; Karma can lodge a complaint/ FIR with the Royal Bhutan Police - he does not prosecute himself (private prosecution only where the law allows)", "marks": 3}, {"point": "Possible offence: failure to post the required sign may be criminal negligence/ reckless endangerment causing injury under the Penal Code of Bhutan 2004 if the culpable person consciously disregarded a substantial risk; only if injury is serious and fault is gross; liability is personal (supervisor/ contractor)", "marks": 3}, {"point": "Conclusion: yes, he may report the matter; whether charges follow is for the police and OAG; the main remedy is civil compensation", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 7,
    756, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan-specific law (Penal Code negligence/ reckless endangerment offences, Road Act 2013 and Thromde Rules on signs at road works, suing a Government agency/ Thromde): legal expert to confirm."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Law", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-law2011-case2', 1, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 4.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case Study 2
Mr. Karma, while walking along the footpath of Thimphu Town at dusk, fell into a pit dug by the road workers during the daytime under the supervision of the Department of Roads.
Both the Road Act 2011 and the Municipal Act provide that: “If a pit is dug while constructing a road, the warning sign shall be posted at the site”.
There was no such warning sign posted at the site.
Karma does not know what kind of legal action to pursue and against whom, and he approaches you for legal advice. Give reasons for your answers.

2. Can Karma sue the labourers? (7 marks)', 'Technically anyone whose negligence causes injury can be sued, but suing the labourers is not advisable and would probably fail. The labourers dug the pit as ordered, during working hours and under the supervision of the Department of Roads. The statutory duty to post the warning sign is placed on those carrying out the road construction - in practice the agency or contractor in charge and its supervisors - not on individual workers.
Under the principle of vicarious liability, an employer is liable for wrongs committed by its employees in the course of their employment. The proper defendant is therefore the employer (the Department of Roads, or a contractor engaged by it). A labourer could be personally liable only if he acted outside his instructions - for example if a sign had been put up and a labourer removed it.
Practically, labourers would not have the means to pay compensation. Karma should not sue the labourers; he should claim against the Department of Roads and, where relevant, the Thromde.', null, '[{"point": "Labourers dug the pit as instructed by the Department; duty to post the sign rests on those in charge of the work (Department/ contractor/ supervisor) under the Acts, not on individual labourers", "marks": 3}, {"point": "Vicarious liability: employer answers for torts of employees in the course of employment; suing labourers is legally weak and impractical (no means to pay); possible only if a labourer was personally negligent outside instructions (e.g. removed a sign)", "marks": 3}, {"point": "Advice: do not sue the labourers; name the Department (and contractor/ Thromde) as defendants", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 7,
    756, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Law", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-law2011-case2', 2, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 4.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case Study 2
Mr. Karma, while walking along the footpath of Thimphu Town at dusk, fell into a pit dug by the road workers during the daytime under the supervision of the Department of Roads.
Both the Road Act 2011 and the Municipal Act provide that: “If a pit is dug while constructing a road, the warning sign shall be posted at the site”.
There was no such warning sign posted at the site.
Karma does not know what kind of legal action to pursue and against whom, and he approaches you for legal advice. Give reasons for your answers.

3. Can Karma sue the Department of Roads? (8 marks)', 'Yes. Karma has a good claim against the Department of Roads.
1. Breach of statutory duty: the Road Act requires a warning sign when a pit is dug during road construction. The work was carried out by road workers under the Department''s supervision and no sign was posted. The provision exists to protect road users, including pedestrians, and Karma''s injury is exactly the harm it aims to prevent.
2. Negligence: the Department owed a duty of care to people using the footpath; it breached that duty by leaving an unguarded, unmarked pit (no sign, barrier or light) overnight on a footpath in town; the breach caused Karma''s fall; and he suffered damage. The Department is also vicariously liable for its engineers, supervisors and workers, and generally for an independent contractor where the statutory duty is its own.
3. Suing the Government: under the rule of law and equality before the law (Constitution Art. 7(15)), a government agency can be sued in the courts for compensation. Karma should first write to the Department claiming compensation; if refused, he files a civil suit in the Thimphu Dzongkhag Court, where the Government will be represented by the Office of the Attorney General.
4. Defences and damages: the Department may argue contributory negligence (he walked at dusk without care), which could reduce compensation, but the absence of the mandatory sign weighs heavily against it. He can claim medical expenses, loss of income, and compensation for pain and suffering.', null, '[{"point": "Yes: the work was done under the Department''s supervision; breach of a statutory duty (warning sign mandatory under the Road Act) and negligence - duty of care to pedestrians, breach (no sign, no barrier, no light at dusk), causation, damage", "marks": 3}, {"point": "Vicarious liability for its staff/ contractors; government agencies are subject to law (rule of law, Constitution Art. 7(15) equality before law); suit through the courts - Government represented by the OAG; notice to the agency first", "marks": 3}, {"point": "Defences: contributory negligence (Karma walking at dusk, not looking) may reduce damages; remedy - medical costs, lost income, pain and suffering", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan-specific law (Penal Code negligence/ reckless endangerment offences, Road Act 2013 and Thromde Rules on signs at road works, suing a Government agency/ Thromde): legal expert to confirm."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Law", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-law2011-case2', 3, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case Study 2
Mr. Karma, while walking along the footpath of Thimphu Town at dusk, fell into a pit dug by the road workers during the daytime under the supervision of the Department of Roads.
Both the Road Act 2011 and the Municipal Act provide that: “If a pit is dug while constructing a road, the warning sign shall be posted at the site”.
There was no such warning sign posted at the site.
Karma does not know what kind of legal action to pursue and against whom, and he approaches you for legal advice. Give reasons for your answers.

4. Can Karma sue the Thimphu Municipal Corporation (Thimphu Thromde)? (8 marks)', 'Possibly yes. The Municipal Act (today the Thromde provisions under the Local Government Act 2009 and the Thromde Rules 2011) makes the Thromde responsible for town roads and footpaths, public safety in the town and the control of works within its area, and the same requirement to post a warning sign applies under that Act.
If the footpath belongs to or is maintained by Thimphu Thromde, or the Thromde permitted the road work, it had a duty to see that the work did not endanger pedestrians and that the required sign was posted. Failing to do so is a breach of its statutory duty and negligence, and it can be jointly liable with the Department of Roads. Where two bodies contribute to the same harm, Karma may claim against both and the court will apportion liability between them.
If the road and the work were entirely under the Department of Roads (for example a national highway section through town) and the Thromde had no control or role, its liability is weaker.
Advice: send written notice of claim to both the Department of Roads and the Thromde, keep evidence (photographs of the site without a sign, medical reports, bills, witnesses), and file the civil suit naming both as defendants so that the court can decide who is responsible.', null, '[{"point": "Yes, possibly: the Municipal Act (now Thromde provisions under the Local Government Act 2009/ Thromde Rules) gives the Thromde responsibility for town roads, footpaths, public safety and permits for digging; same sign requirement applies; duty to monitor works on its footpaths", "marks": 3}, {"point": "Liability if it owned/ controlled the footpath, permitted the work, or failed to ensure the sign; may be jointly liable with the Department (joint tortfeasors) - claim against both and let the court apportion", "marks": 3}, {"point": "If the work and site were entirely under the Department, the Thromde may escape; advice: name both as defendants, send notice, keep evidence (photos, medical reports, witnesses)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan-specific law (Penal Code negligence/ reckless endangerment offences, Road Act 2013 and Thromde Rules on signs at road works, suing a Government agency/ Thromde): legal expert to confirm."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Law", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-law2011-case2', 4, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Under Article 27(2) of the UN Charter, decisions of the Security Council on procedural matters are made by:', null, 'Art. 27(2): procedural decisions need any nine affirmative votes, so the veto does not apply; substantive decisions (Art. 27(3)) need nine votes including the concurring votes of the permanent members.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Consensus of all fifteen members', false, 1), ('B', 'A two-thirds majority of the General Assembly', false, 2), ('C', 'An affirmative vote of any nine members', true, 3), ('D', 'An affirmative vote of nine members including all five permanent members', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The highest decision-making body of the World Trade Organization is the:', null, 'Art. IV of the Marrakesh Agreement: the Ministerial Conference of all members meets at least once every two years and can decide on all matters; the General Council acts between its meetings.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Secretariat headed by the Director-General', false, 1), ('B', 'General Council', false, 2), ('C', 'Dispute Settlement Body', false, 3), ('D', 'Ministerial Conference', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Under Article 33 of the UN Convention on the Law of the Sea (1982), the contiguous zone may not extend beyond:', null, 'In the contiguous zone a coastal State may prevent and punish breaches of its customs, fiscal, immigration and sanitary laws; it may not extend beyond 24 nautical miles from the baselines.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '350 nautical miles from the baselines', false, 1), ('B', '24 nautical miles from the baselines', true, 2), ('C', '200 nautical miles from the baselines', false, 3), ('D', '12 nautical miles from the baselines', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The International Tribunal for the Law of the Sea is composed of:', null, 'UNCLOS Annex VI, Arts. 2-5: ITLOS has 21 independent members elected by the States Parties for nine years, with equitable geographical representation.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '18 judges elected by the Assembly of States Parties to the Rome Statute', false, 1), ('B', '9 judges appointed by the UN Secretary-General', false, 2), ('C', '21 independent members elected by the States Parties to UNCLOS', true, 3), ('D', '15 judges elected by the General Assembly and the Security Council', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The provision that ''All peoples have the right of self-determination. By virtue of that right they freely determine their political status and freely pursue their economic, social and cultural development'' appears as Article 1 of:', null, 'The two Covenants of 1966 share the same Article 1 on the right of self-determination of peoples; the UDHR has no such article.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Both the International Covenant on Civil and Political Rights and the International Covenant on Economic, Social and Cultural Rights', true, 1), ('B', 'The Universal Declaration of Human Rights only', false, 2), ('C', 'The Convention on the Elimination of All Forms of Discrimination against Women', false, 3), ('D', 'The Vienna Convention on the Law of Treaties', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
commit;

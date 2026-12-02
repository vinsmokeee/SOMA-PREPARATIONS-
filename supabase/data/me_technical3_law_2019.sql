-- ME Paper III (Technical, Law): BCSE 2019, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'law', 'Law' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'law') is null then raise exception 'unknown specialisation law'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The League of Nations established in January, 1920 had two principal organs. What are they?', null, 'Article 2 of the Covenant of the League: the League acted through an Assembly and a Council, with a permanent Secretariat (an administrative organ).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Law", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'General Assembly and Security Council', false, 1), ('B', 'Assembly and Council', true, 2), ('C', 'Trusteeship Council and General Assembly', false, 3), ('D', 'Council and Secretariat', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is an event(s) leading to the establishment of the United Nations?', null, 'The Declaration of St James''s Palace (1941), the Declaration by United Nations (1942) and the Moscow Declaration (1943) all led to the UN.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Law", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'United Nations Declaration (1942)', false, 1), ('B', 'Moscow Declaration (1943)', false, 2), ('C', 'All of the Above.', true, 3), ('D', 'Declaration of St. James Palace (1941)', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The United Nations Conference on International Organisation (UNCIO) is known as', null, 'The UN Conference on International Organization met at San Francisco (April-June 1945) and adopted the Charter.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Law", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Dumbarton Oaks Conference (1944)', false, 1), ('B', 'New York Conference', false, 2), ('C', 'Yalta Conference', false, 3), ('D', 'San Francisco Conference (1945)', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is not a principle of the United Nations laid down under Article 2 of the UN Charter?', null, 'Article 2 lists sovereign equality, good faith, peaceful settlement, non-use of force, assistance to the UN, etc.; there is no ''inter-generational principle''.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Law", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The inter-generational principle.', true, 1), ('B', 'The principle of sovereign equality.', false, 2), ('C', 'The principle of peaceful settlement of international disputes.', false, 3), ('D', 'The principle of assistance to the United Nations.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is an outcome of the Earth Summit?', null, 'The Rio Earth Summit (1992) adopted Agenda 21, and the UNFCCC and the Convention on Biological Diversity were opened for signature there.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Law", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Convention on Biological Diversity.', false, 1), ('B', 'Agenda 21.', false, 2), ('C', 'Climate Change Convention (UN Framework Convention on Climate Change).', false, 3), ('D', 'All of the above.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is true when it concerns to the voting system in the General Assembly of the United Nations?', null, 'Article 18(1) of the UN Charter: each member of the General Assembly has one vote.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Law", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'None of the above.', false, 1), ('B', 'Each member gets only one vote.', true, 2), ('C', 'An original member gets two votes and a subsequent member get only one vote.', false, 3), ('D', 'Each member gets three votes.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Who elects non-permanent members of the Security Council and for a term of how many years?', null, 'Article 23(2): the non-permanent members are elected by the General Assembly for a term of two years.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Law", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Security Council, for two years.', false, 1), ('B', 'Security Council, for three years.', false, 2), ('C', 'General Assembly, for two years.', true, 3), ('D', 'General Assembly, for three years.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What was the judicial organ established by the League of Nations?', null, 'The Permanent Court of International Justice (1922-1946) was the League''s court; the ICJ replaced it under the UN Charter.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Law", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'International Court of Justice.', false, 1), ('B', 'Permanent Court of Arbitration.', false, 2), ('C', 'Permanent Court of International Justice.', true, 3), ('D', 'None of the above.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following statement is FALSE when it concerns the International Court of Justice?', null, 'A candidate needs an absolute majority in BOTH the General Assembly and the Security Council (ICJ Statute Article 10), not unanimous support; the other statements are true (Articles 3, 8).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Law", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Those candidates who obtain unanimous support of the General Assembly and the Security Council are considered as elected as the members of the Court.', true, 1), ('B', 'A State shall not have two members of the Court.', false, 2), ('C', 'Judges are to be elected by the General Assembly and by the Security Council independently, but simultaneously.', false, 3), ('D', 'It consists of fifteen judges.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Who was the first President of the International Court of Justice?', null, 'José Gustavo Guerrero of El Salvador was the first President of the ICJ (1946); Basdevant followed in 1949.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Law", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Judge Guerrero', true, 1), ('B', 'Nagendra Singh', false, 2), ('C', 'Judge Basdevant', false, 3), ('D', 'Judge Gilbert Guillaume', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'When can the International Court of Justice adjudicate a dispute?', null, 'The ICJ decides contentious cases only with the States'' consent: by special agreement in a particular case or by declarations accepting its compulsory jurisdiction (Article 36(1) and (2) of the Statute).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Law", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'When consented to by both the disputants to the jurisdiction of the ICJ in a particular case.', false, 1), ('B', 'When one State files a case.', false, 2), ('C', 'When the States generally recognise the compulsory jurisdiction of the ICJ.', false, 3), ('D', 'Both (b) and (d).', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which agency or organisation became the first specialised agency of the United Nations?', null, 'The ILO (1919) became the first specialised agency of the United Nations in 1946.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Law", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'World Health Organisation (WHO).', false, 1), ('B', 'International Labour Organisation (ILO).', true, 2), ('C', 'International Bank for Reconstruction and Development (IBRD).', false, 3), ('D', 'United Nations Educational, Scientific and Cultural Organisation (UNESCO).', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'World Bank is also known as?', null, '''World Bank'' is the name commonly used for the IBRD (with IDA); the IMF is a separate institution.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Law", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Combination of International Finance Corporation (IFC), International Development Association (IDA), International Monetary Fund (IMF) and International Bank for Reconstruction and Development (IBRD)', false, 1), ('B', 'International Monetary Fund (IMF)', false, 2), ('C', 'None of the above.', false, 3), ('D', 'International Bank for Reconstruction and Development (IBRD)', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'International Finance Corporation (IFC) is aimed at', null, 'The IFC invests in productive private enterprises with private investors and without a government guarantee (IFC Articles, Article I).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Law", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'promoting international monetary co-operation and the expansion of international trade.', false, 1), ('B', 'encouraging the development of productive facilities and resources to member governments and to government agencies or private enterprises under governmental guarantee.', false, 2), ('C', 'assisting in the reconstruction and development of members by facilitating the investment of capital for productive purposes including the restoration of economies destroyed or disrupted by war.', false, 3), ('D', 'investing funds in productive private enterprises, in association with private investors and without government guarantee.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'World Intellectual Property Organisation (WIPO) replaced', null, 'WIPO (1967 Convention, in force 1970) replaced BIRPI, the joint secretariat of the Paris and Berne Unions.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Law", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The International Union for the Protection of Literary and Artistic Works (The Berne Union).', false, 1), ('B', 'The International Union for the Protection of Industrial Property (The Paris Union).', false, 2), ('C', 'The United International Bureaux for the Protection of Intellectual Property (BIRPI).', true, 3), ('D', 'United Nations Organisation for the Protection of Intellectual Property.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Geneva Gas Protocol for the prohibition of the Use in War of Asphyxiating, Poisonous or Other Gases, and of Bacteriological Methods of Warfare was concluded under the auspices of', null, 'The 1925 Geneva Gas Protocol was adopted at a conference held under the auspices of the League of Nations.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Law", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Treaty of Versailles', false, 1), ('B', 'The League of Nations', true, 2), ('C', 'United Nations', false, 3), ('D', 'Treaty Westphalia', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The maxim nullum crimen sine lege, nulla poena sine lege stands for', null, 'No crime and no punishment without a pre-existing law: conduct is punishable only if a law made it a crime, with a penalty, when it was done.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Law", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'no punishment for acts committed in self-defence.', false, 1), ('B', 'no punishment without a pre-existing law.', true, 2), ('C', 'no punishment for wrong one did not commit.', false, 3), ('D', 'no punishment until proven guilty.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Charter of the International Military Tribunal (Nuremberg Trial) allowed to the trial against which of the following?', null, 'Article 6 of the Nuremberg Charter gave jurisdiction over crimes against peace, war crimes and crimes against humanity.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Law", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Crime against peace', false, 1), ('B', 'Crimes against humanity', false, 2), ('C', 'War crimes', false, 3), ('D', 'All of the above.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The United Nations Conference on the Human Environment (1972) was held at', null, 'The UN Conference on the Human Environment was held in Stockholm in June 1972.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Law", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Stockholm', true, 1), ('B', 'Nairobi', false, 2), ('C', 'New York', false, 3), ('D', 'Tokyo', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Second United Nations Conference on Human Settlements (HABITAT-II, 1996) is known as', null, 'HABITAT II (Istanbul, 1996) was popularly called the City Summit.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Law", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Nairobi Declaration', false, 1), ('B', 'Basel Convention', false, 2), ('C', 'City Summit', true, 3), ('D', 'Stockholm conference', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Earth Summit is known as', null, 'The Rio Earth Summit (1992) was the United Nations Conference on Environment and Development (UNCED).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Law", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Conference of Plenipotentiaries in Vienna', false, 1), ('B', 'New York Conference', false, 2), ('C', 'Conference of Plenipotentiaries in Basel', false, 3), ('D', 'United Nations Conference on Environment and Development', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Convention on Biodiversity (1992) was adopted in', null, 'The agreed text of the Convention on Biological Diversity was adopted at Nairobi on 22 May 1992 and opened for signature at Rio in June 1992.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Law", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Kyoto', false, 1), ('B', 'New York', false, 2), ('C', 'Nairobi', true, 3), ('D', 'Johannesburg', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Genocide Convention (The Convention on the Prevention and Punishment of Genocide) was adopted on', null, 'The Genocide Convention was adopted by the General Assembly on 9 December 1948 (in force 12 January 1951).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Law", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'November 21, 1947', false, 1), ('B', 'December 11, 1946', false, 2), ('C', 'January 12, 1951', false, 3), ('D', 'December 9, 1948', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The International Criminal Court is established by _____________ on July 17, 1998.', null, 'The ICC was established by the Rome Statute adopted on 17 July 1998.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Law", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Paris Convention', false, 1), ('B', 'Rome Statute', true, 2), ('C', 'New York Convention', false, 3), ('D', 'Berne Convention', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The seat of International Criminal Court is at', null, 'The seat of the ICC is The Hague, the Netherlands (Rome Statute Article 3).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Law", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M31', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M31' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Paris', false, 1), ('B', 'The Hague', true, 2), ('C', 'Geneva', false, 3), ('D', 'Rome', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M31';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The first President of the International Criminal Court established in 1998 is', null, 'Judge Philippe Kirsch of Canada was the first President of the ICC (2003).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Law", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M32', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M32' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Judge Gilbert Guillaume', false, 1), ('B', 'Judge Basdevant', false, 2), ('C', 'Judge Guerrero', false, 3), ('D', 'Philippe Kirsch', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M32';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The post of UN High Commissioner for Human Rights was created by the UN General Assembly on', null, 'General Assembly resolution 48/141 of 20 December 1993 created the post of High Commissioner for Human Rights.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Law", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M35', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M35' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'December 20, 1993', true, 1), ('B', 'June 21, 1946', false, 2), ('C', 'February 12, 1946', false, 3), ('D', 'December 10, 1948', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M35';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Office of the UN High Commissioner for Human Rights is located at', null, 'OHCHR is headquartered in Geneva (with an office in New York).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Law", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M36', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M36' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Geneva', true, 1), ('B', 'Paris', false, 2), ('C', 'New York', false, 3), ('D', 'The Hague', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M36';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Who was the first UN High Commissioner of Human Rights?', null, 'José Ayala Lasso of Ecuador was the first UN High Commissioner for Human Rights (1994).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Law", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M37', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M37' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Franklin D. Roosevelt', false, 1), ('B', 'None of the above.', false, 2), ('C', 'Jose Ayala Lasso', true, 3), ('D', 'Kofi Annan', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M37';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which Article of UDHR lays down limitations to rights and freedoms?', null, 'UDHR Article 29(2) allows only limitations determined by law to secure respect for the rights of others and meet just requirements of morality, public order and general welfare.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Law", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M39', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M39' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Article 22', false, 1), ('B', 'None of the above.', false, 2), ('C', 'Article 29', true, 3), ('D', 'Article 30', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M39';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The General Assembly adopted International Covenant on Civil and Political Rights, and International Covenant on Economic, Social and Cultural Rights on', null, 'Both Covenants were adopted by General Assembly resolution 2200A (XXI) on 16 December 1966.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Law", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M40', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M40' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'December 19, 1966', false, 1), ('B', 'December 16, 1966', true, 2), ('C', 'July 11, 1991', false, 3), ('D', 'December 15, 1948', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M40';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The implementation procedure under the Covenant on Civil and Political Rights is carried on by the Human Rights Committee consisting of', null, 'ICCPR Article 28: the Human Rights Committee consists of eighteen members.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Law", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M41', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M41' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'twenty-five members.', false, 1), ('B', 'fifteen members.', false, 2), ('C', 'eighteen members.', true, 3), ('D', 'twenty members.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M41';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Convention on the Elimination of All Forms of Discrimination Against Women (1979) is also known as', null, 'CEDAW is often described as an international bill of rights for women.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Law", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M42', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M42' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'International Convention on the Rights of Women', false, 1), ('B', 'None of the above.', false, 2), ('C', 'International Bill of Rights of Women', true, 3), ('D', 'International Covenant on the Rights of Women', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M42';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Convention on the Rights of the Child came into force on', null, 'The CRC was adopted on 20 November 1989 and entered into force on 2 September 1990.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Law", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M43', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M43' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'October 7, 1999', false, 1), ('B', 'September 2, 1990', true, 2), ('C', 'December 18, 1979', false, 3), ('D', 'November 20, 1989', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M43';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What are the two Optional Protocols to the Convention on the Rights of the Child, adopted on May 25, 2000 in New York?', null, 'The two 2000 Optional Protocols are on the involvement of children in armed conflict and on the sale of children, child prostitution and child pornography.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Law", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M44', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M44' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'None of the above.', false, 1), ('B', 'Optional Protocol on the Involvement of Children in Armed Conflict and Optional Protocol on the Sale of Children, Child Prostitution and Child Pornography.', true, 2), ('C', 'Optional Protocol on the Committee on the Rights of Child and Optional Protocol on the Involvement of Children in Armed Conflict.', false, 3), ('D', 'Optional Protocol on the Committee on the Rights of Child and Optional Protocol on the Sale of Children, Child Prostitution and Child Pornography.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M44';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Bhutan established the Bhutan Red Cross Society by adoption of the Bhutan Red Cross Society Act in', null, 'The Bhutan Red Cross Society Act was enacted by Parliament in 2016 (enactment clause dated 5 December 2016); royal assent and the Society''s launch followed in 2017.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Law", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M46', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M46' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2016', true, 1), ('B', '2018', false, 2), ('C', '2015', false, 3), ('D', '2017', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M46';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In 1899, the Peace Conference at the Hague was convened on the personal initiative of', null, 'The 1899 Hague Peace Conference was convened on the initiative of Tsar (Emperor) Nicholas II of Russia.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Law", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M47', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M47' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Dutch Prime Minister Nicolaas Gerard Pierson', false, 1), ('B', 'The Emperor Nicholas II of Russia', true, 2), ('C', 'US President Roosevelt', false, 3), ('D', 'French President Émile Loubet', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M47';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The top-most decision-making body of WTO is', null, 'The Ministerial Conference, meeting at least once every two years, is the WTO''s top decision-making body (Marrakesh Agreement Article IV).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Law", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M48', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M48' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Ministerial Conference', true, 1), ('B', 'General Assembly', false, 2), ('C', 'None of the above.', false, 3), ('D', 'General Council', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M48';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Bhutan ratified the United Nations Convention against Corruption on', null, 'Bhutan signed UNCAC on 15 September 2005 and deposited its instrument of ratification at the UN on 21 September 2016.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Law", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M50', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M50' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'September 21, 2016', true, 1), ('B', 'September 15, 2005', false, 2), ('C', 'September 21, 2017', false, 3), ('D', 'September 15, 2006', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M50';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Describe some of the weaknesses of the League of Nations.', 'The League of Nations (1920-1946) failed to keep the peace for several reasons:
1. Membership was never universal: the United States, whose President Wilson proposed it, never joined; Germany (1933), Japan (1933) and Italy (1937) withdrew; the Soviet Union joined only in 1934 and was expelled in 1939. Without the great powers the League lacked authority.
2. The unanimity rule: most decisions of the Assembly and the Council needed the agreement of all members present, so one State could block action.
3. No armed force: the League had no army of its own and depended on members to provide forces, which they would not do.
4. Weak sanctions: economic sanctions under Article 16 were left to each member to apply and were applied half-heartedly (e.g. oil was not included in the sanctions against Italy).
5. Gaps in the Covenant: it did not outlaw war altogether - States only had to submit disputes to arbitration or the Council and wait three months before going to war (Article 12).
6. Politics: it was dominated by Britain and France, who put their own interests first, and it was linked to the unpopular Treaty of Versailles.
Result: it failed to act against Japan in Manchuria (1931), Italy in Abyssinia (1935-36) and German rearmament and expansion, and could not prevent the Second World War. The UN Charter tried to correct these weaknesses (binding Security Council decisions, Article 2(4) ban on force, great-power participation).', null, '[{"point": "Membership: not universal - the United States never joined; Germany, Japan and Italy left; the USSR joined late and was expelled (1939) (1.5)", "marks": 1.5}, {"point": "Structure: unanimity rule in the Assembly and the Council; no armed force of its own; sanctions under Article 16 weak and voluntary; members not obliged to act (1.5)", "marks": 1.5}, {"point": "Legal/ political: war not outlawed fully (cooling-off period, Article 12); dominated by Britain and France and seen as tied to the Versailles settlement; failed in Manchuria (1931), Abyssinia (1935-36), German rearmament - could not prevent the Second World War (2)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Law", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'S1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'S1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Can the General Assembly of the United Nations admit new members without the recommendation of the Security Council? Explain briefly, the procedure and criteria for admitting a new member to the United Nations.', 'No. Under Article 4(2) of the UN Charter, admission of a State to membership ''will be effected by a decision of the General Assembly upon the recommendation of the Security Council''. In its advisory opinion on the Competence of the General Assembly for the Admission of a State to the United Nations (1950), the International Court of Justice held that both steps are required: the General Assembly cannot admit a State if the Security Council has not made a recommendation, for example when the recommendation has been vetoed.
Criteria (Article 4(1)): membership is open to (1) States (2) that are peace-loving, (3) accept the obligations contained in the Charter and (4) are, in the judgement of the Organization, able and willing to carry out these obligations. In its 1948 advisory opinion (Conditions of Admission of a State to Membership), the ICJ held that these conditions are exhaustive - a member may not make its vote depend on other conditions.
Procedure: (1) the State sends an application to the Secretary-General with a formal declaration that it accepts the obligations of the Charter; (2) the Secretary-General passes it to the Security Council, which normally refers it to its Committee on the Admission of New Members; (3) the Security Council adopts a recommendation - a substantive decision needing nine affirmative votes with no negative vote of a permanent member; (4) the General Assembly decides on admission by a two-thirds majority of members present and voting (an ''important question'', Article 18(2)); (5) membership takes effect on the date the General Assembly adopts the resolution. Bhutan, for example, was admitted in this way in 1971.', null, '[{"point": "No: Article 4(2) - admission by a decision of the General Assembly upon the recommendation of the Security Council; ICJ advisory opinion 1950 (Competence of the General Assembly for the Admission of a State) - GA cannot admit without a favourable SC recommendation (1.5)", "marks": 1.5}, {"point": "Criteria (Article 4(1)): a State, peace-loving, accepts the obligations of the Charter, able and willing to carry them out; ICJ 1948 advisory opinion - the conditions are exhaustive (1.5)", "marks": 1.5}, {"point": "Procedure: application to the Secretary-General with a declaration accepting the Charter obligations; Security Council (Committee on the Admission of New Members) considers it - recommendation needs 9 votes with no veto of a permanent member; General Assembly decides by two-thirds majority of members present and voting (Article 18(2)); membership from the date of the GA resolution (2)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Law", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'S2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'S2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Do you think that UDHR, ICCPR and ICESCR had any influence in drafting of the Bhutan’s Constitution? Why?', 'Yes. Although Bhutan has not ratified the ICCPR or the ICESCR, the Constitution of 2008 clearly reflects the standards of the International Bill of Human Rights, for three reasons. First, Bhutan has been a UN member since 1971 and has endorsed the UDHR as a common standard; it is also a party to human rights treaties such as the CRC and CEDAW. Second, the drafting committee studied the constitutions of many countries, which themselves are built on these instruments. Third, the content of the Constitution shows the influence:
- Article 7 (Fundamental Rights) protects mainly civil and political rights found in the UDHR and ICCPR: the right to life, liberty and security of person; freedom of speech, opinion and expression; freedom of thought, conscience and religion; equality before the law and equal protection; freedom from torture and cruel, inhuman or degrading treatment; the presumption of innocence and the right to consult a lawyer; protection of privacy; freedom of peaceful assembly and association; the right to vote; freedom of movement; and the right to equal pay for work of equal value. As in the UDHR (Article 29), these rights may be limited by law for specified purposes.
- Article 9 (Principles of State Policy) reflects the economic, social and cultural rights of the UDHR and ICESCR: free education up to tenth standard (Article 9(16)), free access to basic public health services, the right to work in just and favourable conditions and an adequate standard of living - but framed as goals the State shall strive for, which mirrors the progressive realisation in the ICESCR.
At the same time, the Constitution adapts these ideas to Bhutan: rights are linked to fundamental duties (Article 8), and the Constitution adds Gross National Happiness, the protection of culture and the environment. So the international instruments influenced the drafting, but the result is distinctly Bhutanese.', null, '[{"point": "Position: yes - they influenced the Constitution even though Bhutan is not a party to the two Covenants (UDHR as a common standard; Bhutan a UN member since 1971; drafters studied many constitutions and international instruments) (1)", "marks": 1}, {"point": "Civil and political rights in Article 7 (Fundamental Rights) mirror UDHR/ ICCPR: life, liberty and security; freedom of speech, opinion and expression, thought, conscience and religion; equality before the law; no torture or cruel punishment; presumption of innocence and fair trial; privacy; peaceful assembly and association; vote; movement (2)", "marks": 2}, {"point": "Economic, social and cultural aims in Article 9 (Principles of State Policy) mirror UDHR/ ICESCR: free education, free basic public health services, right to work/ fair conditions, adequate standard of living; but framed as State policy, with a Bhutanese character (GNH, fundamental duties, culture and environment) (2)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Law", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'S3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'S3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Briefly explain different sources of International Law in light of the Article 38 of the Statute of the International Court of Justice.', 'Article 38(1) of the Statute of the ICJ, generally regarded as the authoritative list of the sources of international law, directs the Court to apply:
(a) International conventions, whether general or particular, establishing rules expressly recognised by the contesting States - treaties are binding on the States that are parties to them (pacta sunt servanda); e.g. the UN Charter, the Vienna Conventions, UNCLOS.
(b) International custom, as evidence of a general practice accepted as law - it has two elements: consistent and general State practice, and opinio juris (the belief that the practice is legally required), as explained in the North Sea Continental Shelf cases (1969). Custom binds all States, except a persistent objector; e.g. diplomatic immunity, the prohibition of the use of force.
(c) The general principles of law recognised by civilised nations - principles common to the main legal systems, used to fill gaps: good faith, estoppel, res judicata, the duty to make reparation for a breach (Chorzow Factory, PCIJ 1928).
(d) Subject to Article 59, judicial decisions and the teachings of the most highly qualified publicists of the various nations, as subsidiary means for the determination of rules of law - they help to identify and explain the law but do not create it; under Article 59 a decision binds only the parties to that case, so there is no binding precedent, although the Court follows its earlier decisions in practice.
Article 38(2) adds that the Court may decide a case ex aequo et bono (on the basis of fairness) if the parties agree. Article 38 sets no formal hierarchy between treaties and custom (although peremptory norms - jus cogens - prevail); in practice treaties are applied first as the more specific rule. Resolutions of the UN General Assembly, the work of the International Law Commission and ''soft law'' are not formal sources but can be evidence of custom or of opinio juris.', null, '[{"point": "Article 38(1)(a) international conventions (treaties), general or particular, establishing rules expressly recognised by the contesting States; binding on parties (pacta sunt servanda) (1)", "marks": 1}, {"point": "Article 38(1)(b) international custom as evidence of a general practice accepted as law - State practice + opinio juris (North Sea Continental Shelf 1969) (1)", "marks": 1}, {"point": "Article 38(1)(c) general principles of law recognised by civilised nations - e.g. good faith, res judicata, estoppel, reparation for a breach (Chorzow Factory) (1)", "marks": 1}, {"point": "Article 38(1)(d) judicial decisions and teachings of the most highly qualified publicists as subsidiary means for determining rules, subject to Article 59 (no binding precedent) (1)", "marks": 1}, {"point": "Article 38(2) ex aequo et bono if the parties agree; no formal hierarchy (jus cogens aside); other material sources - UNGA resolutions, ILC work, soft law (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Law", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'S4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'S4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
On 13 November 2002, the Convention on International Trade in Endangered Species of Wild Fauna and Flora (“CITES”) entered into force for Bhutan after acceding to it on 15 August 2002.
Sangay is a businessman at Gelephu in Sarpang Dzongkhag. He runs an automobile business of importing Indian-manufactured or collaborated vehicles and parts. While talking with one of his suppliers in India, he found that the species of a wild Dove (bird) found in Bhutan has a medicinal value that could cure AIDS. He also found that a gram of dried Dove meat fetches Nu. 6000. Sangay started to hunt wild Doves and export the meat to India through his suppliers in India. However, he did not possess a trade license to do this export business. On 30 June 2019, the Bhutan Agriculture and Food Regulatory Authority (BAFRA) intercepted Sangay with dried Dove meat at Gelephu Border Gate. BAFRA reported the matter to the Department of Forest and Park Services of the Ministry of Agriculture and Forest, where they found that species of the Dove is listed on Appendix I of the CITES as a species threatened with extinction.
The Ministry referred the matter to the Royal Bhutan Police (RBP). On 5 July 2019, the RBP arrested Sangay for violating the Article II of CITES. After investigation, the RBP referred the case for prosecution to the Office of Attorney General (OAG).
You are an Attorney at the OAG, and you are assigned to prepare the charge-sheet against Sangay. You are confronted with different legal issues.

1. Examine the constitutionality of convicting Sangay directly under CITES. (6 marks)', 'CITES binds Bhutan: Bhutan acceded on 15 August 2002 and the Convention entered into force for Bhutan on 13 November 2002. It was accepted before the 2008 Constitution, and laws and obligations in force at that time continue unless inconsistent with the Constitution; under Article 10(25), read with the Rules of Procedure for Treaty Making 2016, treaties acceded to by the Government and ratified by Parliament are enforced as law. However, the Constitution is the supreme law (Article 1), so any prosecution must also meet its requirements.
Can Sangay be convicted directly under CITES? Very doubtful:
1. CITES is addressed to States, not to individuals. Article II only sets out the fundamental principles (Appendix I species may be traded only in exceptional circumstances under strict regulation), and Article VIII requires each Party to ''take appropriate measures to enforce'' the Convention, ''including measures to penalize trade in, or possession of'' illegally traded specimens and to confiscate them. CITES therefore expects each State to create offences in its own law; it is not self-executing as criminal law.
2. CITES defines no crime for individuals and prescribes no punishment. Convicting and sentencing a person directly under it would breach the principle of legality - nullum crimen, nulla poena sine lege - which requires that the offence and the penalty be clearly laid down in law before the act. It would also breach the rights to due process and a fair trial protected by Article 7 of the Constitution.
3. A court could not fix a sentence, and the charge would be open to a constitutional challenge.
Conclusion: a charge ''for violating Article II of CITES'' alone is unconstitutional and likely to fail. The OAG should charge Sangay under the domestic laws that give effect to CITES (forest and wildlife law, Penal Code, trade and customs laws), citing CITES only as supporting context and to show that the species is protected.', null, '[{"point": "Status of CITES: acceded 2002 (before the 2008 Constitution); laws in force continue unless inconsistent; treaties are law in Bhutan when acceded by the Government and ratified by Parliament (Article 10(25), Rules of Procedure for Treaty Making 2016) - so CITES binds Bhutan, but the Constitution is supreme (Article 1) (2)", "marks": 2}, {"point": "CITES is not self-executing for crimes: Article II states principles for Parties; Article VIII obliges Parties to take measures to penalise illegal trade and confiscate specimens - it creates no offence for individuals and prescribes no penalty (2)", "marks": 2}, {"point": "Principle of legality and fair trial (nullum crimen, nulla poena sine lege; Article 7 rights to due process): a conviction directly under CITES, with no domestic offence and penalty, would be unconstitutional/ unsafe; charge under domestic law that implements CITES, using CITES as supporting context (2)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6,
    648, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Law", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-law2019-case1', 1, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.5, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.5, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
On 13 November 2002, the Convention on International Trade in Endangered Species of Wild Fauna and Flora (“CITES”) entered into force for Bhutan after acceding to it on 15 August 2002.
Sangay is a businessman at Gelephu in Sarpang Dzongkhag. He runs an automobile business of importing Indian-manufactured or collaborated vehicles and parts. While talking with one of his suppliers in India, he found that the species of a wild Dove (bird) found in Bhutan has a medicinal value that could cure AIDS. He also found that a gram of dried Dove meat fetches Nu. 6000. Sangay started to hunt wild Doves and export the meat to India through his suppliers in India. However, he did not possess a trade license to do this export business. On 30 June 2019, the Bhutan Agriculture and Food Regulatory Authority (BAFRA) intercepted Sangay with dried Dove meat at Gelephu Border Gate. BAFRA reported the matter to the Department of Forest and Park Services of the Ministry of Agriculture and Forest, where they found that species of the Dove is listed on Appendix I of the CITES as a species threatened with extinction.
The Ministry referred the matter to the Royal Bhutan Police (RBP). On 5 July 2019, the RBP arrested Sangay for violating the Article II of CITES. After investigation, the RBP referred the case for prosecution to the Office of Attorney General (OAG).
You are an Attorney at the OAG, and you are assigned to prepare the charge-sheet against Sangay. You are confronted with different legal issues.

2. Describe the relationship of Bhutan’s municipal (national) law with international law. Is Bhutan dualist or monist nation? (7 marks)', 'Theory: under monism, international law and national law form one legal order; a ratified treaty becomes part of national law automatically and can be applied by the courts (and in some systems prevails over national law). Under dualism, the two are separate systems; a treaty binds the State internationally but has effect in national courts only after it is transformed or incorporated into national law by the legislature.
Bhutan''s position:
1. The Constitution is the supreme law of Bhutan (Article 1); any law or treaty obligation inconsistent with it cannot be applied by Bhutanese courts.
2. Under Article 10(25), read with the Rules of Procedure for Treaty Making 2016, international conventions, covenants and treaties are enforced as law in Bhutan only when they have been acceded to by the Government and ratified by Parliament; treaties that are legislative in nature or change domestic law require parliamentary ratification. The executive alone cannot make a treaty part of national law.
3. In practice Bhutan gives effect to treaties by enacting laws - for example the Child Care and Protection Act 2011 implements the Convention on the Rights of the Child, and forest and wildlife law covers CITES-listed species.
4. Internationally, Bhutan remains bound by its treaties whatever its national law says - a State may not invoke its internal law to justify failure to perform a treaty (Vienna Convention on the Law of Treaties, Article 27).
Conclusion: Bhutan is best described as a dualist State with some monist features: a treaty needs parliamentary ratification before it is enforced as law, and criminal and other provisions that are not self-executing need implementing legislation; once ratified, a treaty can be applied as law insofar as it is consistent with the Constitution and is capable of direct application. (Some writers call this a ''hybrid'' approach; the answer should give reasons either way.)', null, '[{"point": "Theories: monism - one legal order, treaties apply directly in national courts (often with primacy); dualism - two separate systems, treaty must be transformed/ incorporated by national legislation before courts apply it (2)", "marks": 2}, {"point": "Bhutan: Constitution supreme (Article 1) - treaties inconsistent with it cannot be applied; treaties become enforceable as law only after accession by the Government and ratification by Parliament (Article 10(25), Rules of Procedure for Treaty Making 2016); national laws implement treaties (e.g. Child Care and Protection Act 2011 for the CRC) (3)", "marks": 3}, {"point": "Conclusion with reasons: essentially dualist (needs parliamentary ratification; criminal provisions need domestic legislation), with monist features once ratified (treaty ''enforced as law''); international law still binds Bhutan internationally - cannot rely on domestic law to breach a treaty (VCLT Article 27) (2)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 7,
    756, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Law", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-law2019-case1', 2, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 4.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
On 13 November 2002, the Convention on International Trade in Endangered Species of Wild Fauna and Flora (“CITES”) entered into force for Bhutan after acceding to it on 15 August 2002.
Sangay is a businessman at Gelephu in Sarpang Dzongkhag. He runs an automobile business of importing Indian-manufactured or collaborated vehicles and parts. While talking with one of his suppliers in India, he found that the species of a wild Dove (bird) found in Bhutan has a medicinal value that could cure AIDS. He also found that a gram of dried Dove meat fetches Nu. 6000. Sangay started to hunt wild Doves and export the meat to India through his suppliers in India. However, he did not possess a trade license to do this export business. On 30 June 2019, the Bhutan Agriculture and Food Regulatory Authority (BAFRA) intercepted Sangay with dried Dove meat at Gelephu Border Gate. BAFRA reported the matter to the Department of Forest and Park Services of the Ministry of Agriculture and Forest, where they found that species of the Dove is listed on Appendix I of the CITES as a species threatened with extinction.
The Ministry referred the matter to the Royal Bhutan Police (RBP). On 5 July 2019, the RBP arrested Sangay for violating the Article II of CITES. After investigation, the RBP referred the case for prosecution to the Office of Attorney General (OAG).
You are an Attorney at the OAG, and you are assigned to prepare the charge-sheet against Sangay. You are confronted with different legal issues.

3. Examine if there are Bhutanese laws that can be used to convict Sangay of a crime committed under CITES. (7 marks)', 'Yes. Although CITES itself cannot be the basis of a conviction, Bhutanese laws in force on 30 June 2019 cover Sangay''s conduct:
1. Forest and Nature Conservation Act of Bhutan 1995 (in force in 2019; it has since been replaced by the Forest and Nature Conservation Act 2023) and its Rules: the Act lists totally protected wild animals in Schedule I and makes it an offence to hunt, kill, capture, possess, sell or export protected wildlife or its parts without authorisation, with fines, imprisonment and confiscation of the wildlife products and equipment. If the dove species is listed as protected (or wild birds generally require a permit to hunt), Sangay committed offences by hunting the doves and by possessing and exporting the dried meat. The Department of Forest and Park Services'' identification of the species and its CITES Appendix I status is key evidence.
2. Penal Code of Bhutan 2004: it contains offences relating to illegal hunting and endangering protected species, and an offence of smuggling - secretly or unlawfully taking prohibited or restricted goods out of or into Bhutan. Exporting dried meat of a protected, CITES-listed species through the Gelephu gate without permits can be charged as smuggling, as well as an attempt if the export had not been completed.
3. Trade and customs law: he exported goods as a business without a trade licence and without export clearance, which are offences under Bhutan''s trade licensing and customs rules; BAFRA and customs could seize the goods.
Charge-sheet: state the facts, the offences under each Act with their sections, the evidence (BAFRA seizure report, DoFPS species identification, records of earlier exports and payments, statements of suppliers), the intent shown by the repeated trade for profit, and ask for conviction, sentence and confiscation. If the dove turns out not to be protected under Bhutanese law, there is a gap: only the licensing and customs offences would remain, which shows why CITES must be fully implemented in domestic law.', null, '[{"point": "Forest and Nature Conservation Act 1995 (in force in 2019; replaced by the 2023 Act): wild animals listed as totally protected (Schedule I) - hunting, killing, possessing or trading them or their parts without permit is an offence, with fines/ imprisonment and confiscation; plus the Forest and Nature Conservation Rules (3)", "marks": 3}, {"point": "Penal Code of Bhutan 2004: offences relating to protected species and illegal hunting, and smuggling (export of prohibited/ restricted goods across the border); attempt/ commission with intent (2)", "marks": 2}, {"point": "Trade and customs laws: exporting goods without a trade licence and export clearance; BAFRA/ customs powers to seize; charge-sheet lists offences, evidence (seizure, species identification by DoFPS, intent), and confiscation of the meat; if the dove is not a protected species under Bhutanese law, a gap exists - only licensing/ customs offences (2)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 7,
    756, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Law", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-law2019-case1', 3, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 4.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
On 13 November 2002, the Convention on International Trade in Endangered Species of Wild Fauna and Flora (“CITES”) entered into force for Bhutan after acceding to it on 15 August 2002.
Sangay is a businessman at Gelephu in Sarpang Dzongkhag. He runs an automobile business of importing Indian-manufactured or collaborated vehicles and parts. While talking with one of his suppliers in India, he found that the species of a wild Dove (bird) found in Bhutan has a medicinal value that could cure AIDS. He also found that a gram of dried Dove meat fetches Nu. 6000. Sangay started to hunt wild Doves and export the meat to India through his suppliers in India. However, he did not possess a trade license to do this export business. On 30 June 2019, the Bhutan Agriculture and Food Regulatory Authority (BAFRA) intercepted Sangay with dried Dove meat at Gelephu Border Gate. BAFRA reported the matter to the Department of Forest and Park Services of the Ministry of Agriculture and Forest, where they found that species of the Dove is listed on Appendix I of the CITES as a species threatened with extinction.
The Ministry referred the matter to the Royal Bhutan Police (RBP). On 5 July 2019, the RBP arrested Sangay for violating the Article II of CITES. After investigation, the RBP referred the case for prosecution to the Office of Attorney General (OAG).
You are an Attorney at the OAG, and you are assigned to prepare the charge-sheet against Sangay. You are confronted with different legal issues.

4. Assuming that the National Court in Bhutan refuses to try the case, can Sangay be prosecuted before the International Criminal Court? Justify your answer in light of the jurisdiction of the International Criminal Court. (10 marks)', 'No, Sangay cannot be prosecuted before the International Criminal Court.
1. Subject-matter jurisdiction: under Article 5 of the Rome Statute (1998) the ICC has jurisdiction only over ''the most serious crimes of concern to the international community as a whole'': genocide (Article 6), crimes against humanity (Article 7), war crimes (Article 8) and the crime of aggression (Article 8 bis). Illegal hunting and trade in an endangered species, or a breach of CITES, is not among them. However serious wildlife crime may be, it is a matter for national law, as CITES Article VIII itself requires.
2. Preconditions to jurisdiction: under Article 12 the ICC can act only if the crime was committed on the territory of a State Party or by a national of a State Party, or if a non-party State accepts its jurisdiction by a declaration under Article 12(3). Bhutan is not a party to the Rome Statute, and the alleged acts were committed in Bhutan by a Bhutanese national. The only other route, a referral by the UN Security Council under Chapter VII (Article 13(b)), is unrealistic here - and even then the case would have to concern an Article 5 crime.
3. Complementarity and admissibility: the ICC complements national courts (Preamble, Article 1, Article 17). It may act only when a State with jurisdiction is unwilling or unable genuinely to investigate or prosecute a crime within the ICC''s jurisdiction, and the case must be of sufficient gravity. A Bhutanese court''s refusal to try an ordinary offence does not turn it into an ICC crime.
4. Other limits: the ICC tries natural persons (Article 25) for crimes committed after the Statute entered into force on 1 July 2002 (Article 11), and the Prosecutor would have to open an investigation - none of this fits the case.
Remedy: if a Bhutanese court refused to hear the case, the OAG should appeal to the higher courts (High Court, Supreme Court) or re-frame the charges under the proper domestic laws; cooperation with India (mutual legal assistance, CITES enforcement networks) can deal with the buyers across the border.', null, '[{"point": "No - clear conclusion (1)", "marks": 1}, {"point": "Subject-matter jurisdiction (Rome Statute Article 5): only genocide, crimes against humanity, war crimes and the crime of aggression - wildlife trafficking/ CITES offences are not international crimes under the Statute (3)", "marks": 3}, {"point": "Preconditions (Article 12-13): Bhutan is not a State Party; crime on Bhutan''s territory by a Bhutanese national; jurisdiction only by Article 12(3) declaration or UN Security Council referral under Chapter VII - still only for Article 5 crimes (2)", "marks": 2}, {"point": "Complementarity and admissibility (Article 17): ICC acts only when the State is unwilling or unable genuinely to prosecute a crime within its jurisdiction, and the case is of sufficient gravity; a national court''s refusal does not give the ICC jurisdiction over a non-ICC crime (2)", "marks": 2}, {"point": "Other points: ICC tries natural persons (Article 25) for crimes after 1 July 2002 (Article 11); the remedy lies in Bhutanese law/ appeal to higher courts or extradition/ mutual legal assistance with India; CITES relies on national enforcement (2)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Law", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-law2019-case1', 4, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
During the national election, the DNT promised that they will do away with the cut-off point for admission to Class XI. This promise triggered the controversies of different sections of the Bhutanese population. Particularly, many questioned the constitutionality of raising the free education standard to Class XII.
DNT after getting elected as the Ruling Party, decided to implement this pledge even after the National Education Conference resolved not to implement the pledge. Further, the Government went ahead with implementation of the pledge without obtaining the approval of the Parliament. In other words, without tabling the Appropriation Bill in the Parliament authorising the expenditure. The Government argues that they did not have to table the Appropriation Bill for implementing the pledge because they are re-appropriating the Ministry of Education’s budget already approved by the Parliament and it is within the approved budget ceiling.
The Opposition Party approached you as a constitutional expert for your advice. Advise the Opposition Party on the following issues based on provisions of the Constitution of Bhutan and other relevant laws:

1. Whether the Government can amend or change the policy of the standard of free education unilaterally. (7 marks)', 'Advice:
1. The constitutional standard: Article 9(16) (Principles of State Policy) says the State shall provide free education to all children of school-going age up to tenth standard, ensure that technical and professional education is made generally available, and that higher education is equally accessible to all on the basis of merit. This is a minimum guarantee. Extending free education beyond Class X, by removing the Class X cut-off, goes further than the Constitution requires but does not violate it; the Constitution does not forbid the State to do more. The argument that raising the standard to Class XII is unconstitutional is therefore weak - although the merit-based access to higher education in Article 9(16) can be used to argue about how the policy is designed.
2. Who decides policy: formulating and implementing national policy is an executive function of the Government (Lhengye Zhungtshog) under Article 20, and a party may implement its election pledges. The National Education Conference is a consultative forum; its resolution is advice the Government should consider but is not legally binding.
3. Limits on ''unilateral'' action: the Government cannot spend public money on a new programme without Parliament''s authority - Article 14(3) says public money shall not be drawn from the Consolidated Fund except through appropriation in accordance with law. A policy with major financial consequences must therefore be backed by the budget approved by Parliament. It should also follow the normal policy process (consultation, cost and quality analysis, policy screening), and the Government remains answerable to Parliament, where the Opposition may question it.
Conclusion: the Government may change the free-education policy as a matter of executive policy, but it cannot implement it unilaterally in the financial sense - the funding must be approved by Parliament in accordance with law.', null, '[{"point": "Article 9(16): the State shall provide free education to all children of school-going age up to tenth standard (and make technical/ professional education available and higher education accessible on merit) - a minimum, not a ceiling; raising free education to Class XII does not violate it (2)", "marks": 2}, {"point": "Policy-making is an executive function: the Government (Lhengye Zhungtshog) formulates and implements policy (Article 20); the National Education Conference''s resolution is advisory, not legally binding (2)", "marks": 2}, {"point": "But not wholly unilateral: a policy that needs new public money requires Parliament''s approval of the budget (Article 14(3)); it must follow law, due consultation and the policy process (GNH screening, cost and quality), and remain accountable to Parliament; Opposition can question it (3)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 7,
    756, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Law", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-law2019-case2', 1, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 4.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
During the national election, the DNT promised that they will do away with the cut-off point for admission to Class XI. This promise triggered the controversies of different sections of the Bhutanese population. Particularly, many questioned the constitutionality of raising the free education standard to Class XII.
DNT after getting elected as the Ruling Party, decided to implement this pledge even after the National Education Conference resolved not to implement the pledge. Further, the Government went ahead with implementation of the pledge without obtaining the approval of the Parliament. In other words, without tabling the Appropriation Bill in the Parliament authorising the expenditure. The Government argues that they did not have to table the Appropriation Bill for implementing the pledge because they are re-appropriating the Ministry of Education’s budget already approved by the Parliament and it is within the approved budget ceiling.
The Opposition Party approached you as a constitutional expert for your advice. Advise the Opposition Party on the following issues based on provisions of the Constitution of Bhutan and other relevant laws:

2. The Government uses Section 57 of the Public Finance Act to justify their claim. Part of the Section 57 reads as: “Such revision of the Budget under section 57 (b) and (e) may be approved by the Lhengye Zhungtshog only on the recommendation of the Ministry of Finance where additional budget does not exceed the total approved budget. The Ministry Finance may authorise additional budget through technical adjustments but remaining within the total approved budget”. Section 57 (b) allows revision of the budget in case of substantial increase in costs of programmes as approved by the Lhengye Zhungtshog. Section 57 (e) allows revision of the budget to meet expenditure on an activity which is of national importance as approved by the Lhengye Zhungtshog. Advise whether the Section 57 is constitutional? And why? (10 marks)', 'Framework: Article 14(3) of the Constitution provides that public money shall not be drawn from the Consolidated Fund except through appropriation in accordance with the law. Parliament authorises expenditure through the annual Budget Appropriation Act and, when more money or new purposes are needed during the year, a Supplementary Budget Appropriation Bill (provided for in the Public Finance Act). This ''power of the purse'' is how Parliament holds the executive accountable. Under Article 1, any law inconsistent with the Constitution is void, and the Supreme Court is the guardian and final interpreter of the Constitution.
Arguments that Section 57 is constitutional:
1. It is ''law'' - Parliament itself enacted the Public Finance Act and chose to allow limited revisions; spending under it is therefore appropriation ''in accordance with the law''.
2. The revisions are capped by the total budget Parliament approved, so no money beyond Parliament''s ceiling is spent.
3. Budget flexibility (re-appropriation for cost increases or urgent national needs) is standard in public finance and necessary for government to function; safeguards exist - the Ministry of Finance must recommend and the Lhengye Zhungtshog must approve, and the Royal Audit Authority and Parliament review the accounts.
4. Laws are presumed constitutional until a court decides otherwise.
Arguments against, or limits on its use:
1. Parliament approves money for specific purposes, not just a total. Section 57(e) - ''an activity of national importance as approved by the Lhengye Zhungtshog'' - is so wide that it would let the executive move funds to new programmes Parliament never considered, emptying Article 14(3) of its meaning and amounting to excessive delegation of Parliament''s financial power.
2. Using re-appropriation to finance a major new policy with continuing costs (free education to Class XII), rather than a cost increase in an approved programme or an emergency, bypasses the supplementary budget procedure and Parliament''s scrutiny.
3. Constitutional provisions on public finance should be read strictly, and powers that reduce Parliament''s control narrowly.
Advice: Section 57 is probably constitutional on its face, because it is a law passed by Parliament and capped at the approved total, but it must be read narrowly - for genuine cost increases and urgent activities within approved purposes. Its use to fund a new, major and continuing policy without placing it before Parliament is open to challenge as unconstitutional (against Article 14(3)) or as going beyond the Act. The Opposition can raise it in Parliament and, if needed, seek a ruling of the High Court/ Supreme Court, which is the final authority on the question.', null, '[{"point": "Constitutional framework: Article 14(3) - no money drawn from the Consolidated Fund except through appropriation in accordance with law; Parliament approves the annual budget and supplementary budgets (power of the purse, accountability of the executive); Supreme Court guardian of the Constitution and laws inconsistent are void (Article 1) (3)", "marks": 3}, {"point": "Argument that Section 57 is constitutional: it is itself law made by Parliament (Public Finance Act); re-appropriation stays within the total appropriation Parliament approved; flexibility for cost increases and emergencies is normal in public finance; Ministry of Finance recommendation and Lhengye Zhungtshog approval are safeguards; presumption of constitutionality (3)", "marks": 3}, {"point": "Argument against/ limits: ''activity of national importance'' is very wide - lets the executive fund new policies Parliament never approved, moving money between purposes; defeats the purpose of appropriation by purpose and Parliament''s control; must be read narrowly; new programmes should go through a supplementary budget bill; reporting to Parliament and audit (3)", "marks": 3}, {"point": "Balanced conclusion with reasons (e.g. Section 57 constitutional on its face, but its use here to fund a new major policy without Parliament may be unconstitutional/ ultra vires); final decision for the Supreme Court/ High Court (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Law", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-law2019-case2', 2, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
During the national election, the DNT promised that they will do away with the cut-off point for admission to Class XI. This promise triggered the controversies of different sections of the Bhutanese population. Particularly, many questioned the constitutionality of raising the free education standard to Class XII.
DNT after getting elected as the Ruling Party, decided to implement this pledge even after the National Education Conference resolved not to implement the pledge. Further, the Government went ahead with implementation of the pledge without obtaining the approval of the Parliament. In other words, without tabling the Appropriation Bill in the Parliament authorising the expenditure. The Government argues that they did not have to table the Appropriation Bill for implementing the pledge because they are re-appropriating the Ministry of Education’s budget already approved by the Parliament and it is within the approved budget ceiling.
The Opposition Party approached you as a constitutional expert for your advice. Advise the Opposition Party on the following issues based on provisions of the Constitution of Bhutan and other relevant laws:

3. Advise the Opposition Party on the policy and legal implication of the Government’s unilateral decision to change the policy and implement the programmes related to the said policy without the budget approval of the Parliament. (7 marks)', 'Legal implications:
1. Expenditure on the new programme without Parliament''s appropriation may breach Article 14(3) of the Constitution (no money from the Consolidated Fund except through appropriation in accordance with law) and the Public Finance Act, if Section 57 does not properly cover it. Such spending would be irregular or unauthorised expenditure.
2. Accountability: the Royal Audit Authority can raise audit observations, the Public Accounts Committee of Parliament can examine them, and the responsible officials and ministers can be held accountable.
3. The decision can be challenged as unconstitutional before the High Court/ Supreme Court, which may declare it invalid.
4. Constitutional principle: it weakens Parliament''s control of public money and the checks and balances of the separation of powers, and sets a precedent future governments could use to bypass Parliament.
Policy implications:
1. Fiscal: free education to Class XII is a recurring and growing cost; funding it by re-appropriation is not sustainable and may lead to cuts in other education priorities (teachers, quality, infrastructure, scholarships).
2. Quality and capacity: more students in Class XI-XII without planned resources can lower quality and strain schools and teachers.
3. Governance: ignoring the National Education Conference and Parliament reduces transparency, consultation and public trust, and makes the policy vulnerable to reversal.
Advice on action: as the Opposition, with its constitutional role under Article 18 to ensure that the Government provides good governance and promotes the national interest, it should raise questions and motions in Parliament, demand that the Government table a supplementary budget bill with a costed plan, ask the Royal Audit Authority to examine the expenditure, inform the public, and, if necessary, seek a ruling from the courts - while not opposing the aim of wider access to education itself.', null, '[{"point": "Legal: possible breach of Article 14(3) and the Public Finance Act (expenditure without appropriation) - spending unauthorised/ irregular, audit observations by the Royal Audit Authority, Public Accounts Committee review, accountability of officials; constitutional challenge before the courts; sets a precedent weakening Parliament''s power of the purse and checks and balances (3)", "marks": 3}, {"point": "Policy: fiscal discipline and sustainability (recurring costs), money diverted from other education priorities (quality, teachers, infrastructure), quality and capacity of schools for more Class XI students, transparency, legitimacy and public trust; consultation ignored (2)", "marks": 2}, {"point": "What the Opposition can do: raise questions/ motions in Parliament, demand a supplementary budget bill, refer to audit, seek a court ruling, inform the public - its constitutional role (Article 18) as a responsible opposition (2)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 7,
    756, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Law", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-law2019-case2', 3, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 4.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
During the national election, the DNT promised that they will do away with the cut-off point for admission to Class XI. This promise triggered the controversies of different sections of the Bhutanese population. Particularly, many questioned the constitutionality of raising the free education standard to Class XII.
DNT after getting elected as the Ruling Party, decided to implement this pledge even after the National Education Conference resolved not to implement the pledge. Further, the Government went ahead with implementation of the pledge without obtaining the approval of the Parliament. In other words, without tabling the Appropriation Bill in the Parliament authorising the expenditure. The Government argues that they did not have to table the Appropriation Bill for implementing the pledge because they are re-appropriating the Ministry of Education’s budget already approved by the Parliament and it is within the approved budget ceiling.
The Opposition Party approached you as a constitutional expert for your advice. Advise the Opposition Party on the following issues based on provisions of the Constitution of Bhutan and other relevant laws:

4. Advise whether right to education is justiciable under the Bhutanese Constitution. (6 marks)', 'Advice: under the Constitution of Bhutan, the right to education is not a directly justiciable fundamental right.
1. Where it is: free education appears in Article 9(16), under the Principles of State Policy: the State shall provide free education to all children of school-going age up to tenth standard and ensure that technical and professional education is generally available and higher education equally accessible on the basis of merit. Article 9 sets out goals that the State shall strive to apply to ensure a good quality of life; they guide the Government and Parliament in making policy and laws. Article 7 (Fundamental Rights), by contrast, lists rights that every person or citizen can enforce by approaching the Supreme Court or High Court; education is not among them.
2. Effect: a person generally cannot go to court to compel the State to provide a particular level or quality of education, and a court cannot order the Government to extend free education to Class XII (or to stop it) on the basis of Article 9 alone. The duty depends on the State''s resources and policy, like the progressive realisation of economic and social rights under the ICESCR.
3. Indirect justiciability: courts may use Article 9 to interpret laws and other provisions; if access to education is denied in a discriminatory or arbitrary way, the person can rely on the Article 7 guarantees of equality before the law and non-discrimination; an Act of Parliament or rule can create rights to education that are enforceable; and Bhutan''s obligations under the Convention on the Rights of the Child (Article 28) add international accountability.
So the Opposition''s challenge to the education policy itself is mainly political and parliamentary; the courts can review the Government''s actions only on grounds such as legality of expenditure or discrimination, not to enforce a ''right to education'' as such.', null, '[{"point": "Free education is in Article 9(16), Principles of State Policy - directive goals the State shall strive to achieve, not among the Fundamental Rights of Article 7, which can be enforced in the Supreme Court/ High Court; so generally not justiciable - a court cannot order the State to provide a particular level of education (3)", "marks": 3}, {"point": "But indirectly: courts may use Article 9 to interpret laws and rights; denial of education in a discriminatory way may be challenged under Article 7 (equality before the law, non-discrimination); legislation or policy can create enforceable rights; international obligations (CRC Article 28 - Bhutan is a party) and political accountability (2)", "marks": 2}, {"point": "Clear advice: right to education is not a directly justiciable fundamental right; the Opposition''s remedy is mainly political/ parliamentary, with limited judicial review on equality or legality grounds (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6,
    648, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Law", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-law2019-case2', 4, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.5, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.5, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The United Nations Convention against Transnational Organized Crime (2000) is also known as the:', null, 'UNTOC was opened for signature at a conference in Palermo, Italy, in December 2000, so it is called the Palermo Convention (Merida = UNCAC, Budapest = cybercrime).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Budapest Convention', false, 1), ('B', 'Merida Convention', false, 2), ('C', 'Vienna Convention', false, 3), ('D', 'Palermo Convention', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The World Trade Organization was established on 1 January 1995 by the:', null, 'The Marrakesh Agreement Establishing the WTO, signed in April 1994 at the end of the Uruguay Round, set up the WTO from 1 January 1995.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Marrakesh Agreement', true, 1), ('B', 'Doha Declaration', false, 2), ('C', 'Havana Charter', false, 3), ('D', 'Bretton Woods Agreement', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Under Article 23 of the UN Charter (as amended), the Security Council consists of:', null, 'Since the 1965 amendment the Security Council has 15 members: China, France, Russia, the United Kingdom and the United States, plus 10 elected for two years.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '20 members: 5 permanent and 15 non-permanent', false, 1), ('B', '15 members: 5 permanent and 10 non-permanent', true, 2), ('C', '15 members: 10 permanent and 5 non-permanent', false, 3), ('D', '11 members: 5 permanent and 6 non-permanent', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Under Article 61 of the UN Charter (as amended), the Economic and Social Council consists of:', null, 'ECOSOC began with 18 members, was enlarged to 27 in 1965 and to 54 in 1973; members are elected by the General Assembly for three years.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '27 members', false, 1), ('B', '193 members', false, 2), ('C', '18 members', false, 3), ('D', '54 members', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The UN Commission on Human Rights, chaired by Eleanor Roosevelt in its early years, drafted the:', null, 'The Commission drafted the UDHR, which the General Assembly adopted on 10 December 1948.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Universal Declaration of Human Rights', true, 1), ('B', 'Charter of the United Nations', false, 2), ('C', 'Genocide Convention', false, 3), ('D', 'Geneva Conventions of 1949', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The headquarters of the World Trade Organization is in:', null, 'The WTO Secretariat is based in Geneva, Switzerland.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'N6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Geneva', true, 1), ('B', 'Washington, D.C.', false, 2), ('C', 'New York', false, 3), ('D', 'Paris', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The International Bill of Human Rights consists of the:', null, 'The International Bill of Human Rights is the Universal Declaration together with the two 1966 Covenants and the ICCPR''s Optional Protocols.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'N7', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ICCPR and the European Convention on Human Rights', false, 1), ('B', 'UN Charter and the UDHR', false, 2), ('C', 'UDHR only', false, 3), ('D', 'UDHR, the ICCPR (with its Optional Protocols) and the ICESCR', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The time and geographical limits of the 1951 Convention relating to the Status of Refugees (events before 1 January 1951, optionally only in Europe) were removed by the:', null, 'The 1967 Protocol applies the Convention''s definition without the 1951 dateline or the geographical limitation.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'N8', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1969 OAU Refugee Convention', false, 1), ('B', '1954 Convention relating to the Status of Stateless Persons', false, 2), ('C', '1967 Protocol relating to the Status of Refugees', true, 3), ('D', 'Statute of UNHCR (1950)', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'CITES (the Convention on International Trade in Endangered Species of Wild Fauna and Flora) is also known as the:', null, 'CITES was signed in Washington, D.C. on 3 March 1973 (Bonn = migratory species, Ramsar = wetlands, Bern = European wildlife and habitats).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'N9', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Ramsar Convention', false, 1), ('B', 'Bern Convention', false, 2), ('C', 'Washington Convention', true, 3), ('D', 'Bonn Convention', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N9';
commit;

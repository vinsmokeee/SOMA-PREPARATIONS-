-- ME Paper III (Technical, Law): BCSE 2010, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'law', 'Law' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'law') is null then raise exception 'unknown specialisation law'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The subjects of International Law are:', null, 'Modern international law treats States as the primary subjects, with international organizations (Reparation for Injuries, ICJ 1949) and, for some purposes, individuals (human rights, international criminal law) also having international personality.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Law", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Only international organizations', false, 1), ('B', 'States, international organizations and individuals', true, 2), ('C', 'United Nations', false, 3), ('D', 'States only', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Principles of comity are important in international law. Comity is:', null, 'Comity (comitas gentium) is courtesy and goodwill between States - for example ceremonial honours or recognising foreign judgments - followed as a matter of politeness, not legal obligation.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Law", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The concept that all countries are considered to be equal in international law', false, 1), ('B', 'The concept that all countries are considered to be unequal in international law', false, 2), ('C', 'The concept that once an international court makes a decision, all parties will adhere to it whether or not it is favourable to them', false, 3), ('D', 'The idea of courtesy that is granted by one country to other countries', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The U.N. Secretary-General is the head of which U.N. institution?', null, 'Charter Art. 97: the Secretariat comprises a Secretary-General and staff; the Secretary-General is the chief administrative officer of the Organization.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Law", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Executive Board of the General Assembly', false, 1), ('B', 'Security Council', false, 2), ('C', 'General Assembly', false, 3), ('D', 'Secretariat', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is not a member of the United Nations?', null, 'Taiwan (the Republic of China) lost the China seat to the People''s Republic under General Assembly resolution 2758 (1971) and is not a UN member; Iraq, Vietnam and Bhutan (1971) are members.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Law", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Iraq', false, 1), ('B', 'Taiwan', true, 2), ('C', 'Bhutan', false, 3), ('D', 'Vietnam', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which U.N. institution controls the finances of the organization?', null, 'Charter Art. 17: the General Assembly considers and approves the budget and apportions the expenses among the members (through its Fifth Committee).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Law", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'General Assembly', true, 1), ('B', 'Finance Council', false, 2), ('C', 'Economic and Social Council', false, 3), ('D', 'Security Council', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The 1948 United Nations General Assembly resolution, which delineates international norms regarding behaviour by governments towards their own citizens and foreigners alike, is:', null, 'The Universal Declaration of Human Rights was adopted by General Assembly resolution 217 A (III) on 10 December 1948 as a common standard for all peoples and nations.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Law", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Universal Treaty on Human Rights', false, 1), ('B', 'United Nations Declaration of Human Rights', false, 2), ('C', 'Universal Declaration of Human Rights', true, 3), ('D', 'None of the above', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Authority for U.N. peacekeeping missions is granted by:', null, 'Peacekeeping operations are established and mandated by the Security Council, which has primary responsibility for peace and security (the General Assembly set up UNEF I in 1956, an exception).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Law", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Security Council', true, 1), ('B', 'The U.N. Peacekeeping Council', false, 2), ('C', 'General Assembly', false, 3), ('D', 'The Secretary-General', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Computer programs and data compilations are afforded international copyright protection under which of the following?', null, 'The WIPO Copyright Treaty (1996), Arts. 4 and 5, protects computer programs as literary works and compilations of data (databases) that are intellectual creations; TRIPS Art. 10 says the same.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Law", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The WIPO Copyright Treaty', true, 1), ('B', 'Phonogram Treaty', false, 2), ('C', 'The WIPO', false, 3), ('D', 'Paris Convention', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which doctrine allows certain limited, unauthorized use of copyrighted materials?', null, 'Fair use (in the US; ''fair dealing'' in Commonwealth law) allows limited use of copyright works without permission for purposes such as criticism, news reporting, teaching and research.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Law", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The private use doctrine', false, 1), ('B', 'The No Electronic Theft Act', false, 2), ('C', 'The fair use doctrine', true, 3), ('D', 'The public use doctrine', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is not protected by copyright laws?', null, 'Copyright protects original works of expression - photographs, maps, music - but not a colour as such, which is not a work (colours may be protected only as trade marks in some cases).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Law", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Maps', false, 1), ('B', 'Photographs', false, 2), ('C', 'Music', false, 3), ('D', 'Colour', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is NOT part of the United Nations?', null, 'The WTO (1995) is an independent organization outside the UN system (it cooperates with the UN); the ICJ, General Assembly and Security Council are principal organs of the UN.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Law", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Security Council', false, 1), ('B', 'International Court of Justice', false, 2), ('C', 'World Trade Organization', true, 3), ('D', 'General Assembly', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which one is regarded as one of the main aims of the WTO?', null, 'Trade without discrimination - most-favoured-nation treatment and national treatment - is the first principle of the WTO system, together with freer and predictable trade.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Law", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'To help poor countries in industrial development', false, 1), ('B', 'To provide financial assistance to countries with debt', false, 2), ('C', 'To eliminate discrimination in world trade', true, 3), ('D', 'To help give preferences to smaller economies', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A situation where any advantage given by one member of the WTO to another member must be extended to all WTO members is called:', null, 'Most-favoured-nation treatment (GATT Art. I): an advantage given to the products of one member must be given immediately and unconditionally to like products of all members.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Law", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The comparative advantage principle', false, 1), ('B', 'The most favoured nation principle', true, 2), ('C', 'The excessive invoicing principle', false, 3), ('D', 'The inter-regional principle', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A situation where a country exports a product at a price below the cost of its production is called:', null, 'Dumping is exporting a product at less than its normal value (its home price or cost of production); the WTO Anti-Dumping Agreement allows duties when it causes injury.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Law", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Full cost pricing', false, 1), ('B', 'Dumping', true, 2), ('C', 'Price discrimination', false, 3), ('D', 'Price skimming', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The General Agreement on Tariffs and Trade is a multilateral treaty that:', null, 'GATT (1947) is a multilateral agreement to reduce tariffs and other barriers to trade on a reciprocal and non-discriminatory basis; it was absorbed into the WTO in 1995.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Law", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Establishes trade agreements and limits tariffs and trade restrictions', true, 1), ('B', 'Imposes multiple trade barriers among its member nations', false, 2), ('C', 'Restricts trade among non-member countries', false, 3), ('D', 'Increases tariffs for all member States', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which international agreement decided to phase out the use of chlorofluorocarbons?', null, 'The Montreal Protocol on Substances that Deplete the Ozone Layer (1987) phases out CFCs and other ozone-depleting substances.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Law", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'European Union Energy Policy', false, 1), ('B', 'Kyoto Protocol', false, 2), ('C', 'Montreal Protocol of 1987', true, 3), ('D', 'U.N. Framework Convention on Climate Change', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In maintaining international peace and security, the Security Council has:', null, 'Charter Art. 24: members confer on the Security Council ''primary responsibility'' for the maintenance of international peace and security; the General Assembly also has a role (Arts. 10-14, Uniting for Peace).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Law", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M31', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M31' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Primary authority', true, 1), ('B', 'Collective authority', false, 2), ('C', 'Both exclusive and primary authority', false, 3), ('D', 'Exclusive authority', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M31';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '“Jus cogens” means:', null, 'Vienna Convention on the Law of Treaties Art. 53: a peremptory norm (jus cogens) is accepted by the international community as a norm from which no derogation is permitted, e.g. the bans on genocide, slavery and torture.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Law", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M32', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M32' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Customary rules only', false, 1), ('B', 'General rules of international law', false, 2), ('C', 'Treaty contracts', false, 3), ('D', 'Peremptory norms of international law from which no State may normally derogate', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M32';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Bhutan underwent its UPR (Universal Periodic Review) process during the 6th Session held in:', null, 'The UPR Working Group''s 6th session was held on 30 November - 11 December 2009; Bhutan was reviewed on 4 December 2009 (report A/HRC/13/11).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Law", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M34', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M34' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '8-19 February 2010', false, 1), ('B', '4-15 May 2009', false, 2), ('C', '30 November - 11 December 2009', true, 3), ('D', '3-14 May 2010', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M34';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Universal jurisdiction is a principle of international law whereby the alleged person''s criminal deeds can be punished by:', null, 'Universal jurisdiction lets any State prosecute certain grave crimes (piracy, war crimes, genocide, torture) whatever the place of the crime or the nationality of the offender or victim.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Law", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M35', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M35' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The State where he resides', false, 1), ('B', 'Any State', true, 2), ('C', 'The State in which the crime is committed', false, 3), ('D', 'The State of his nationality', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M35';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Convention on the Recognition and Enforcement of Foreign Arbitral Awards is known as:', null, 'The 1958 New York Convention on the Recognition and Enforcement of Foreign Arbitral Awards obliges parties to enforce foreign arbitral awards, with limited grounds for refusal (Art. V).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Law", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M39', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M39' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The Rome Statute', false, 1), ('B', 'The Geneva Convention', false, 2), ('C', 'The Hague Convention', false, 3), ('D', 'The New York Convention', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M39';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The outcome of the 2009 United Nations Climate Change Conference is the:', null, 'The 2009 Copenhagen conference (COP15) ended with the Copenhagen Accord, which the parties ''took note of''; the Bali Road Map was 2007, Kyoto 1997 and the Rio Declaration 1992.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Law", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M40', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M40' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Copenhagen Accord', true, 1), ('B', 'Rio Declaration', false, 2), ('C', 'Kyoto Protocol', false, 3), ('D', 'Bali Road Map', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M40';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is not a party to the Convention on the Rights of the Child?', null, 'The United States signed the CRC in 1995 but has not ratified it - it is the only UN member not a party; Bhutan (1990), India (1992) and Mongolia (1990) are parties.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Law", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M41', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M41' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Mongolia', false, 1), ('B', 'Bhutan', false, 2), ('C', 'India', false, 3), ('D', 'United States of America', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M41';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Convention for combating transnational organized crime is known as:', null, 'The UN Convention against Transnational Organized Crime (2000) was opened for signature in Palermo, Italy, so it is called the Palermo Convention (with its Palermo Protocols on trafficking and smuggling).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Law", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M45', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M45' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Palermo Convention', true, 1), ('B', 'Convention on the Rights of the Child', false, 2), ('C', 'Geneva Convention', false, 3), ('D', 'Hague Convention', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M45';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which among the following is NOT a party to the Kyoto Protocol?', null, 'The United States signed the Kyoto Protocol in 1998 but never ratified it; Brazil, Bhutan (2002) and China are parties.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Law", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M46', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M46' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Bhutan', false, 1), ('B', 'United States', true, 2), ('C', 'China', false, 3), ('D', 'Brazil', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M46';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The U.N. Framework Convention on Climate Change is aimed at reducing:', null, 'The UNFCCC (1992), Art. 2, aims to stabilise greenhouse gas concentrations in the atmosphere at a level that prevents dangerous human interference with the climate system.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Law", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M47', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M47' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'None of the above', false, 1), ('B', 'Emissions of greenhouse gases', true, 2), ('C', 'The level of the ocean', false, 3), ('D', 'E-waste', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M47';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The U.N. Human Rights Council is the successor to the:', null, 'General Assembly resolution 60/251 (2006) created the Human Rights Council to replace the Commission on Human Rights (1946-2006).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Law", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M49', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M49' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Human Rights Group', false, 1), ('B', 'Committee on Human Rights', false, 2), ('C', 'Commission on Human Rights', true, 3), ('D', 'Human Rights Body', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M49';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The seat of the International Criminal Court is at The Hague, the Netherlands. Who can initiate proceedings before the International Criminal Court? Explain each way a situation can come before the Court.', 'Under the Rome Statute of the International Criminal Court (1998), proceedings for genocide, crimes against humanity, war crimes and aggression can be triggered in three ways (Article 13):
1. Referral by a State Party: any State Party may refer to the Prosecutor a situation in which one or more crimes appear to have been committed, asking the Prosecutor to investigate (Articles 13(a) and 14) - for example the referrals by Uganda and the Democratic Republic of the Congo.
2. Referral by the UN Security Council acting under Chapter VII of the UN Charter (Article 13(b)) - this can cover crimes in States that are not parties, as with Darfur (Sudan) in 2005 and Libya in 2011. The Security Council can also defer an investigation for 12 months (Article 16).
3. The Prosecutor acting proprio motu (on his or her own initiative) on information from any source - victims, NGOs, States; the Prosecutor must obtain authorisation from the Pre-Trial Chamber to open an investigation (Articles 13(c) and 15) - for example Kenya (2010).
Limits: except on a Security Council referral, the Court has jurisdiction only if the crime was committed on the territory of a State Party or by its national, or a non-party State accepts jurisdiction by a declaration (Article 12). The Court is complementary to national courts and acts only when States are unwilling or unable genuinely to prosecute (Article 17). Individuals, victims and NGOs cannot file a case themselves; they can only send information to the Prosecutor (and victims may take part in proceedings).', null, '[{"point": "A State Party can refer a situation to the Prosecutor (Rome Statute Arts. 13(a), 14)", "marks": 1.5}, {"point": "The UN Security Council acting under Chapter VII can refer a situation, even about a non-party State (Art. 13(b), e.g. Darfur 2005, Libya 2011)", "marks": 1.5}, {"point": "The Prosecutor can open an investigation proprio motu (on his/ her own initiative) with the authorisation of the Pre-Trial Chamber (Arts. 13(c), 15)", "marks": 1.5}, {"point": "Limits: jurisdiction needs the territory or nationality link of a party (or an Art. 12(3) declaration) except on Security Council referral; complementarity - the Court acts only if national courts are unwilling or unable (Art. 17); individuals and NGOs can only send information", "marks": 0.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Law", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'S1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Where was the U.N. Charter signed? What are the purposes or principles of the U.N. as laid down in its Charter? Mention at least four.', 'The Charter of the United Nations was signed at San Francisco, United States of America, on 26 June 1945, at the end of the United Nations Conference on International Organization; it came into force on 24 October 1945 (United Nations Day).
Purposes (Article 1):
1. To maintain international peace and security, taking collective measures to prevent and remove threats to the peace and to suppress aggression, and to settle disputes by peaceful means in conformity with justice and international law.
2. To develop friendly relations among nations based on respect for the principle of equal rights and self-determination of peoples.
3. To achieve international cooperation in solving economic, social, cultural and humanitarian problems and in promoting respect for human rights and fundamental freedoms for all without distinction as to race, sex, language or religion.
4. To be a centre for harmonizing the actions of nations in attaining these common ends.
Principles (Article 2): the sovereign equality of all members; members shall fulfil their Charter obligations in good faith; settle their international disputes by peaceful means; refrain from the threat or use of force against the territorial integrity or political independence of any State; give the UN every assistance in action it takes and refrain from assisting a State against which it is taking enforcement action; the UN shall ensure that non-members act in accordance with these principles as far as necessary for peace; and the UN shall not intervene in matters essentially within the domestic jurisdiction of any State (except Chapter VII enforcement measures).', null, '[{"point": "Signed at San Francisco, USA, on 26 June 1945 at the end of the UN Conference on International Organization (in force 24 October 1945)", "marks": 1}, {"point": "Purposes (Art. 1): maintain international peace and security; develop friendly relations based on equal rights and self-determination of peoples; international cooperation on economic, social, cultural and humanitarian problems and respect for human rights; be a centre for harmonizing the actions of nations", "marks": 2}, {"point": "Principles (Art. 2): sovereign equality; fulfil Charter obligations in good faith; settle disputes peacefully; refrain from the threat or use of force; assist UN action; non-intervention in domestic jurisdiction (any four of purposes/ principles, explained)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Law", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'S2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Explain the concept of ''reservation'' in international law. When can a State make a reservation? Which Convention defines the concept of reservation?', 'A reservation is a unilateral statement, however phrased or named, made by a State when signing, ratifying, accepting, approving or acceding to a treaty, by which it purports to exclude or to modify the legal effect of certain provisions of the treaty in their application to that State (Vienna Convention on the Law of Treaties 1969, Article 2(1)(d)). It allows more States to join a multilateral treaty while keeping out a provision they cannot accept. It differs from an interpretative declaration, which only explains how the State understands a provision.
When it can be made (Article 19): at the time of signing, ratifying, accepting, approving or acceding to the treaty, unless (a) the treaty prohibits reservations, (b) the treaty allows only specified reservations which do not include the one in question, or (c) the reservation is incompatible with the object and purpose of the treaty (the test laid down by the ICJ in the Reservations to the Genocide Convention advisory opinion, 1951). A reservation must be made in writing and communicated to the other parties (Article 23). Other States may accept it or object to it (Articles 20-21): an accepted reservation modifies the treaty relations between the reserving and accepting States, and an objecting State may also oppose the treaty''s entry into force between them. A reservation may be withdrawn at any time (Article 22).
Convention: the concept is defined in the Vienna Convention on the Law of Treaties 1969 (Articles 2(1)(d) and 19-23); the 1986 Vienna Convention applies the same rules to treaties of international organizations, and the ILC''s Guide to Practice on Reservations to Treaties (2011) gives detailed guidance.', null, '[{"point": "Definition (VCLT Art. 2(1)(d)): a unilateral statement, however phrased or named, made by a State when signing, ratifying, accepting, approving or acceding to a treaty, by which it purports to exclude or modify the legal effect of certain provisions in their application to that State; different from an interpretative declaration", "marks": 2}, {"point": "When (Art. 19): at signature, ratification, acceptance, approval or accession, unless the treaty prohibits reservations, allows only specified ones, or the reservation is incompatible with the object and purpose of the treaty (Genocide Convention advisory opinion 1951); made in writing (Art. 23); acceptance and objection (Arts. 20-21)", "marks": 2}, {"point": "Convention: the Vienna Convention on the Law of Treaties 1969 (also the 1986 Vienna Convention for treaties of international organizations); ILC Guide to Practice on Reservations 2011", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Law", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'S4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case Study A
Dorji is a former employee of Dema, the owner of "New Look Hair Salon", a highly successful chain of hairdressing salons. Dorji''s employment was terminated by Dema after a customer complained of his body odour. However, Dorji believes he has been unfairly treated by Dema, and is angry that she sacked him, particularly as Dema refused to pay Nu. 40,000.00 worth of earned leave benefits unused by Dorji.
Upset that he has been treated badly by his boss, Dorji approaches Tsagay for assistance. Tsagay has recently been released from prison. He has a long criminal history of assaults and robberies. Dorji had met Tsagay on a number of occasions at the local pub, and was told by a friend that Tsagay had previously spent time in prison, although Dorji believed it had been for housebreaking.
Tsagay agreed with Dorji''s plan to break into Dema''s house during a day when Dema was at work, and the plan was that Tsagay and Dorji would pretend to be plumbers if asked why they were attending the house. The plan was for Dorji to take Nu. 40,000.00 worth of property, and for Tsagay to take whatever valuable items he wished.
Tsagay and Dorji arrived at Dema''s house, and noticed the front door open. Walking through the open door, Dorji saw a plasma television set which he believed must be worth ''at least Nu. 40,000.00''. Dorji took the TV while Tsagay went upstairs to the bedroom, and took a box of jewellery. However, when looking for further valuable items, Tsagay was disturbed by Dema''s maid who happened to be in the house. The maid screamed in fright, and Tsagay responded by hitting the maid on the head with a hammer, rendering her unconscious. Hearing the screams, Dorji rushed upstairs to the bedroom. Tsagay shouted at Dorji:
"I don''t know if she''s dead or not, but I''m not taking a chance on going back to jail. Get her out of here, and make sure she can''t be found. If you don''t take care of her, remember that I know where you live, and that you have a daughter. I will hunt her down, and you will regret the day you met me. Don''t even think about disobeying me, or going to the cops."
Dorji carried the maid out of the house, but panics after dropping her in the driveway and runs away down the street. Tsagay hears a noise, which he believes is a siren. Tsagay rushes out of the house, and gets into his car. Without realizing that the maid is lying in the driveway, Tsagay backs his car over the maid, killing her.

1. Discuss the criminal liability, if any, of Tsagay. (15 marks)', 'Tsagay''s liability under the Penal Code of Bhutan (named in general terms - the expert should add the sections):
1. Conspiracy and burglary: Tsagay agreed with Dorji to break into Dema''s house to steal and acted on the agreement, so he is liable for criminal conspiracy. Entering a dwelling with intent to steal is burglary (criminal trespass with intent to commit a crime) even though the door was open - an unlawful entry without consent, with the intent to steal, is enough; their plan to pose as plumbers shows the intent and planning.
2. Theft/ robbery: taking the box of jewellery is larceny (theft) of Dema''s property. When he was found and used violence to keep his freedom and continue the theft, the theft became robbery (theft with force), aggravated by the use of a deadly weapon.
3. Assault: hitting the maid on the head with a hammer, knocking her unconscious, is aggravated assault (battery with a deadly weapon causing serious bodily injury); the intent at least to cause grievous harm can be inferred from the weapon and the target (the head).
4. Homicide: the maid died when Tsagay reversed over her. He may argue that he did not know she was there, so the killing was accidental. But he struck her, believed she might be dead, and ordered her body to be removed and hidden; she was lying in the driveway only because of his own acts and orders. Courts treat such a series of acts as one transaction (Thabo Meli v R 1954; R v Church 1966): the intent at the time of the first attack (to kill or cause grievous harm) carries over to the act that actually caused death. Dorji''s act of dropping her, done under Tsagay''s threats, does not break the chain of causation. Tsagay is therefore liable for murder; at the very least he is liable for manslaughter/ negligent or reckless homicide (reversing a car in panic without looking, when he knew a badly injured person had just been carried out that way).
5. Other offences: threatening to hunt down Dorji''s daughter is criminal intimidation (threat of serious harm), and ordering Dorji to make the body ''not found'' is an attempt to tamper with evidence/ obstruct justice. His long record of assaults and robberies is an aggravating factor at sentencing.
Conclusion: Tsagay faces conspiracy, burglary, robbery (or larceny), aggravated assault, murder (or at least manslaughter) and intimidation.', null, '[{"point": "Conspiracy/ agreement with Dorji to break in and steal; entering the house (even through an open door) with intent to steal = burglary/ criminal trespass with intent; taking the jewellery = larceny/ theft; Penal Code of Bhutan 2004 offences against property", "marks": 4}, {"point": "Hitting the maid with a hammer = aggravated assault (deadly weapon, serious injury); force used in the course of theft - robbery (aggravated); intent to kill or to cause grievous harm", "marks": 3}, {"point": "Her death: he ran her over while she lay where his own threat placed her; ''single transaction'' - the hammer blow and the later act form one series (Thabo Meli, Church) - murder or at least manslaughter/ negligent homicide; causation not broken (Dorji''s dropping her under duress is not a free, deliberate act)", "marks": 4}, {"point": "Threatening Dorji and his daughter = criminal intimidation/ threats, and soliciting/ compelling him to dispose of the body (attempt to tamper with evidence/ obstruct justice); repeat offender - aggravating factor at sentencing", "marks": 3}, {"point": "Conclusion on Tsagay''s liability (most serious charge murder; also burglary, robbery/ larceny, assault, intimidation)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan Penal Code offences and defences (burglary, robbery, aggravated assault, murder/ manslaughter, conspiracy, accomplice liability, duress) named in general terms without section numbers; ''single transaction'' causation from common-law cases: legal expert to confirm."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Law", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-law2010-case1', 1, null, null, (select id from public.specialisations where code = 'law'), null)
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
  values ('ME', 'passage', 'Case Study A
Dorji is a former employee of Dema, the owner of "New Look Hair Salon", a highly successful chain of hairdressing salons. Dorji''s employment was terminated by Dema after a customer complained of his body odour. However, Dorji believes he has been unfairly treated by Dema, and is angry that she sacked him, particularly as Dema refused to pay Nu. 40,000.00 worth of earned leave benefits unused by Dorji.
Upset that he has been treated badly by his boss, Dorji approaches Tsagay for assistance. Tsagay has recently been released from prison. He has a long criminal history of assaults and robberies. Dorji had met Tsagay on a number of occasions at the local pub, and was told by a friend that Tsagay had previously spent time in prison, although Dorji believed it had been for housebreaking.
Tsagay agreed with Dorji''s plan to break into Dema''s house during a day when Dema was at work, and the plan was that Tsagay and Dorji would pretend to be plumbers if asked why they were attending the house. The plan was for Dorji to take Nu. 40,000.00 worth of property, and for Tsagay to take whatever valuable items he wished.
Tsagay and Dorji arrived at Dema''s house, and noticed the front door open. Walking through the open door, Dorji saw a plasma television set which he believed must be worth ''at least Nu. 40,000.00''. Dorji took the TV while Tsagay went upstairs to the bedroom, and took a box of jewellery. However, when looking for further valuable items, Tsagay was disturbed by Dema''s maid who happened to be in the house. The maid screamed in fright, and Tsagay responded by hitting the maid on the head with a hammer, rendering her unconscious. Hearing the screams, Dorji rushed upstairs to the bedroom. Tsagay shouted at Dorji:
"I don''t know if she''s dead or not, but I''m not taking a chance on going back to jail. Get her out of here, and make sure she can''t be found. If you don''t take care of her, remember that I know where you live, and that you have a daughter. I will hunt her down, and you will regret the day you met me. Don''t even think about disobeying me, or going to the cops."
Dorji carried the maid out of the house, but panics after dropping her in the driveway and runs away down the street. Tsagay hears a noise, which he believes is a siren. Tsagay rushes out of the house, and gets into his car. Without realizing that the maid is lying in the driveway, Tsagay backs his car over the maid, killing her.

2. Discuss the criminal liability, if any, of Dorji. (15 marks)', 'Dorji''s liability:
1. Conspiracy, burglary and theft: Dorji planned the break-in and agreed it with Tsagay, so he is liable for criminal conspiracy. He entered Dema''s house with intent to steal and took the plasma TV, so he committed burglary and larceny. His belief that Dema owed him Nu. 40,000 for earned leave is not a defence: a person who is owed money has a civil claim (a labour complaint or a suit) but has no right to take a particular item of the debtor''s property by force or stealth; at most the grievance may be a mitigating factor in sentencing.
2. Liability for Tsagay''s violence (accomplice/ joint enterprise): an accomplice is liable for the offences that were within the common plan or that he intended to assist or encourage. The plan was to steal from an empty house while Dema was at work, posing as plumbers, and Dorji believed Tsagay had been in prison only for housebreaking. The hammer attack and the killing were outside the agreed plan, and Dorji did not know Tsagay carried a weapon or intended violence, so he is probably not liable as an accomplice for the assault or the homicide (he would be if he had foreseen that Tsagay might use serious violence).
3. Carrying the maid out: Dorji moved the maid because Tsagay threatened to hunt down his daughter. The Penal Code provides an affirmative defence of duress, compulsion or coercion: a person is excused if he acts because of a threat of death or serious bodily harm to himself or his family that a person of reasonable firmness could not resist and he had no safe way to escape or go to the police. The threat here was serious and immediate. Duress is usually not a defence to murder, but Dorji did not kill the maid: he dropped her in the driveway and ran away, so he did not carry out the order to hide her. Against him: he voluntarily joined a man with a criminal record, which in some systems limits the defence of duress, and he left a badly injured woman without help or calling an ambulance, which may be an offence of abandoning a person in need (or obstruction of justice).
Conclusion: Dorji is liable for conspiracy, burglary and theft of the TV; he is probably not liable for the assault or the killing, and his act of moving the maid is likely excused by duress.', null, '[{"point": "Planner of the conspiracy; burglary and larceny of the TV - his belief that Dema owed him Nu. 40,000 leave pay is no defence: a debt does not give a right to take a particular item (no bona fide claim of right to the TV; self-help is not lawful), at most mitigation", "marks": 4}, {"point": "Accomplice/ joint enterprise liability for Tsagay''s offences: liable for what was within the common plan; Dorji believed Tsagay was a housebreaker, the plan was for an empty house, so violence (hammer) and the killing were outside the plan - not liable for the assault/ murder as accomplice (or at most if he foresaw violence)", "marks": 4}, {"point": "Moving the maid: acted under Tsagay''s threats against his daughter - duress/ coercion affirmative defence (threat of death or serious harm, reasonable person would yield, no safe avenue of escape); duress is generally not a defence to murder, but here he did not kill her and abandoned the act; he may also argue he did not know she was alive", "marks": 4}, {"point": "Failure to help/ report and leaving her injured may be an offence (abandonment/ failure to render aid; obstruction); voluntarily joining a known criminal may weaken duress", "marks": 2}, {"point": "Conclusion on Dorji''s liability", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan Penal Code offences and defences (burglary, robbery, aggravated assault, murder/ manslaughter, conspiracy, accomplice liability, duress) named in general terms without section numbers; ''single transaction'' causation from common-law cases: legal expert to confirm."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Law", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-law2010-case1', 2, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case Study B
Nima and Dawa are parties to a deed, the terms of which stipulate that Dawa would repair a computer that Nima used extensively for work purposes. In return for the repair work, Nima agreed to pay Seday the sum of Nu. 10,000. Dawa duly repaired Nima''s computer, but Nima now refuses to pay Seday.
In relation to the above facts, answer the following questions:

1. If Dawa sues Nima for damages for breach of contract, what would be the likely measure of damages that Dawa would recover? (8 marks)', 'Dawa can sue: he is a party to the deed and the promisee of Nima''s promise to pay Seday, and a deed is binding without consideration. But damages for breach of contract compensate the claimant for his own loss, putting him in the position he would have been in if the contract had been performed (Robinson v Harman, 1848). The Nu. 10,000 was to be paid to Seday, so the loss from non-payment falls on Seday, not on Dawa. Unless Dawa can show a loss of his own - for example that he owed Seday Nu. 10,000 and arranged for Nima to pay it, so he must now pay Seday himself - the court would award him only nominal damages (Beswick v Beswick, 1968; Woodar v Wimpey, 1980). Some exceptions allow a promisee to recover for a third party''s loss (for example contracts for family holidays, Jackson v Horizon Holidays, or building contracts, Linden Gardens/ Alfred McAlpine), but they do not clearly apply here. So the likely measure is nominal damages, or Nu. 10,000 only if Dawa proves that sum as his own loss.', null, '[{"point": "Dawa is a party to the deed (promisee), so he can sue Nima for breach - a deed is binding even without consideration from Seday", "marks": 2}, {"point": "Damages compensate the claimant''s own loss (Robinson v Harman - put him in the position as if performed); the loss of Nu. 10,000 is Seday''s, not Dawa''s", "marks": 3}, {"point": "So Dawa would usually recover only nominal damages (Beswick v Beswick; Woodar v Wimpey), unless he can prove his own loss (e.g. he owed Seday the money, or the Jackson v Horizon Holidays/ Linden Gardens exceptions)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["General contract principles (privity, Beswick v Beswick, minors'' capacity) used; whether the Contract Act of Bhutan 2013 gives third-party beneficiaries a right to sue and its minors'' provisions were not read: legal expert to confirm."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Law", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-law2010-case2', 1, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case Study B
Nima and Dawa are parties to a deed, the terms of which stipulate that Dawa would repair a computer that Nima used extensively for work purposes. In return for the repair work, Nima agreed to pay Seday the sum of Nu. 10,000. Dawa duly repaired Nima''s computer, but Nima now refuses to pay Seday.
In relation to the above facts, answer the following questions:

2. Could Dawa, as an alternative to suing for damages, obtain an order for specific performance against Nima? (7 marks)', 'Yes, very probably. Specific performance is a discretionary remedy granted where damages would not be an adequate remedy. Because Dawa''s own damages would be only nominal, damages are clearly inadequate to do justice. In Beswick v Beswick (1968) the House of Lords ordered the promisor to make the payments promised to a third party, at the suit of the promisee (the administratrix of the promisee''s estate), for exactly this reason. Here Dawa has fully performed his side by repairing the computer; an order that Nima pay Nu. 10,000 to Seday is simple and needs no supervision; and there is no delay, hardship or unfairness that would bar the remedy. The court could therefore order Nima to pay Seday as he promised.', null, '[{"point": "Specific performance is an equitable/ discretionary remedy given when damages are inadequate", "marks": 2}, {"point": "Here damages are inadequate because Dawa would get only nominal damages - so the court can order Nima to pay Seday (Beswick v Beswick, 1968, House of Lords)", "marks": 3}, {"point": "Dawa has fully performed (repaired the computer); the order is to pay money, simple to supervise; no bars such as delay, hardship or unclean hands", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 7,
    756, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["General contract principles (privity, Beswick v Beswick, minors'' capacity) used; whether the Contract Act of Bhutan 2013 gives third-party beneficiaries a right to sue and its minors'' provisions were not read: legal expert to confirm."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Law", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-law2010-case2', 2, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 4.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case Study B
Nima and Dawa are parties to a deed, the terms of which stipulate that Dawa would repair a computer that Nima used extensively for work purposes. In return for the repair work, Nima agreed to pay Seday the sum of Nu. 10,000. Dawa duly repaired Nima''s computer, but Nima now refuses to pay Seday.
In relation to the above facts, answer the following questions:

3. If Dawa takes no action against Nima, could Seday initiate an action for the recovery of damages against Nima for breach of contract? (8 marks)', 'Generally no. Under the doctrine of privity of contract only a party to a contract can sue on it or be bound by it, even if the contract was made for a third person''s benefit (Tweddle v Atkinson, 1861; Dunlop v Selfridge, 1915). Seday is not a party to the deed between Nima and Dawa, so he cannot sue Nima for breach; in Beswick v Beswick the widow could not sue in her own personal capacity, only as administratrix of the promisee''s estate. Exceptions exist: some legal systems give a third-party beneficiary a statutory right to enforce a term made for his benefit (for example the UK Contracts (Rights of Third Parties) Act 1999 - whether the Contract Act of Bhutan 2013 gives such a right should be checked); Seday could also sue if Dawa held the benefit of the promise on trust for him, if Dawa contracted as Seday''s agent, or if Dawa assigned his right to Seday in writing with notice to Nima. Otherwise Seday must rely on Dawa to enforce the promise.', null, '[{"point": "Doctrine of privity: only parties to a contract can sue on it; Seday is not a party to the deed (Tweddle v Atkinson; Dunlop v Selfridge; Beswick - the third party could not sue in her personal capacity)", "marks": 3}, {"point": "So under the common law Seday cannot sue Nima, even though the promise was made for his benefit", "marks": 2}, {"point": "Exceptions: statute giving third parties rights (UK Contracts (Rights of Third Parties) Act 1999; check the Contract Act of Bhutan 2013); trust of the promise, agency, assignment by Dawa; Seday could sue if Dawa assigns the right or if the deed was made in Seday''s favour as a party/ trustee", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["General contract principles (privity, Beswick v Beswick, minors'' capacity) used; whether the Contract Act of Bhutan 2013 gives third-party beneficiaries a right to sue and its minors'' provisions were not read: legal expert to confirm."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Law", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-law2010-case2', 3, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case Study B
Nima and Dawa are parties to a deed, the terms of which stipulate that Dawa would repair a computer that Nima used extensively for work purposes. In return for the repair work, Nima agreed to pay Seday the sum of Nu. 10,000. Dawa duly repaired Nima''s computer, but Nima now refuses to pay Seday.
In relation to the above facts, answer the following questions:

4. How, if at all, would your advice in (1) differ if, at material times, Nima and Dawa are under 18 years of age? (7 marks)', 'The answer would change. Persons under 18 (the age of majority in Bhutan) do not have full capacity to contract. In legal systems on the Indian model, an agreement with a minor is void from the start (Mohori Bibee v Dharmodas Ghose, 1903), and the Contract Act of Bhutan 2013 likewise treats persons below 18 as not competent to contract (the expert should confirm the section). In English common law most contracts with minors are not enforceable against the minor (voidable at his option), except contracts for necessaries suited to his condition in life and for his benefit. A deed signed by a minor is also not binding on him. So if Nima was a minor, Dawa could not recover damages (not even nominal) from him for refusing to pay; a repair of a computer used for work is unlikely to count as ''necessaries''. Dawa''s own minority would not help him either: the contract would still be unenforceable against Nima. At most a court might order restitution of a benefit wrongly obtained (and in the Indian approach not even that), and Nima''s parents are not liable unless they themselves undertook to pay.', null, '[{"point": "Age of majority 18: minors lack full capacity to contract; under laws on the Indian model (and the Contract Act of Bhutan 2013) an agreement with a minor is void (Mohori Bibee v Dharmodas Ghose); under common law it is voidable at the minor''s option except for necessaries", "marks": 3}, {"point": "So Dawa probably could not recover damages from Nima (a minor promisor) at all; a contract for repair of a work computer is not a contract for necessaries for a minor''s maintenance", "marks": 2}, {"point": "Dawa as a minor can still benefit/ enforce in some systems (minor as promisee), but against a minor promisor the claim fails; remedy at most restitution of a benefit (no restitution from a minor of money/ services under Indian rule); guardians not liable unless they contracted", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 7,
    756, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["General contract principles (privity, Beswick v Beswick, minors'' capacity) used; whether the Contract Act of Bhutan 2013 gives third-party beneficiaries a right to sue and its minors'' provisions were not read: legal expert to confirm."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Law", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-law2010-case2', 4, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 4.0, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Under the restrictive theory of sovereign immunity, a foreign State is NOT immune from the jurisdiction of local courts for its:', null, 'Most States now follow restrictive immunity: a State keeps immunity for sovereign acts (jure imperii) but not for commercial transactions (jure gestionis) - see the UN Convention on Jurisdictional Immunities of States 2004, Art. 10.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Acts of its armed forces in war', false, 1), ('B', 'Commercial or private-law acts (acta jure gestionis)', true, 2), ('C', 'Legislative acts', false, 3), ('D', 'Acts of sovereign authority (acta jure imperii)', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Under Article 99 of the UN Charter, the Secretary-General may bring to the attention of the Security Council:', null, 'Article 99 gives the Secretary-General a political power of his own to alert the Security Council to threats to peace (used, for example, on the Congo in 1960 and Gaza in 2023).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Any matter which in his opinion may threaten the maintenance of international peace and security', true, 1), ('B', 'Only budget matters', false, 2), ('C', 'Only matters referred to him by the General Assembly', false, 3), ('D', 'Only disputes between permanent members', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Under Article 63 of the UN Charter, agreements bringing specialized agencies (such as WHO) into relationship with the United Nations are made by the:', null, 'ECOSOC negotiates relationship agreements with specialized agencies, approved by the General Assembly (Art. 63), and coordinates their work (Arts. 57 and 63(2)).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Trusteeship Council', false, 1), ('B', 'International Court of Justice', false, 2), ('C', 'Security Council', false, 3), ('D', 'Economic and Social Council, subject to the approval of the General Assembly', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Under Article 2(1) of the International Covenant on Economic, Social and Cultural Rights, each State Party undertakes to achieve the rights in the Covenant:', null, 'ICESCR Art. 2(1) requires ''progressive realization'' using the maximum of available resources, while some duties (non-discrimination, minimum core) apply at once; ICCPR rights are to be respected immediately.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Only if the General Assembly provides funds', false, 1), ('B', 'Only for its own citizens and never for aliens', false, 2), ('C', 'Immediately and in full on ratification', false, 3), ('D', 'Progressively, to the maximum of its available resources', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Under Article 9 of the Vienna Convention on Diplomatic Relations 1961, the receiving State may, at any time and without having to explain its decision, declare a member of the diplomatic staff of a mission:', null, 'Article 9: the receiving State may declare any member of the diplomatic staff persona non grata (or other staff ''not acceptable'') without giving reasons; the sending State must recall the person or end his functions, failing which the receiving State may refuse to recognise him as a member of the mission.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A refugee', false, 1), ('B', 'A stateless person', false, 2), ('C', 'Persona non grata', true, 3), ('D', 'An honorary consul', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The UN programme whose main task is to help developing countries with development assistance, through country offices, is the:', null, 'UNDP (1965), reporting to the General Assembly through ECOSOC and its Executive Board, funds and coordinates development work in about 170 countries, including Bhutan.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'N6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'UN Office on Drugs and Crime', false, 1), ('B', 'UN Security Council', false, 2), ('C', 'International Court of Justice', false, 3), ('D', 'United Nations Development Programme (UNDP)', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Under Article 94(2) of the UN Charter, if a party to a case fails to perform the obligations of a judgment of the International Court of Justice, the other party:', null, 'Each member undertakes to comply with ICJ decisions in cases to which it is a party (Art. 94(1)); on non-compliance the other party may go to the Security Council (Art. 94(2)) - there is no ICJ enforcement force, and the veto can block action.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'N7', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Has no remedy at all under the Charter', false, 1), ('B', 'May have recourse to the Security Council, which may make recommendations or decide on measures', true, 2), ('C', 'Must start the case again before the General Assembly', false, 3), ('D', 'May ask the ICJ to send its own police force', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In the Kyoto Protocol''s first commitment period (2008-2012), the developed (Annex I) countries together agreed to reduce their greenhouse gas emissions to:', null, 'Kyoto Art. 3(1): Annex I Parties to cut overall emissions by at least 5% below 1990 levels in 2008-2012, with individual binding targets in Annex B (e.g. EU -8%); stabilisation at 1990 levels by 2000 was only the UNFCCC aim.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'N8', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The 2000 level', false, 1), ('B', 'At least 5% below 1990 levels', true, 2), ('C', '50% below 1990 levels', false, 3), ('D', 'Zero (net zero)', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Under Article 18 of the Vienna Convention on the Law of Treaties 1969, a State that has signed a treaty subject to ratification, until it has made clear its intention not to become a party, is obliged to:', null, 'Signature subject to ratification does not bind a State to the treaty''s terms, but Article 18 obliges it in good faith not to defeat the treaty''s object and purpose until it makes clear it will not become a party (as the US did for the Rome Statute in 2002).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'N9', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Refrain from acts which would defeat the object and purpose of the treaty', true, 1), ('B', 'Ratify the treaty within one year', false, 2), ('C', 'Nothing at all until it ratifies', false, 3), ('D', 'Apply every provision of the treaty in full', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'When a State recognises another State by conduct - for example by concluding a bilateral treaty with it or exchanging diplomatic envoys - without any formal declaration, this is called:', null, 'Recognition may be express (a declaration or note) or implied from acts that clearly show the intention to treat the entity as a State, such as a bilateral treaty or the exchange of ambassadors.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'N10', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Implied (tacit) recognition', true, 1), ('B', 'Conditional recognition', false, 2), ('C', 'Premature recognition', false, 3), ('D', 'Collective recognition', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Under Article 36(2) of the Statute of the International Court of Justice, a State may accept the Court''s jurisdiction as compulsory, in relation to any other State accepting the same obligation, by:', null, 'The ICJ''s contentious jurisdiction rests on consent: special agreement, a compromissory clause in a treaty (Art. 36(1)), or optional-clause declarations (Art. 36(2)) on a reciprocal basis; joining the UN alone does not give jurisdiction.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'N11', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A decision of the Security Council', false, 1), ('B', 'A resolution of the General Assembly', false, 2), ('C', 'A declaration under the ''optional clause''', true, 3), ('D', 'Signing the UN Charter alone', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N11';
commit;

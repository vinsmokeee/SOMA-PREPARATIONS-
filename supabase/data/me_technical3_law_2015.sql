-- ME Paper III (Technical, Law): BCSE 2015, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'law', 'Law' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'law') is null then raise exception 'unknown specialisation law'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '‘International law’ is synonymous with:', null, '''Law of Nations'' (jus gentium, droit des gens) is the older name for international law; the term ''international law'' was coined by Bentham in 1789.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Law", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Human rights', false, 1), ('B', 'Customary law', false, 2), ('C', 'International humanitarian law', false, 3), ('D', 'Law of Nations', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is not associated with the UNO?', null, 'ASEAN is a regional organisation of South-East Asian States; the ILO and WHO are UN specialised agencies.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Law", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ASEAN', true, 1), ('B', 'WHO', false, 2), ('C', 'ILO', false, 3), ('D', 'All of the above', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Hugo Grotius popularly known as father of International Law was born in:', null, 'Hugo Grotius (1583-1645), author of De Jure Belli ac Pacis (1625), was born in Delft in Holland (the Dutch Republic).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Law", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Holland', true, 1), ('B', 'France', false, 2), ('C', 'Sweden', false, 3), ('D', 'England', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What are countervailing measures?', null, 'Countervailing duties/ measures are taken by an importing State to offset subsidies (prohibited or actionable under the WTO Agreement on Subsidies and Countervailing Measures) given by another State that injure its domestic industry.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Law", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Measures which a national government may initiate against another State when that other State has not subsidised any of its domestic industries', false, 1), ('B', 'Measures which a national government may initiate against another State when that other State has not illegally subsidised any its domestic industries', false, 2), ('C', 'Measures which a State may initiate against another State when that other State has illegally subsidised any of its domestic industries', true, 3), ('D', 'Measures which a State may initiate against another State when that other State has legally subsidised any of its domestic industries', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which are the formal sources of international law?', null, 'Article 38(1) of the ICJ Statute: treaties, custom and general principles of law are the formal sources; judicial decisions and teachings are only ''subsidiary means''; General Assembly resolutions are not a formal source.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Law", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'General Assembly resolutions', false, 1), ('B', 'Treaties, custom and general principles of law', true, 2), ('C', 'All of the above', false, 3), ('D', 'Custom, treaties and judicial decisions', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The closely guarded formula for making Coca-Cola is an example of what type of IP?', null, 'A trade secret protects confidential business information (like the Coca-Cola formula) for as long as it is kept secret; a patent would have required public disclosure.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Law", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Trade Secret', true, 1), ('B', 'Patent', false, 2), ('C', 'Copyright', false, 3), ('D', 'Trademark', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Where can you test nuclear weapons, allowable by international law?', null, 'Nuclear tests are banned in Antarctica (Antarctic Treaty 1959), on the Moon (Outer Space Treaty 1967, Moon Agreement) and under water/ in the atmosphere (Partial Test Ban Treaty 1963), which covers the Corfu Channel.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Law", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The Moon', false, 1), ('B', 'Corfu channel', false, 2), ('C', 'None of the above', true, 3), ('D', 'Antarctica', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the first article in the Universal Declaration of Human Rights?', null, 'UDHR Article 1: ''All human beings are born free and equal in dignity and rights.'' Option a is Article 3, b Article 5 and d Article 7.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Law", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'All are equal before the law and are entitled without any discrimination to equal protection of the law', false, 1), ('B', 'All human beings are born free and equal in dignity and rights', true, 2), ('C', 'Everyone has the right to life, liberty and security of person', false, 3), ('D', 'No one shall be subjected to torture or to cruel, inhuman or degrading treatment or punishment', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of these is not a recognized criterion for statehood?', null, 'The Montevideo Convention (1933), Article 1: permanent population, defined territory, government and capacity to enter into relations with other States; an army is not required.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Law", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Defined territory', false, 1), ('B', 'An army', true, 2), ('C', 'Permanent population', false, 3), ('D', 'Government', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The term “source of International Law” unquestionably includes:', null, 'Article 38(1)(b) of the ICJ Statute names ''international custom, as evidence of a general practice accepted as law''; regional custom and treaties bind only certain States, and not all treaties are sources of general law.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Law", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'An international custom, for which there is sufficient evidence of its existence', true, 1), ('B', 'A regional treaty', false, 2), ('C', 'All international treaties', false, 3), ('D', 'A regional custom', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'There is a hierarchy among the ICJ Statute’s Article 38 sources of International Law, in that:', null, 'Article 38(1)(d) calls judicial decisions and the teachings of highly qualified publicists ''subsidiary means'' for determining rules of law; otherwise there is no formal hierarchy.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Law", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Those listed first take precedence over those listed later', false, 1), ('B', 'Treaties, the first listed source, necessarily carry more weight than any other source', false, 2), ('C', 'Any sources not therein listed are necessarily secondary to those listed in Article 38', false, 3), ('D', 'Some Article 38 sources are designated as “subsidiary” sources', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'State X and State Y enter into a treaty, creating mutual obligations under International Law. State X’s Supreme Court subsequently determines that this treaty violates the State X Constitution. Under International Law:', null, 'A State may not invoke its internal law, even its constitution, as justification for failure to perform a treaty (VCLT Article 27; Article 46 allows invalidity only for a manifest violation of a rule of fundamental importance on competence).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Law", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The domestic tribunals of State X need not apply International Law', false, 1), ('B', 'The domestic tribunals of State X may choose between the application of the State X law and International Law.', false, 2), ('C', 'State X must comply with its treaty obligations', true, 3), ('D', 'State X need not comply with its treaty obligations', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Codification of international law was first attempted in 1789 by:', null, 'Jeremy Bentham, who coined the term ''international law'' in 1789, proposed a codification of the whole of international law at that time.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Law", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Hugo Grotius', false, 1), ('B', 'Bentham', true, 2), ('C', 'Czar Nicholas', false, 3), ('D', 'Abbe Gregoire', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'State X is a small area on the Mediterranean Sea. It is not a part of either France or Italy. It is not a member of the United Nations. X possesses international personality:', null, 'International personality follows from statehood; UN membership or membership of any organisation is not required (e.g. Switzerland was not a UN member until 2002).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Law", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'If it is both a State and it becomes a member of an international organization', false, 1), ('B', 'Only if it ultimately attains UN membership', false, 2), ('C', 'If it is a State', true, 3), ('D', 'Regardless of whether it is a State or not', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following statement is false?', null, 'International law is binding law; the lack of a central legislature does not deprive it of legal force - States accept and comply with it, and courts apply it.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Law", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A state may not rely on its own domestic law as a defense to a breach of International Law', false, 1), ('B', '“Public” International Law deals with relations between States, while “private” International Law deals with relations between individuals that may be affected by State treaties', false, 2), ('C', 'In determining whether a common State practice is International Law, all of the following sources may be examined: a) custom; b) general principles of law; c) judicial decisions; and d) learned treatises by qualified jurists', false, 3), ('D', 'International Law is not really law that binds State relations because there is no international legislative body', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In the treaty law, a fundamental change in the circumstance is:', null, 'Rebus sic stantibus (VCLT Article 62) - a fundamental change of circumstances may be invoked, in narrow conditions, to terminate or withdraw from a treaty.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Law", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Pacta sunt servanda', false, 1), ('B', 'Jus cogens', false, 2), ('C', 'Jus ad bellum', false, 3), ('D', 'Rebus sic stantibus', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Identify the statement which is not related to res communis:', null, 'Res communis areas (high seas, outer space) cannot be placed under any State''s sovereignty; the airspace above a State''s territory is under its complete and exclusive sovereignty (Chicago Convention Article 1).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Law", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Consists of the air space', true, 1), ('B', 'Consists of the outer space', false, 2), ('C', 'Consists of the high seas', false, 3), ('D', 'Not capable of being placed under sovereignty', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The maximum limit of the contiguous zone is ___________ nautical miles from the territorial sea baselines.', null, 'UNCLOS Article 33(2): the contiguous zone may not extend beyond 24 nautical miles from the baselines of the territorial sea.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Law", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '100', false, 1), ('B', '24', true, 2), ('C', '12', false, 3), ('D', '200', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which one of the following is not a multilateral treaty on outer space?', null, 'The Chicago Convention (1944) governs international civil aviation; the others are UN outer space treaties (Rescue Agreement 1968, Liability Convention 1972, Moon Agreement 1979).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Law", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Agreement Governing the Activities of States on the Moon and Other Celestial Bodies.', false, 1), ('B', 'Convention on International Liability for Damage Caused by Space Objects', false, 2), ('C', 'Agreement on the Rescue of Astronauts, the Return of Astronauts and the Return of Objects Launched into Outer Space', false, 3), ('D', 'Chicago Convention on International Civil Aviation', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'All of the following are results of the Rio UN Conference on Environment and Development, popularly known as the Earth Summit, EXCEPT:', null, 'The 1992 Rio Earth Summit produced Agenda 21, the Rio Declaration, the Forest Principles and opened the CBD and UNFCCC for signature; the 1933 London Convention on fauna and flora is far older.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Law", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Agenda 21', false, 1), ('B', 'The Framework Convention on Climate Change', false, 2), ('C', 'The Convention relative to the Preservation of Fauna and Flora in their Natural State', true, 3), ('D', 'The Convention on Biological Diversity', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of these is true about International Court of Justice and Permanent Court of International Justice?', null, 'The PCIJ was set up under Article 14 of the League of Nations Covenant; the ICJ (1945) succeeded it, and the ICJ Statute is based on the PCIJ Statute.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Law", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'All of the above', true, 1), ('B', 'ICJ succeeds PCIJ', false, 2), ('C', 'Statute of ICJ is based on the statute of PCIJ', false, 3), ('D', 'PCIJ was formed under the covenant of league of nations', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Jurisdiction of the ICJ is based on:', null, 'The ICJ''s contentious jurisdiction rests on the consent of the States parties - by special agreement, a compromissory clause, optional clause declarations (Article 36(2)) or forum prorogatum.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Law", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Statute of ICJ', false, 1), ('B', 'Consent of the parties', true, 2), ('C', 'Veto power of permanent members of security council', false, 3), ('D', 'Sovereignty of United Nations', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which document establishes the “state as a person of international law”?', null, 'The Montevideo Convention on the Rights and Duties of States (1933), Article 1, states that ''the State as a person of international law'' should possess the four qualifications of statehood.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Law", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1933 Montevideo Convention on the Rights and Duties of States', true, 1), ('B', 'Peace of Westphalia, 1648', false, 2), ('C', 'Statute of the International Criminal Court', false, 3), ('D', '1968 Hartford Convention on the Obligations of States', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'According to the United Nations Charter in the General Assembly, voting is on the basis of:', null, 'UN Charter Article 18(1): each member of the General Assembly has one vote.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Law", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M31', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M31' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Percentage of the UN budget that the member state provides', false, 1), ('B', 'One vote for each member state', true, 2), ('C', 'Geographic regional bloc', false, 3), ('D', 'Human rights record', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M31';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'How many states signed the UN Charter when it was first established in 1945?', null, 'The UN had 51 original members: 50 States signed the Charter at San Francisco on 26 June 1945 and Poland signed later in 1945.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Law", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M32', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M32' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '39', false, 1), ('B', '72', false, 2), ('C', '51', true, 3), ('D', '191', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M32';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The International Criminal Court has jurisdiction over the following crimes, with the exception of:', null, 'Rome Statute Article 5: genocide, crimes against humanity, war crimes and the crime of aggression; terrorism as such is not within the ICC''s jurisdiction.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Law", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M33', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M33' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'War crimes', false, 1), ('B', 'Genocide', false, 2), ('C', 'Terrorism', true, 3), ('D', 'Crimes against humanity', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M33';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A judge explains to the courtroom observers that she has sentenced a convicted murderer to death in order to prevent others from committing an offence. What punishment justification is the judge offering?', null, 'General deterrence aims to discourage other people in society from offending; specific deterrence aims to discourage the offender himself.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Law", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M35', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M35' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Specific deterrence', false, 1), ('B', 'Incapacitation', false, 2), ('C', 'Rehabilitation', false, 3), ('D', 'General deterrence', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M35';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'UNHCR, the UN Refugee Agency, protects and assists', null, 'UNHCR''s mandate is to protect and assist refugees and others forcibly displaced by war, conflict and persecution (and stateless people); not people moving to work or study.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Law", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M36', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M36' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'People who lost their homes in natural disaster', false, 1), ('B', 'All of the above', false, 2), ('C', 'People who want to work or study overseas', false, 3), ('D', 'People displaced by war and persecution', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M36';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the legal definition of a refugee?', null, '1951 Refugee Convention Article 1A(2): a refugee is a person outside his or her country owing to a well-founded fear of being persecuted for reasons of race, religion, nationality, membership of a particular social group or political opinion.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Law", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M37', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M37' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A person who has come to another country to claim asylum', false, 1), ('B', 'None of the above', false, 2), ('C', 'A person who has a well-founded fear of persecution in their own country', true, 3), ('D', 'A person who has been persecuted in their own country', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M37';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Private international law, also known as __________________ of laws, aims to resolve disputes between parties from different jurisdictions.', null, 'Private international law is also called the conflict of laws: it decides which court has jurisdiction, which law applies and whether foreign judgments are recognised.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Law", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M38', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M38' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Contrast', false, 1), ('B', 'Conflict', true, 2), ('C', 'Resolution', false, 3), ('D', 'Concession', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M38';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '________________ is the reference of a dispute to an impartial (third) person chosen by the parties who agree in advance to abide by the award issued after the hearing.', null, 'Arbitration: the parties refer the dispute to an impartial arbitrator they choose and agree in advance to be bound by the award; a mediator only helps the parties settle.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Law", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M39', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M39' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Mediation', false, 1), ('B', 'Negotiation', false, 2), ('C', 'Arbitration', true, 3), ('D', 'Litigation', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M39';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Contracting parties will often include a clear__________________ clause that states which laws a court should apply in case of dispute.', null, 'A choice of law (governing law) clause states which legal system governs the contract; a jurisdiction clause chooses the court.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Law", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M40', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M40' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Jurisdiction', false, 1), ('B', 'Assignment', false, 2), ('C', 'Choice of law', true, 3), ('D', 'Termination', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M40';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What does CEDAW stand for?', null, 'CEDAW = Convention on the Elimination of All Forms of Discrimination against Women (1979).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Law", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M41', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M41' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Convention on the Elimination of All Forms of Discrimination against Women', true, 1), ('B', 'All of the above', false, 2), ('C', 'Convention on the Elimination of Discrimination against Women', false, 3), ('D', 'Convention on Ending Discrimination against Women', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M41';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'CEDAW applies to:', null, 'CEDAW protects all women and girls, whatever their age; its Committee treats discrimination against girls (e.g. child marriage, education) as covered.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Law", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M42', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M42' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Girls and women of all ages', true, 1), ('B', 'Women only', false, 2), ('C', 'Women of 18 years and above', false, 3), ('D', 'Adolescent girls and women only', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M42';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which human rights agreements describe girls’ rights:', null, 'Girls'' rights are set out in the CRC (as children), CEDAW (as females) and the UDHR (as human beings).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Law", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M43', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M43' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Universal Declaration of Human Rights', false, 1), ('B', 'Convention on the Elimination of All Forms of Discrimination against Women', false, 2), ('C', 'Convention on the Rights of the Child', false, 3), ('D', 'All of the above', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M43';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Regarding marriage, CEDAW says:', null, 'CEDAW Article 16(2): the betrothal and marriage of a child has no legal effect, and States must specify a minimum age for marriage and make registration of marriages compulsory.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Law", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M44', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M44' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'None of the above', false, 1), ('B', 'Marriage can take place at any age, if parents of the bride and groom agree', false, 2), ('C', 'If local customs and traditions are followed, marriages do not need to be registered', false, 3), ('D', 'Governments should specify a minimum age for marriage', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M44';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Optional Protocol to CEDAW:', null, 'The Optional Protocol (1999) is a separate treaty that lets individuals or groups submit complaints to the CEDAW Committee and allows inquiries, giving further protection.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Law", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M45', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M45' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'All of the above', true, 1), ('B', 'Further protects the rights of girls and women.', false, 2), ('C', 'Is an international agreement', false, 3), ('D', 'Allows girls and women to bring complaints to the attention of the CEDAW Committee', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M45';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of these is NOT a need?', null, 'Food, shelter and water are basic needs for survival; a computer is useful but not a basic need.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Law", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M46', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M46' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Computer', true, 1), ('B', 'Shelter', false, 2), ('C', 'Water', false, 3), ('D', 'Food', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M46';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Why do children need a separate convention for their human rights?', null, 'Children have particular needs and vulnerabilities (care, development, protection from exploitation) that call for special protection, although general human rights treaties also apply to them.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Law", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M47', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M47' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'All of the above', false, 1), ('B', 'Because children and young people have distinct needs and require special protection to ensure their rights are upheld', true, 2), ('C', 'Because other human rights treaties do not apply to them', false, 3), ('D', 'Because human rights and children’s rights are separate issues', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M47';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The act by which a state, in compliance with a formal demand or request, surrenders to another state an alleged offender or fugitive criminal who has sought refuge in the territory of the first state, in order to stand trial or complete prison term is called:', null, 'Extradition is the formal surrender of an accused or convicted person by one State to another at its request, usually under a treaty.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Law", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M49', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M49' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Extraterritoriality', false, 1), ('B', 'Extraction', false, 2), ('C', 'Extradition', true, 3), ('D', 'Deportation', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M49';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The minimum requirements for obtaining a patent are that the invention must be:', null, 'Patentability requires novelty, an inventive step (non-obviousness) and industrial applicability (usefulness) (TRIPS Article 27(1)).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Law", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M50', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M50' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Novel', false, 1), ('B', 'Useful or capable of industrial application', false, 2), ('C', 'Non-obvious or include an inventive step', false, 3), ('D', 'All of the above.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M50';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Explain the differences between signature, ratification and accession with regard to the law of treaties.

a) Signature (2 marks)', 'a) Signature: once a treaty''s text is negotiated and adopted, signature by authorised representatives authenticates the text as final (VCLT Article 10). Where the treaty is subject to ratification - the usual case for multilateral treaties - signature does not make the State a party or bind it to the treaty''s provisions; it shows the State''s intention to consider becoming a party. It does, however, oblige the State to refrain from acts that would defeat the object and purpose of the treaty until it makes clear that it will not become a party (Article 18). In some treaties (often bilateral or simple agreements) signature itself expresses consent to be bound, if the treaty provides or the parties agree (Article 12).', null, '[{"point": "Signature: authenticates the agreed text (VCLT Article 10); for treaties subject to ratification it expresses willingness to proceed and does not bind the State to the treaty, but creates an obligation not to defeat its object and purpose (Article 18); signature binds only where the treaty or parties so provide (Article 12)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Law", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-law2015-s1', 1, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'S1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Explain the differences between signature, ratification and accession with regard to the law of treaties.

b) Ratification (1.5 marks)', 'b) Ratification: the international act by which a State that has signed establishes on the international plane its consent to be bound (Articles 2(1)(b) and 14). It follows the State''s internal procedure (e.g. approval by Parliament - in Bhutan under Article 10(25) of the Constitution) and is completed by exchanging instruments (bilateral) or depositing the instrument of ratification with the depositary (multilateral) (Article 16). The treaty then binds the State once it enters into force.', null, '[{"point": "Ratification: the international act by which a State that signed confirms its consent to be bound (Articles 2(1)(b), 14), after domestic approval (in Bhutan, Parliament), by exchange or deposit of the instrument (Article 16)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Law", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-law2015-s1', 2, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'S1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Explain the differences between signature, ratification and accession with regard to the law of treaties.

c) Accession (1.5 marks)', 'c) Accession: the act by which a State that did not sign the treaty becomes a party to it, usually after the signature period has closed or after the treaty has entered into force (Article 15). It has the same legal effect as signature plus ratification, but it is done in a single step by depositing an instrument of accession.', null, '[{"point": "Accession: consent to be bound by a State that did not sign, usually after the treaty is closed for signature or in force (Article 15); same legal effect as ratification, one step", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Law", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-law2015-s1', 3, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'S1c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S1c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Explain whether Bhutan is a dualist or a monist country in light of the relevant provisions of the Constitution of Bhutan.', 'Monism treats international law and national law as one legal order, so a treaty binding on the State applies directly in its courts (e.g. the Netherlands). Dualism treats them as two separate orders, so a treaty binds the State internationally but has effect inside the country only when the legislature turns it into domestic law (e.g. the United Kingdom, India).
Bhutan''s Constitution (2008) answers the question in Article 10(25): international conventions, covenants, treaties, protocols and agreements entered into by the Kingdom are deemed to be law of the Kingdom only upon ratification by Parliament, unless they are inconsistent with the Constitution. Article 1 makes the Constitution the supreme law of the State, so a treaty that conflicts with it cannot become law.
So a treaty signed by the Government does not by that fact become domestic law; an act of the legislature (Parliament''s ratification) is required, and the Constitution prevails over treaties. This is the essence of dualism. But once Parliament ratifies, the treaty is ''deemed to be law'' directly, without a separate implementing statute - a feature of monism. Bhutan is therefore best described as a dualist country with a monist element in incorporation (a modified or soft dualist approach).', null, '[{"point": "Explains monism (one legal order; treaties apply directly in domestic law) and dualism (two separate orders; treaties need an act of the legislature to take effect domestically)", "marks": 1.5}, {"point": "Article 10(25): international conventions, covenants, treaties, protocols and agreements entered into by the Kingdom are deemed law of the Kingdom only upon ratification by Parliament, unless inconsistent with the Constitution", "marks": 1.5}, {"point": "Article 1: the Constitution is the supreme law - a treaty inconsistent with it does not become law; laws must conform to it", "marks": 1}, {"point": "Conclusion: Bhutan is essentially dualist (needs Parliament''s act before a treaty is domestic law), with a monist feature - once ratified the treaty becomes law without separate implementing legislation (a ''modified dualist'' approach)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Law", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'S2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Can the human rights set forth in the UN International Covenant on Civil and Political Rights be derogated?', 'Yes, but only some rights, and only in strict conditions. Article 4 of the ICCPR allows a State Party to take measures derogating from its obligations:
1. Situation: only in a time of public emergency which threatens the life of the nation and the existence of which is officially proclaimed (e.g. war, serious internal disorder, a major disaster).
2. Limits: the measures must be only to the extent strictly required by the exigencies of the situation (necessity and proportionality, temporary), must not be inconsistent with the State''s other obligations under international law, and must not involve discrimination solely on the ground of race, colour, sex, language, religion or social origin.
3. Procedure: the State must immediately inform the other States Parties, through the UN Secretary-General, of the provisions it has derogated from and the reasons, and inform them again when the derogation ends (Article 4(3)).
4. Non-derogable rights: Article 4(2) forbids any derogation from Article 6 (right to life), 7 (freedom from torture or cruel, inhuman or degrading treatment), 8(1) and (2) (slavery and servitude), 11 (no imprisonment merely for inability to fulfil a contract), 15 (no retroactive criminal law), 16 (recognition as a person before the law) and 18 (freedom of thought, conscience and religion). The Human Rights Committee (General Comment 29) adds that some other guarantees, such as fair-trial essentials and humane treatment of detainees, cannot in practice be suspended. Derogation also differs from the ordinary limitation clauses in some articles (e.g. 12, 19, 21, 22), which allow restrictions for public order, health or morals at all times.', null, '[{"point": "Yes, under Article 4, in a time of public emergency which threatens the life of the nation and is officially proclaimed", "marks": 1}, {"point": "Conditions: only to the extent strictly required by the situation; not inconsistent with other international obligations; no discrimination solely on race, colour, sex, language, religion or social origin", "marks": 1.5}, {"point": "Procedure: immediately inform other States Parties through the UN Secretary-General of the provisions derogated and reasons, and of the end of the derogation (Article 4(3))", "marks": 1}, {"point": "Non-derogable rights (Article 4(2)): life (6), torture (7), slavery and servitude (8(1),(2)), imprisonment for inability to fulfil a contract (11), non-retroactivity of criminal law (15), recognition as a person before the law (16), freedom of thought, conscience and religion (18)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Law", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'S3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Describe the differences and similarities between the common law and the civil law system.', 'Differences:
1. Sources of law - in the common law system (England, the USA, India, Australia) judicial decisions are a primary source and lower courts are bound by higher courts'' decisions (stare decisis); in the civil law system (France, Germany, Japan, most of Europe and Latin America) the main source is comprehensive written codes enacted by the legislature, and decisions do not formally bind other courts.
2. Role of the judge - common law judges make and develop law through precedent; civil law judges apply and interpret the code and are not regarded as law-makers.
3. Procedure - common law trials are adversarial: the parties'' lawyers present evidence and cross-examine while the judge is a neutral umpire, sometimes with a jury; civil law trials are inquisitorial: the judge directs the investigation and questioning, mostly on written files, and juries are rare.
4. Origin and method - common law grew from English customary law and court decisions and reasons from case to case; civil law comes from Roman law (Justinian''s Corpus Juris Civilis) and the Napoleonic and German codes and reasons from general principles in the code, with legal scholars'' writings carrying great weight.
Similarities: both aim at justice, certainty and the protection of rights under the rule of law; both have legislatures that make statutes, which are a major source in common law countries too; both have independent courts that interpret the law, give reasoned judgments and have systems of appeal; and both recognise constitutions as supreme law.
The systems are converging: common law countries codify more and more law, while civil law courts give weight to consistent case law (jurisprudence constante). Many countries are mixed systems.', null, '[{"point": "Differences: main source - judicial precedent/ stare decisis vs comprehensive written codes; role of the judge - law-maker through precedent vs applies/ interprets the code", "marks": 1.5}, {"point": "Differences: procedure - adversarial (lawyers lead, judge umpire, juries) vs inquisitorial (judge investigates, written procedure); origin - English customary law vs Roman law and the Napoleonic/ German codes; weight of scholarly writing", "marks": 1.5}, {"point": "Similarities: both protect rights and justice, rely on legislation (statutes are important in common law too), courts interpret law and give reasoned judgments, appeal systems, rule of law and independent judiciary", "marks": 1.5}, {"point": "Convergence: common law countries codify more and civil law courts follow settled case law (jurisprudence constante); examples of each system", "marks": 0.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Law", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'S4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
BBS is a national television broadcaster which owns and operates the popular website bbs.bt. It publishes a variety of news and entertainment content.
Your friend Karma has been working full time as a digital content producer at BBS for the last twelve months. He reports to the Head of Content, Phuntsho, and his job includes creating multi-media news stories.
In May 2015 the famous rock star Ugyen Pandey releases his much-anticipated new album "Yueki Bum". To promote the new album Pandey Pvt Ltd (Ugyen Pandey''s recording company) makes a series of music videos in which Ugyen Pandey performs songs from the album. Pandey Pvt Ltd uploads these videos onto Ugyen Pandey''s YouTube Channel. Note that Pandey Pvt Ltd produced "Yueki Bum" and owns the rights to the sound recording.
Phuntsho learnt that Ugyen Pandey will soon be traveling around Bhutan to perform, and arranges for Karma to interview Ugyen Pandey in his luxury hotel suite at the Tashi Taj. The interview goes well with Ugyen Pandey providing many insights about his new album and his plans for a national tour.
Karma goes home and stays up all night writing his article, which he is sure will impress his boss.
The article contains Karma''s interview with Ugyen Pandey which he reproduces word for word. Karma decides to make his article more appealing by adding some footage from the music videos on Ugyen Pandey''s YouTube Channel. He downloads four of the most popular videos and then edits them into 45-second clips which he then joins together. Karma intends that the "mash-up" will be accessible via a button displayed on the website in a box in the centre of the article.
Unfortunately all of Karma''s content is rejected by Phuntsho on the grounds that the publication will expose bbs.bt to the risk of serious legal action.
Karma comes to you seeking advice as to whether Phuntsho is correct in his assessment. Will publication of Karma''s content expose bbs.bt to the risk of legal action?

1. Is information in an interview protected by copyright law? (2 marks)', 'Copyright protects the original expression of ideas, not the ideas, facts or information themselves. So the information Ugyen Pandey gave - facts about his album and his tour plans - is not protected, and anyone may report it in his or her own words.
However, the particular words of an interview can be protected as a literary work once they are recorded or written down: Ugyen Pandey''s own spoken sentences may give him copyright in his expression, and Karma''s notes, transcript and article are his original literary work (owned by BBS as his employer). Reproducing the interview word for word therefore touches copyright, although, as discussed below, an interview given to a journalist for publication carries an implied licence to publish it.', null, '[{"point": "Information, facts and ideas as such are not protected - only their original expression in a fixed form (idea-expression rule); anyone may report what was said in substance (1)", "marks": 1}, {"point": "The words of the interview may be protected as a literary work once recorded/ written - Pandey''s own spoken words and Karma''s write-up/ transcript (owned by BBS as his employer) (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan-specific copyright points written by Claude from general copyright principles and WIPO summaries of the Copyright Act of the Kingdom of Bhutan 2001: an expert should confirm how the Act treats interviews/ spoken words, employer ownership of works made in employment, and the quotation and information exceptions (section numbers deliberately not cited)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Law", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-law2015-case1', 1, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
BBS is a national television broadcaster which owns and operates the popular website bbs.bt. It publishes a variety of news and entertainment content.
Your friend Karma has been working full time as a digital content producer at BBS for the last twelve months. He reports to the Head of Content, Phuntsho, and his job includes creating multi-media news stories.
In May 2015 the famous rock star Ugyen Pandey releases his much-anticipated new album "Yueki Bum". To promote the new album Pandey Pvt Ltd (Ugyen Pandey''s recording company) makes a series of music videos in which Ugyen Pandey performs songs from the album. Pandey Pvt Ltd uploads these videos onto Ugyen Pandey''s YouTube Channel. Note that Pandey Pvt Ltd produced "Yueki Bum" and owns the rights to the sound recording.
Phuntsho learnt that Ugyen Pandey will soon be traveling around Bhutan to perform, and arranges for Karma to interview Ugyen Pandey in his luxury hotel suite at the Tashi Taj. The interview goes well with Ugyen Pandey providing many insights about his new album and his plans for a national tour.
Karma goes home and stays up all night writing his article, which he is sure will impress his boss.
The article contains Karma''s interview with Ugyen Pandey which he reproduces word for word. Karma decides to make his article more appealing by adding some footage from the music videos on Ugyen Pandey''s YouTube Channel. He downloads four of the most popular videos and then edits them into 45-second clips which he then joins together. Karma intends that the "mash-up" will be accessible via a button displayed on the website in a box in the centre of the article.
Unfortunately all of Karma''s content is rejected by Phuntsho on the grounds that the publication will expose bbs.bt to the risk of serious legal action.
Karma comes to you seeking advice as to whether Phuntsho is correct in his assessment. Will publication of Karma''s content expose bbs.bt to the risk of legal action?

2. Identify the possible copyrights and their owners. (5 marks)', '1. Musical works and lyrics of the songs - owned by the composer and lyricist (Ugyen Pandey if he wrote them, or other songwriters) or by a music publisher to whom they assigned the rights.
2. Sound recordings of ''Yueki Bum'' - owned by Pandey Pvt Ltd, which produced the album and owns the rights to the sound recording.
3. The music videos - audiovisual (cinematographic) works whose maker and owner is Pandey Pvt Ltd, which made and uploaded them; they include the music and recordings above.
4. Performers'' rights - Ugyen Pandey has related (neighbouring) rights in his recorded performances in the videos, and possibly copyright in his own words in the interview.
5. Karma''s article, interview transcript and edited mash-up - Karma created them in the course of his full-time employment, so the economic rights normally belong to his employer BBS (subject to his employment contract), while Karma keeps moral rights. The mash-up, however, is built from other people''s works, so it cannot be used without their permission.', null, '[{"point": "Musical works and lyrics of the songs - composer/ lyricist (Ugyen Pandey or the songwriters) or their publisher (1)", "marks": 1}, {"point": "Sound recordings of ''Yueki Bum'' - Pandey Pvt Ltd, the producer (stated) (1)", "marks": 1}, {"point": "Music videos (audiovisual/ cinematographic works) - Pandey Pvt Ltd as maker/ producer (1)", "marks": 1}, {"point": "Performers'' (related) rights of Ugyen Pandey in his performances; Pandey''s rights in his spoken words in the interview (1)", "marks": 1}, {"point": "Karma''s article, transcript and edited mash-up - works made in the course of employment, so economic rights belong to BBS (subject to his contract); the mash-up is a derivative of others'' works (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan-specific copyright points written by Claude from general copyright principles and WIPO summaries of the Copyright Act of the Kingdom of Bhutan 2001: an expert should confirm how the Act treats interviews/ spoken words, employer ownership of works made in employment, and the quotation and information exceptions (section numbers deliberately not cited)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Law", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-law2015-case1', 2, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
BBS is a national television broadcaster which owns and operates the popular website bbs.bt. It publishes a variety of news and entertainment content.
Your friend Karma has been working full time as a digital content producer at BBS for the last twelve months. He reports to the Head of Content, Phuntsho, and his job includes creating multi-media news stories.
In May 2015 the famous rock star Ugyen Pandey releases his much-anticipated new album "Yueki Bum". To promote the new album Pandey Pvt Ltd (Ugyen Pandey''s recording company) makes a series of music videos in which Ugyen Pandey performs songs from the album. Pandey Pvt Ltd uploads these videos onto Ugyen Pandey''s YouTube Channel. Note that Pandey Pvt Ltd produced "Yueki Bum" and owns the rights to the sound recording.
Phuntsho learnt that Ugyen Pandey will soon be traveling around Bhutan to perform, and arranges for Karma to interview Ugyen Pandey in his luxury hotel suite at the Tashi Taj. The interview goes well with Ugyen Pandey providing many insights about his new album and his plans for a national tour.
Karma goes home and stays up all night writing his article, which he is sure will impress his boss.
The article contains Karma''s interview with Ugyen Pandey which he reproduces word for word. Karma decides to make his article more appealing by adding some footage from the music videos on Ugyen Pandey''s YouTube Channel. He downloads four of the most popular videos and then edits them into 45-second clips which he then joins together. Karma intends that the "mash-up" will be accessible via a button displayed on the website in a box in the centre of the article.
Unfortunately all of Karma''s content is rejected by Phuntsho on the grounds that the publication will expose bbs.bt to the risk of serious legal action.
Karma comes to you seeking advice as to whether Phuntsho is correct in his assessment. Will publication of Karma''s content expose bbs.bt to the risk of legal action?

3. What are the three key steps involved in testing copyright infringement? See whether Karma''s work passes all three tests. (12 marks)', 'A copyright infringement claim is tested in three steps:
Step 1 - Does copyright subsist, and who owns it? The material must be a work or other protected subject matter (literary, musical, artistic or audiovisual work, sound recording, performance) that is original and fixed in some form, and protected in Bhutan (under the Copyright Act of the Kingdom of Bhutan 2001; works of other Berne Convention countries are also protected). Applied: the songs, the sound recordings and the music videos clearly are protected and owned by Pandey Pvt Ltd and the songwriters; Ugyen Pandey''s words in the interview are arguably protected once recorded.
Step 2 - Has the defendant done an act within the owner''s exclusive rights, in relation to the whole or a substantial part of the work? The exclusive rights include reproduction, adaptation and communication or making available to the public. ''Substantial'' is judged by quality, not just quantity - a short but important, recognisable part can be substantial. Applied: Karma downloaded four videos (reproduction), cut them into 45-second clips of the most popular material and joined them into a mash-up (reproduction and adaptation of substantial parts), and intended to make it available on bbs.bt through a button (communication to the public). The interview was reproduced word for word - the whole of it.
Step 3 - Was it done without the owner''s licence and without the protection of an exception? Applied: neither Pandey Pvt Ltd nor the songwriters gave a licence. Putting videos on YouTube is not permission to download, edit and re-publish them on another website; YouTube''s terms of service in fact forbid downloading except where YouTube allows it. A promotional mash-up for entertainment is not a quotation or a use needed for reporting news, so the exceptions are unlikely to cover it. For the interview, Ugyen Pandey agreed to be interviewed by a journalist knowing that it would be published, so there is an implied licence (consent) to publish it.
Conclusion: the mash-up passes all three tests of infringement - so publishing it would expose bbs.bt to a real risk of legal action (injunction, damages, removal, possibly offences under the Act) by Pandey Pvt Ltd, the songwriters and the performer. The interview passes steps 1 and 2 but most probably fails step 3 because of the implied licence, so it carries a low risk.', null, '[{"point": "Step 1 - does copyright subsist: original work/ protected subject matter, fixed, protected in Bhutan (Copyright Act 2001, Berne Convention); identify owner. Applied: songs, recordings, videos protected; interview words arguably protected (3)", "marks": 3}, {"point": "Step 2 - has an exclusive right been exercised in the whole or a substantial part: reproduction, adaptation, communication/ making available to the public; substantiality is quality not just quantity. Applied: downloading = reproduction, editing four 45-second clips = adaptation of the most popular/ recognisable parts, button on bbs.bt = communication to the public (4)", "marks": 4}, {"point": "Step 3 - done without the owner''s licence and no exception applies. Applied: no licence from Pandey Pvt Ltd/ composers; YouTube upload is not a licence to download and re-publish (platform terms forbid it); entertainment mash-up is not needed for news (3)", "marks": 3}, {"point": "Conclusion: mash-up fails all three tests -> infringement risk for BBS; interview: word-for-word reproduction but implied licence/ consent to publish -> low risk (2)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan-specific copyright points written by Claude from general copyright principles and WIPO summaries of the Copyright Act of the Kingdom of Bhutan 2001: an expert should confirm how the Act treats interviews/ spoken words, employer ownership of works made in employment, and the quotation and information exceptions (section numbers deliberately not cited)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Law", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-law2015-case1', 3, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 7.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
BBS is a national television broadcaster which owns and operates the popular website bbs.bt. It publishes a variety of news and entertainment content.
Your friend Karma has been working full time as a digital content producer at BBS for the last twelve months. He reports to the Head of Content, Phuntsho, and his job includes creating multi-media news stories.
In May 2015 the famous rock star Ugyen Pandey releases his much-anticipated new album "Yueki Bum". To promote the new album Pandey Pvt Ltd (Ugyen Pandey''s recording company) makes a series of music videos in which Ugyen Pandey performs songs from the album. Pandey Pvt Ltd uploads these videos onto Ugyen Pandey''s YouTube Channel. Note that Pandey Pvt Ltd produced "Yueki Bum" and owns the rights to the sound recording.
Phuntsho learnt that Ugyen Pandey will soon be traveling around Bhutan to perform, and arranges for Karma to interview Ugyen Pandey in his luxury hotel suite at the Tashi Taj. The interview goes well with Ugyen Pandey providing many insights about his new album and his plans for a national tour.
Karma goes home and stays up all night writing his article, which he is sure will impress his boss.
The article contains Karma''s interview with Ugyen Pandey which he reproduces word for word. Karma decides to make his article more appealing by adding some footage from the music videos on Ugyen Pandey''s YouTube Channel. He downloads four of the most popular videos and then edits them into 45-second clips which he then joins together. Karma intends that the "mash-up" will be accessible via a button displayed on the website in a box in the centre of the article.
Unfortunately all of Karma''s content is rejected by Phuntsho on the grounds that the publication will expose bbs.bt to the risk of serious legal action.
Karma comes to you seeking advice as to whether Phuntsho is correct in his assessment. Will publication of Karma''s content expose bbs.bt to the risk of legal action?

4. Identify and explain the defences that may be available to bbs.bt. (6 marks)', '1. Licence or consent - a defence if the owner agreed, expressly or by implication. Strong for the interview: Ugyen Pandey gave the interview to a BBS journalist for publication, so publishing it (accurately) is impliedly licensed. There is no licence for the music videos.
2. Fair use/ fair dealing for reporting current events, criticism or review - many laws allow use of a work for news reporting or review if it is fair and the source is acknowledged. A short extract shown to report on the new album could qualify, but a stand-alone mash-up of four popular videos is entertainment, takes substantial parts and competes with the original, so the defence is weak.
3. Quotation - the Copyright Act of the Kingdom of Bhutan 2001 allows quotation of a short part of a published work in another work, if it is compatible with fair practice, no more than the purpose justifies and the source and author are named. Short quotations from the songs or a brief clip within a review might be covered; four 45-second clips joined together are unlikely to be.
4. Use of an insubstantial part or incidental inclusion - not available here, because the clips are the most recognisable parts.
5. Linking or embedding - linking to or embedding the official YouTube videos (rather than copying them) generally avoids reproduction by BBS and is the safer course.
6. Innocent infringement - not a full defence; at most it may reduce damages.', null, '[{"point": "Licence/ consent: express or implied - strong for the interview (agreed to be interviewed for publication); none for the videos (1.5)", "marks": 1.5}, {"point": "Fair use/ fair dealing for reporting news, criticism or review with acknowledgement - weak for an entertainment mash-up of four videos (1.5)", "marks": 1.5}, {"point": "Quotation exception under the Copyright Act 2001 - short part, compatible with fair practice, source and author named - may cover short extracts, not 45-second clips of four videos (1.5)", "marks": 1.5}, {"point": "Insubstantial part/ incidental use; linking or embedding the official video instead of copying; innocent infringement only reduces damages (1.5)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6,
    648, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan-specific copyright points written by Claude from general copyright principles and WIPO summaries of the Copyright Act of the Kingdom of Bhutan 2001: an expert should confirm how the Act treats interviews/ spoken words, employer ownership of works made in employment, and the quotation and information exceptions (section numbers deliberately not cited)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Law", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-law2015-case1', 4, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.5, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.5, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
BBS is a national television broadcaster which owns and operates the popular website bbs.bt. It publishes a variety of news and entertainment content.
Your friend Karma has been working full time as a digital content producer at BBS for the last twelve months. He reports to the Head of Content, Phuntsho, and his job includes creating multi-media news stories.
In May 2015 the famous rock star Ugyen Pandey releases his much-anticipated new album "Yueki Bum". To promote the new album Pandey Pvt Ltd (Ugyen Pandey''s recording company) makes a series of music videos in which Ugyen Pandey performs songs from the album. Pandey Pvt Ltd uploads these videos onto Ugyen Pandey''s YouTube Channel. Note that Pandey Pvt Ltd produced "Yueki Bum" and owns the rights to the sound recording.
Phuntsho learnt that Ugyen Pandey will soon be traveling around Bhutan to perform, and arranges for Karma to interview Ugyen Pandey in his luxury hotel suite at the Tashi Taj. The interview goes well with Ugyen Pandey providing many insights about his new album and his plans for a national tour.
Karma goes home and stays up all night writing his article, which he is sure will impress his boss.
The article contains Karma''s interview with Ugyen Pandey which he reproduces word for word. Karma decides to make his article more appealing by adding some footage from the music videos on Ugyen Pandey''s YouTube Channel. He downloads four of the most popular videos and then edits them into 45-second clips which he then joins together. Karma intends that the "mash-up" will be accessible via a button displayed on the website in a box in the centre of the article.
Unfortunately all of Karma''s content is rejected by Phuntsho on the grounds that the publication will expose bbs.bt to the risk of serious legal action.
Karma comes to you seeking advice as to whether Phuntsho is correct in his assessment. Will publication of Karma''s content expose bbs.bt to the risk of legal action?

5. Summarise your advice to Karma. (5 marks)', '1. Phuntsho is right about the music-video mash-up. Downloading, editing and re-publishing substantial parts of four music videos owned by Pandey Pvt Ltd (and containing the songwriters'' works and Ugyen Pandey''s performances) without permission is very likely to infringe copyright, and no defence would clearly protect it. Publishing it would expose bbs.bt to legal action.
2. To use the footage lawfully, Karma should get a licence from Pandey Pvt Ltd (and the music owners), or embed or link to the official videos on Ugyen Pandey''s YouTube channel, or use only a short clip in a genuine news report or review of the album with full acknowledgement.
3. The interview is low risk: the facts may be reported freely, and Ugyen Pandey''s consent to an interview for publication gives an implied licence to publish his words. Karma should confirm that everything was on the record, quote accurately and credit him.
4. As Karma made the article in the course of his job, it belongs to BBS; he should follow BBS''s editorial and legal clearance before publication. With the mash-up removed or licensed, the article can go ahead.', null, '[{"point": "Phuntsho is right about the mash-up: high risk of infringement (reproduction, adaptation, communication of substantial parts without licence; no defence) (1.5)", "marks": 1.5}, {"point": "Options: obtain a licence from Pandey Pvt Ltd/ songwriters, or embed/ link the official YouTube videos, or use a short clip in a genuine news review with acknowledgement (1.5)", "marks": 1.5}, {"point": "Interview: low risk - implied consent to publish; confirm it was on the record, quote accurately, attribute; facts can be reported freely (1)", "marks": 1}, {"point": "Karma''s work belongs to BBS; follow editorial/ legal clearance before publishing (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan-specific copyright points written by Claude from general copyright principles and WIPO summaries of the Copyright Act of the Kingdom of Bhutan 2001: an expert should confirm how the Act treats interviews/ spoken words, employer ownership of works made in employment, and the quotation and information exceptions (section numbers deliberately not cited)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Law", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-law2015-case1', 5, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'C1Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C1Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
Nima is a PGDNL trainee at the Royal Institute of Management. The Institute provides a bulletin board area on the Institute intranet for students to share information and interact with teachers. The bulletin board is only accessible to students who have a password. The Institute does not moderate the bulletin board, and Nima is horrified to find several false postings from her ex-classmate, Dawa, accusing her of bribing her Constitutional Law lecturer into giving her high marks. Nima is very concerned that these accusations may ruin her prospects of getting a job in Bhutan. Dorji, another student, reposts Dawa''s posts on Facebook where they are seen by over 300 of Dorji''s friends. Advise Nima by answering the following questions.

1. Does Nima have any legal remedy? Against whom? And for what? (2 marks)', 'Yes. The postings falsely accuse Nima of bribery - a crime - and so are defamatory of her (written, so libel). She has a remedy against Dawa, who wrote and published the posts, and against Dorji, who republished them on Facebook to over 300 people. The Royal Institute of Management, as the host of the bulletin board, might also be liable if it fails to remove the posts after being told of them (it does not moderate the board, so it may have an innocent-dissemination defence until then). She can seek removal of the posts, an injunction, an apology or correction and compensation for damage to her reputation, and/ or file a criminal complaint for defamation.', null, '[{"point": "Yes - for defamation (libel: false written statements imputing a crime, bribery) (0.5)", "marks": 0.5}, {"point": "Against Dawa (author/ original publisher) and Dorji (republisher on Facebook); possibly the Institute as host of the board once told and it fails to remove (1)", "marks": 1}, {"point": "Remedies: compensation/ damages, removal and injunction, apology/ correction; criminal complaint (0.5)", "marks": 0.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan-specific defamation points written by Claude: defamation is an offence under sections 317-320 of the Penal Code of Bhutan 2004 (fine and up to three years'' imprisonment); an expert should confirm whether a civil claim for compensation also lies, the defences recognised, and the legal source of parliamentary privilege (Constitution/ National Assembly Act/ National Council Act) - article numbers not cited."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Law", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-law2015-case2', 1, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
Nima is a PGDNL trainee at the Royal Institute of Management. The Institute provides a bulletin board area on the Institute intranet for students to share information and interact with teachers. The bulletin board is only accessible to students who have a password. The Institute does not moderate the bulletin board, and Nima is horrified to find several false postings from her ex-classmate, Dawa, accusing her of bribing her Constitutional Law lecturer into giving her high marks. Nima is very concerned that these accusations may ruin her prospects of getting a job in Bhutan. Dorji, another student, reposts Dawa''s posts on Facebook where they are seen by over 300 of Dorji''s friends. Advise Nima by answering the following questions.

2. If Nima files a case in the court, what test would the court apply to determine the claim generally? (8 marks)', 'The court would ask whether all the elements of defamation are proved and whether any defence applies:
1. Defamatory statement - would the words tend to lower Nima in the estimation of right-thinking members of society generally, or expose her to hatred, contempt or ridicule, or make people shun her? An accusation that she bribed her lecturer for high marks imputes a criminal offence and dishonesty, which is plainly defamatory.
2. Reference to the claimant - the words must refer to Nima; here she is named, so ordinary readers would identify her.
3. Publication - the statement must be communicated to at least one person other than Nima. Posting on the bulletin board read by students, and Dorji''s repost to over 300 Facebook friends, are publications.
4. Falsity and fault - the statements are false (as stated). Under the Penal Code of Bhutan 2004 defamation is committed by communicating false or distorted information about a person with intent to harm his or her reputation, so the court would also consider Dawa''s knowledge and intention (malice).
5. Damage and absence of defence - in libel, and especially where a crime is imputed, damage to reputation is presumed and need not be proved; the effect on her job prospects goes to the amount of compensation. Finally, the court asks whether the defendant can rely on any defence (truth, honest opinion, privilege, consent, innocent dissemination). If the elements are proved and no defence applies, the claim succeeds.', null, '[{"point": "Defamatory meaning: would the words lower her in the estimation of right-thinking members of society, or expose her to hatred, contempt or ridicule? Accusation of bribery/ crime is defamatory (2)", "marks": 2}, {"point": "Reference: the words identify Nima (named) (1.5)", "marks": 1.5}, {"point": "Publication to at least one third person: students on the board; 300 Facebook friends (1.5)", "marks": 1.5}, {"point": "Falsity and fault/ intent: the statements are false; in Bhutan''s Penal Code the offence turns on communicating false or distorted information intending to harm reputation; malice (1.5)", "marks": 1.5}, {"point": "No defence applies; harm/ damage - imputing a crime is actionable without proof of special damage, effect on her job prospects relevant to compensation (1.5)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan-specific defamation points written by Claude: defamation is an offence under sections 317-320 of the Penal Code of Bhutan 2004 (fine and up to three years'' imprisonment); an expert should confirm whether a civil claim for compensation also lies, the defences recognised, and the legal source of parliamentary privilege (Constitution/ National Assembly Act/ National Council Act) - article numbers not cited."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Law", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-law2015-case2', 2, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
Nima is a PGDNL trainee at the Royal Institute of Management. The Institute provides a bulletin board area on the Institute intranet for students to share information and interact with teachers. The bulletin board is only accessible to students who have a password. The Institute does not moderate the bulletin board, and Nima is horrified to find several false postings from her ex-classmate, Dawa, accusing her of bribing her Constitutional Law lecturer into giving her high marks. Nima is very concerned that these accusations may ruin her prospects of getting a job in Bhutan. Dorji, another student, reposts Dawa''s posts on Facebook where they are seen by over 300 of Dorji''s friends. Advise Nima by answering the following questions.

3. In the Bhutanese context, will it be a civil or a criminal case? (5 marks)', 'In Bhutan defamation is a criminal offence. The Penal Code of Bhutan 2004 (sections 317-320) makes it an offence to harm another person''s reputation by communicating false or distorted information about him or her, punishable by a fine and imprisonment of up to three years. So Nima can lodge a complaint and the case can proceed as a criminal case against Dawa and Dorji.
At the same time, the injury is to a private person''s reputation, and Bhutanese courts can award compensation to the victim - within the criminal case or in a civil suit for damages under the Civil and Criminal Procedure Code. So Nima may pursue it as a criminal case, a civil claim for compensation, or both.
In practice, because the Penal Code defines defamation as an offence, the case would most likely be criminal, with compensation ordered for Nima. (Bhutan has been urged, e.g. at its UN Universal Periodic Review, to decriminalise defamation and deal with it as a civil wrong; the position should be checked against current law.)', null, '[{"point": "Defamation is a criminal offence under the Penal Code of Bhutan 2004 (sections 317-320), punishable with fine and imprisonment (up to three years) - so it can be a criminal case, prosecuted on complaint (2)", "marks": 2}, {"point": "The victim can also claim compensation/ damages (civil remedy) - in the criminal case or a civil suit under the Civil and Criminal Procedure Code (1.5)", "marks": 1.5}, {"point": "Reasoned conclusion: mainly criminal in Bhutan, with civil compensation possible; mention of criticism/ calls to decriminalise and media law (1.5)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan-specific defamation points written by Claude: defamation is an offence under sections 317-320 of the Penal Code of Bhutan 2004 (fine and up to three years'' imprisonment); an expert should confirm whether a civil claim for compensation also lies, the defences recognised, and the legal source of parliamentary privilege (Constitution/ National Assembly Act/ National Council Act) - article numbers not cited."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Law", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-law2015-case2', 3, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
Nima is a PGDNL trainee at the Royal Institute of Management. The Institute provides a bulletin board area on the Institute intranet for students to share information and interact with teachers. The bulletin board is only accessible to students who have a password. The Institute does not moderate the bulletin board, and Nima is horrified to find several false postings from her ex-classmate, Dawa, accusing her of bribing her Constitutional Law lecturer into giving her high marks. Nima is very concerned that these accusations may ruin her prospects of getting a job in Bhutan. Dorji, another student, reposts Dawa''s posts on Facebook where they are seen by over 300 of Dorji''s friends. Advise Nima by answering the following questions.

4. Can Nima have a legal remedy against Dorji? (5 marks)', 'Yes. In defamation law every repetition of a defamatory statement is a new publication, and a person who repeats it is liable just as the original author is (''tale-bearers are as bad as tale-makers''); it is no defence to say that one was only repeating what someone else had said.
Dorji deliberately reposted Dawa''s false accusations on Facebook, where more than 300 people saw them - a wider audience than the password-protected bulletin board - so he increased the harm to Nima''s reputation and her job prospects. He cannot rely on truth (the posts are false), on privilege (there was no duty to pass them on) or on innocent dissemination (he chose to publish them). Nima can therefore ask him to remove the posts and apologise, and if he does not, file a complaint and claim compensation against him as well as against Dawa.', null, '[{"point": "Yes - every repetition/ republication of a defamatory statement is a fresh publication; the repeater is liable as if he made it (''tale-bearers are as bad as tale-makers'') (2)", "marks": 2}, {"point": "Reposting on Facebook to 300+ people = publication to a wider audience, aggravating harm; no truth or privilege defence; he chose to repost, so innocent dissemination does not apply (2)", "marks": 2}, {"point": "Remedies: removal, apology, compensation, criminal complaint (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan-specific defamation points written by Claude: defamation is an offence under sections 317-320 of the Penal Code of Bhutan 2004 (fine and up to three years'' imprisonment); an expert should confirm whether a civil claim for compensation also lies, the defences recognised, and the legal source of parliamentary privilege (Constitution/ National Assembly Act/ National Council Act) - article numbers not cited."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Law", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-law2015-case2', 4, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
Nima is a PGDNL trainee at the Royal Institute of Management. The Institute provides a bulletin board area on the Institute intranet for students to share information and interact with teachers. The bulletin board is only accessible to students who have a password. The Institute does not moderate the bulletin board, and Nima is horrified to find several false postings from her ex-classmate, Dawa, accusing her of bribing her Constitutional Law lecturer into giving her high marks. Nima is very concerned that these accusations may ruin her prospects of getting a job in Bhutan. Dorji, another student, reposts Dawa''s posts on Facebook where they are seen by over 300 of Dorji''s friends. Advise Nima by answering the following questions.

5. If Nima and Dawa were Parliamentarians, and if Nima was accused of a past bribery incident during a parliamentary proceeding, would it make any difference? (5 marks)', 'Yes, it would make a big difference. Members of Parliament enjoy parliamentary privilege - freedom of speech and debate in Parliament - so that they can speak freely on public matters. In Bhutan, members of the National Assembly and National Council have freedom of speech and immunity for what they say in the proceedings of Parliament (following the tradition of Article 9 of the English Bill of Rights 1689).
Statements made in the course of parliamentary proceedings are therefore absolutely privileged: Nima could not sue or prosecute Dawa for defamation over an accusation made during the proceedings, even if it were false or malicious.
The privilege is limited to the proceedings. If Dawa repeated the accusation outside Parliament - to the press, on social media or at a public meeting - it would not be protected. Inside Parliament, Nima''s remedies are political and procedural: raise a point of order or personal explanation, ask the Speaker or Chairperson to have unparliamentary or unfounded remarks withdrawn or expunged, and use the House''s rules of procedure, ethics or privileges process to discipline a member who abuses the privilege.', null, '[{"point": "Yes - parliamentary privilege: freedom of speech in Parliament; anything said by members in the course of parliamentary proceedings is absolutely privileged (2)", "marks": 2}, {"point": "So Dawa could not be sued or prosecuted for defamation for what Dawa said in the proceedings, even if false or malicious (1.5)", "marks": 1.5}, {"point": "Limits/ remedy: privilege covers only the proceedings - repeating it outside Parliament (press, social media) is not protected; Nima''s remedy is through the Speaker/ Chairperson, rules of procedure and ethics/ disciplinary process, and reply in the House (1.5)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan-specific defamation points written by Claude: defamation is an offence under sections 317-320 of the Penal Code of Bhutan 2004 (fine and up to three years'' imprisonment); an expert should confirm whether a civil claim for compensation also lies, the defences recognised, and the legal source of parliamentary privilege (Constitution/ National Assembly Act/ National Council Act) - article numbers not cited."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Law", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-law2015-case2', 5, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'C2Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C2Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
Nima is a PGDNL trainee at the Royal Institute of Management. The Institute provides a bulletin board area on the Institute intranet for students to share information and interact with teachers. The bulletin board is only accessible to students who have a password. The Institute does not moderate the bulletin board, and Nima is horrified to find several false postings from her ex-classmate, Dawa, accusing her of bribing her Constitutional Law lecturer into giving her high marks. Nima is very concerned that these accusations may ruin her prospects of getting a job in Bhutan. Dorji, another student, reposts Dawa''s posts on Facebook where they are seen by over 300 of Dorji''s friends. Advise Nima by answering the following questions.

6. What are the general defences against such legal claims? (5 marks)', '1. Truth (justification) - if the defendant proves that the statement is true or substantially true, there is no defamation; here the posts are false, so this fails.
2. Fair comment/ honest opinion - an honestly held opinion on a matter of public interest, based on true facts and made without malice, is protected; an accusation of bribery is a statement of fact, not opinion.
3. Absolute privilege - statements in parliamentary proceedings, in judicial proceedings (by judges, lawyers, witnesses) and certain official communications cannot be the basis of a claim at all.
4. Qualified privilege - statements made in good faith by a person with a legal, social or moral duty to someone with a corresponding interest (e.g. a complaint to the RIM Director about suspected cheating, a reference), and fair and accurate reports of public proceedings; the defence is lost if the defendant acted with malice.
5. Consent - the claimant agreed to the publication.
6. Innocent dissemination - a distributor or host (such as the Institute running an unmoderated board) who did not know and had no reason to know of the defamatory content, and removes it promptly when told.
Also relevant: an apology, correction or offer of amends (which reduces damages), and the time limit for bringing a claim. The Penal Code of Bhutan also lists its own defences to the offence, which should be checked.', null, '[{"point": "Truth/ justification - the statement is substantially true (1)", "marks": 1}, {"point": "Fair comment/ honest opinion on a matter of public interest, based on true facts, without malice (1)", "marks": 1}, {"point": "Absolute privilege (parliamentary and judicial proceedings) and qualified privilege (duty-interest communications, fair and accurate reports), lost by malice (1.5)", "marks": 1.5}, {"point": "Consent of the claimant; innocent dissemination (host/ distributor without knowledge); also apology/ offer of amends and limitation of time as mitigation (1.5)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan-specific defamation points written by Claude: defamation is an offence under sections 317-320 of the Penal Code of Bhutan 2004 (fine and up to three years'' imprisonment); an expert should confirm whether a civil claim for compensation also lies, the defences recognised, and the legal source of parliamentary privilege (Constitution/ National Assembly Act/ National Council Act) - article numbers not cited."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Law", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-law2015-case2', 6, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'C2Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C2Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Under Article 102 of the UN Charter, every treaty entered into by a member of the United Nations shall, as soon as possible, be:', null, 'Article 102(1) requires registration with, and publication by, the UN Secretariat; under Article 102(2) an unregistered treaty cannot be invoked before any UN organ.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Deposited with the International Court of Justice', false, 1), ('B', 'Registered with the Secretariat and published by it', true, 2), ('C', 'Ratified by the General Assembly', false, 3), ('D', 'Approved by the Security Council', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Vienna Convention on the Law of Treaties, which codifies the rules on the making, interpretation and termination of treaties between States, was adopted in:', null, 'The VCLT was adopted on 23 May 1969 and entered into force in 1980; the 1986 Vienna Convention covers treaties involving international organisations.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1986', false, 1), ('B', '1945', false, 2), ('C', '1969', true, 3), ('D', '1958', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Under the ''persistent objector'' rule, a State that has clearly and consistently objected to a new rule of customary international law while the rule was forming:', null, 'Customary law binds all States, but a State that objected persistently from the start of the rule''s formation is exempt from it (Anglo-Norwegian Fisheries case, 1951); this does not apply to jus cogens.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Is not bound by that rule, unless it is a peremptory norm', true, 1), ('B', 'Must withdraw from the United Nations', false, 2), ('C', 'Is bound only after ten years', false, 3), ('D', 'Is bound by it like every other State', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The fifteen judges of the International Court of Justice are elected by:', null, 'ICJ Statute Articles 4, 8 and 10: the General Assembly and Security Council vote separately, a candidate needs an absolute majority in both, and in the Council there is no distinction between permanent and non-permanent members (no veto).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A two-thirds majority of the General Assembly alone', false, 1), ('B', 'An absolute majority in both the General Assembly and the Security Council, voting independently', true, 2), ('C', 'The sitting judges of the Court', false, 3), ('D', 'The Security Council alone, subject to the veto', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The doctrine under which courts follow the legal principles laid down by higher courts in earlier cases with similar facts is known as:', null, 'Stare decisis (''to stand by things decided'') is the doctrine of binding precedent central to common law systems; res judicata bars re-litigating a case already decided between the same parties.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Res judicata', false, 1), ('B', 'Stare decisis', true, 2), ('C', 'Ultra vires', false, 3), ('D', 'Obiter dictum', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The implementation of the Convention on the Rights of the Child by States Parties is monitored by:', null, 'CRC Articles 43-44: States Parties report periodically to the Committee on the Rights of the Child, a body of independent experts, which issues concluding observations.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'N6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The International Court of Justice', false, 1), ('B', 'The UNICEF Executive Board', false, 2), ('C', 'The UN Security Council', false, 3), ('D', 'The Committee on the Rights of the Child', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N6';
commit;

-- ME Paper III (Technical, Law): BCSE 2012, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'law', 'Law' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'law') is null then raise exception 'unknown specialisation law'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which one of the following was not the founder of the United Nations Organization:', null, 'The UN grew out of the wartime alliance led by Roosevelt (USA), Churchill (UK) and Stalin (USSR) - the Atlantic Charter, the 1942 Declaration by United Nations and the Yalta Conference. Nehru led India only from 1947; India was a founding member, but Nehru was not one of the founders.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Law", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Franklin Delano Roosevelt of the USA', false, 1), ('B', 'Joseph Stalin of Russia', false, 2), ('C', 'Jawaharlal Nehru of India', true, 3), ('D', 'Sir Winston Churchill of the UK', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Constitution of the Kingdom of Bhutan was formally enacted in:', null, 'The Constitution of the Kingdom of Bhutan was adopted and signed on 18 July 2008, after the first parliamentary elections.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Law", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2008', true, 1), ('B', '2006', false, 2), ('C', '2007', false, 3), ('D', '2009', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The United Nations Charter was signed on:', null, 'The UN Charter was signed in San Francisco on 26 June 1945 and came into force on 24 October 1945 (United Nations Day).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Law", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '26th June 1946', false, 1), ('B', '26th June 1947', false, 2), ('C', '26th June 1945', true, 3), ('D', '26th June 1944', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'As per the provisions of the Constitution of Bhutan 2008, which of the following is not the constitutional post holder:', null, 'Article 31 of the Constitution lists the holders of constitutional offices: the Chief Justice and Drangpons of the Supreme Court, the Chief Justice and Drangpons of the High Court, the Chief Election Commissioner, the Auditor General and the Chairpersons of the Royal Civil Service Commission and the Anti-Corruption Commission. The Cabinet Secretary is a civil servant, not a constitutional office holder.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Law", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Chief Election Commissioner of Bhutan', false, 1), ('B', 'Cabinet Secretary', true, 2), ('C', 'Justices of the High Court', false, 3), ('D', 'Justices of the Supreme Court', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The organ of the United Nations Organization that deals with the world peace is:', null, 'Under Article 24 of the UN Charter the Security Council has primary responsibility for the maintenance of international peace and security.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Law", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The Trusteeship Council', false, 1), ('B', 'The International Court of Justice', false, 2), ('C', 'The Economic and Social Council', false, 3), ('D', 'The Security Council', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The World Trade Organization Head Office is located in:', null, 'The WTO Secretariat (head office) is in Geneva, Switzerland.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Law", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Geneva, Switzerland', true, 1), ('B', 'Washington DC, USA', false, 2), ('C', 'Copenhagen, Denmark', false, 3), ('D', 'London, UK', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'One of the principal functions of the General Assembly of the UNO is:', null, 'The General Assembly is the main deliberative organ: it discusses any matter within the Charter and makes recommendations (Articles 10-14). Peace enforcement and sanctions belong to the Security Council; world public health to WHO.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Law", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Maintaining security and peace in the world', false, 1), ('B', 'Ensuring public health of the world', false, 2), ('C', 'Imposing the economic sanctions', false, 3), ('D', 'Deliberative function that makes recommendations', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The International Court of Justice:', null, 'The ICJ decides, in accordance with international law, the disputes that States submit to it (Articles 34, 36 and 38 of its Statute) and gives advisory opinions; it does not apply domestic law or act as a mediator.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Law", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Renders decisions as per the international law upon reference made by the States', true, 1), ('B', 'Interprets the by-laws of the States', false, 2), ('C', 'Acts as a mediator between the two States', false, 3), ('D', 'Adjudicates cases as per the domestic laws of the States', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The international human rights law is primarily made of:', null, 'International human rights law is made mainly of treaties between States (the two 1966 Covenants, CEDAW, CRC, CAT, etc.), together with customary law; States are the duty-bearers.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Law", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Memorandum of Understanding between the two entities', false, 1), ('B', 'Precedents of the courts of States', false, 2), ('C', 'Treaties and agreements between the States', true, 3), ('D', 'Agreements between the individuals', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The United Nations Environment Programme (UNEP), an international institution was founded as a result of the United Nations Conference on the Human Environment in:', null, 'UNEP was set up by the General Assembly in December 1972 following the UN Conference on the Human Environment held in Stockholm in June 1972.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Law", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'June 1948', false, 1), ('B', 'June 2012', false, 2), ('C', 'June 1945', false, 3), ('D', 'June 1972', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The duty to respect, protect and ensure the rights of the child falls on:', null, 'Under the Convention on the Rights of the Child (Articles 2 and 4), the States Parties are bound to respect and ensure the rights of every child within their jurisdiction and to take all appropriate measures to implement them.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Law", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The International Court of Justice', false, 1), ('B', 'The United Nations Organizations', false, 2), ('C', 'Individuals', false, 3), ('D', 'State Parties', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Committee on the Elimination of Discrimination against Women is the body of independent experts that monitors:', null, 'The CEDAW Committee (23 independent experts) monitors implementation of the Convention on the Elimination of All Forms of Discrimination against Women by examining the reports of States Parties (Articles 17-18).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Law", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Implementation of the Convention on the Elimination of All Forms of Discrimination against all individuals', false, 1), ('B', 'Implementation of the Convention on the Elimination of All Forms of Discrimination against Men', false, 2), ('C', 'Implementation of the Convention on the Elimination of All Forms of Discrimination against Women', true, 3), ('D', 'Implementation of the Convention on the Elimination of All Forms of Discrimination against specific Women', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The main cause of the Climate Change is:', null, 'Climate change is driven mainly by greenhouse gas emissions from human activities since the industrial revolution - burning fossil fuels for industry, energy and transport, and deforestation. The other options reduce or prevent it.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Law", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Preservation of original environment', false, 1), ('B', 'Planting more trees', false, 2), ('C', 'Conservation of soil erosion', false, 3), ('D', 'Industrialization', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Headquarters of the International Committee of the Red Cross (ICRC) is in:', null, 'The International Committee of the Red Cross was founded in Geneva in 1863 and has its headquarters there.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Law", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'New York', false, 1), ('B', 'Geneva', true, 2), ('C', 'Madrid', false, 3), ('D', 'Paris', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Kyoto Protocol was adopted on 11th December 1997 in:', null, 'The Kyoto Protocol to the UNFCCC was adopted in Kyoto, Japan, on 11 December 1997 and entered into force on 16 February 2005.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Law", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The Philippines', false, 1), ('B', 'China', false, 2), ('C', 'Japan', true, 3), ('D', 'South Korea', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The major feature of the Kyoto Protocol is that it sets binding targets for 37 industrialized countries and the European community for:', null, 'The Kyoto Protocol set binding emission-reduction targets for 37 industrialised countries and the European Community (Annex B), averaging 5% below 1990 levels in 2008-2012.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Law", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Reducing ozone layer', false, 1), ('B', 'Reducing greenhouse gas (GHG) emissions', true, 2), ('C', 'Reducing sea level', false, 3), ('D', 'Reducing the purity of atmospheric air', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'According to John Austin, one of the sources of laws is:', null, 'In Austin''s command theory (legal positivism), law properly so called is a command of the sovereign backed by a sanction.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Law", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'None of the above', false, 1), ('B', 'Interpretations of administrative functionaries', false, 2), ('C', 'Command of the sovereign', true, 3), ('D', 'Orders of the statutory authorities', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The legal maxim Pacta sunt servanda means:', null, 'Pacta sunt servanda - ''agreements must be kept'': parties must perform what they have agreed; for treaties it is stated in Article 26 of the Vienna Convention on the Law of Treaties 1969.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Law", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Parties must follow the directives of the Court', false, 1), ('B', 'Parties must file the law suits', false, 2), ('C', 'Stipulations of the parties to a contract must be observed', true, 3), ('D', 'Stipulations of the parties to a contract can be breached', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The League of Nations was created after:', null, 'The League of Nations was created by the Covenant in the Treaty of Versailles after the First World War and began work in January 1920.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Law", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M32', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M32' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The Second World War', false, 1), ('B', 'The First World War', true, 2), ('C', 'Japan declared war on the United States of America', false, 3), ('D', 'Adolf Hitler came to power in Germany', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M32';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'When one person is liable for the negligent actions of another person, even though the first person was not directly responsible for the injury should be governed by the law of:', null, 'Vicarious liability makes one person (e.g. an employer) liable for the wrong of another (e.g. an employee acting in the course of employment), though the first person did not cause the harm directly.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Law", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M34', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M34' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Criminal liability', false, 1), ('B', 'Strict liability', false, 2), ('C', 'Administrative liability', false, 3), ('D', 'Vicarious liability', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M34';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The fact or combination of facts that gives a person the right to seek judicial redress or relief against another is called:', null, 'A cause of action is the set of facts that entitles a person to sue and obtain a remedy from the court against another.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Law", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M35', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M35' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Monetary jurisdiction', false, 1), ('B', 'Cause of action', true, 2), ('C', 'None of the above', false, 3), ('D', 'Territorial jurisdiction', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M35';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Treaty of Versailles was the peace settlement signed after World War I in:', null, 'The Treaty of Versailles was signed on 28 June 1919 in the Hall of Mirrors of the Palace of Versailles, near Paris, France.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Law", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M36', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M36' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The United States of America', false, 1), ('B', 'Germany', false, 2), ('C', 'England', false, 3), ('D', 'France', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M36';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'When Bhutan became a member of the United Nations Organization on 21st September 1971, Bhutan was represented by:', null, 'HRH Paro Penlop Prince Namgyel Wangchuck led Bhutan''s first delegation to the UN when Bhutan was admitted as the 128th member on 21 September 1971 (Ministry of Foreign Affairs and External Trade).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Law", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M37', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M37' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Lyonpo Tamji Jagar', false, 1), ('B', 'Lyonpo Dorji Tshering', false, 2), ('C', 'HRH Prince Namgyel Wangchuck', true, 3), ('D', 'Lyonpo (Dr.) T. Tobgyel', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M37';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In accordance with Article 6(4) of the Constitution of the Kingdom of Bhutan 2008, the citizenship naturalization shall take effect by a/an:', null, 'Article 6(4) of the Constitution: a person who has applied for naturalisation becomes a citizen on the grant of a Kasho of the Druk Gyalpo, after taking the oath of allegiance.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Law", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M38', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M38' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Executive order from the Prime Minister', false, 1), ('B', 'Royal Kasho of the Druk Gyalpo', true, 2), ('C', 'Executive order from the Secretary of the National Land Commission', false, 3), ('D', 'Executive order from the Cabinet', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M38';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Article 7(18) of the Constitution of Bhutan 2008 does not permit:', null, 'Article 7(18) of the Constitution: a person shall not be subjected to capital punishment.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Law", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M40', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M40' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Capital punishment', true, 1), ('B', 'Petty misdemeanor penalty', false, 2), ('C', 'Life imprisonment punishment', false, 3), ('D', 'Fourth degree felony punishment', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M40';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'During the 2008 election, the number of political parties participated in the final round of election is/are:', null, 'Two parties contested the first National Assembly election of March 2008: the Druk Phuensum Tshogpa (which won 45 of 47 seats) and the People''s Democratic Party.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Law", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M41', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M41' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Two parties', true, 1), ('B', 'Four Parties', false, 2), ('C', 'One party', false, 3), ('D', 'Three parties', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M41';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'According to Article 21 (17) of the Constitution of Bhutan 2008, which of the following is not a member of the National Judicial Commission of Bhutan?', null, 'Article 21(17): the National Judicial Commission is chaired by the Chief Justice of Bhutan, with the senior-most Drangpon of the Supreme Court, the Chairperson of the Legislative Committee of the National Assembly and the Attorney General as members. The Prime Minister is not a member.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Law", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M42', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M42' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The Chief Justice of Bhutan', false, 1), ('B', 'The Prime Minister of Bhutan', true, 2), ('C', 'The senior most Drangpon of the Supreme Court', false, 3), ('D', 'The Attorney General of Bhutan', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M42';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The legal maxim ignorantia juris neminem excusat means:', null, 'Ignorantia juris non (neminem) excusat - ignorance of the law excuses no one; everyone is presumed to know the law.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Law", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M43', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M43' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Ignorance of the law excuses no one', true, 1), ('B', 'Everyone is presumed to be innocent', false, 2), ('C', 'Everyone is presumed not to know the law', false, 3), ('D', 'Ignorance of the law is an acceptable defence in the court of law', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M43';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The term “consensus tollit errorem” means:', null, 'Consensus tollit errorem - consent takes away (cures) error: a party who knowingly consents to an irregularity cannot later complain of it.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Law", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M44', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M44' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'None of the above', false, 1), ('B', 'Consent takes away error', true, 2), ('C', 'Consent restores your right', false, 3), ('D', 'Consent has no legal effect', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M44';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'United Nations Educational, Scientific and Cultural Organization (UNESCO) is drawn up at the London Conference on:', null, 'UNESCO''s Constitution was adopted at the London Conference on 16 November 1945 and came into force on 4 November 1946.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Law", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M47', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M47' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '11th November 1955', false, 1), ('B', '16th November 1945', true, 2), ('C', '16th November 1939', false, 3), ('D', '16th November 1971', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M47';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following law provides the specific penalties against each offence:', null, 'The Penal Code of Bhutan 2004 defines offences and grades them (felonies, misdemeanours, petty misdemeanours, violations) with the specific penalty for each; the CCPC 2001 sets out procedure.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Law", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M49', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M49' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The Penal Code of Bhutan, 2004', true, 1), ('B', 'Anti-Corruption Commission Act 2011', false, 2), ('C', 'The Civil & Criminal Procedure Code of Bhutan, 2001', false, 3), ('D', 'The Thrimzhung Chhenmo, 1959', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M49';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Upon the dissolution of the National Assembly, an interim government for term not exceeding three months shall be headed by:', null, 'Constitution Article 19: on dissolution of the National Assembly the Druk Gyalpo appoints an Interim Government for not more than ninety days, headed by the Chief Justice of Bhutan as Chief Advisor, so that the Election Commission can hold free and fair elections.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Law", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M50', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M50' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The Chairperson of the National Council', false, 1), ('B', 'The Leader of Opposition Party', false, 2), ('C', 'The Chief Justice of Bhutan', true, 3), ('D', 'The Chief Election Commissioner of Bhutan', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M50';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The Gelephu Drungkhag Court is the lowest court under the Sarpang Dzongkhag in Bhutan. If a plaintiff or defendant loses the case in the Drungkhag Court, can the plaintiff directly submit the appeal to the High Court? Explain the due process to be adhered to with close reference to the hierarchy of courts in Bhutan.', 'No. Bhutan has a hierarchy of courts and an appeal must go to the next higher court. The Gelephu Drungkhag (Dungkhag) Court is subordinate to the Sarpang Dzongkhag Court, so a party who loses there must first appeal to the Sarpang Dzongkhag Court; he cannot go straight to the High Court.
Hierarchy (Article 21 of the Constitution and the Civil and Criminal Procedure Code 2001): (1) the Supreme Court, headed by the Chief Justice of Bhutan - the highest appellate court and the guardian of the Constitution; (2) the High Court in Thimphu - hears appeals from the Dzongkhag Courts (and has some original jurisdiction); (3) the Dzongkhag Courts in each Dzongkhag - courts of first instance and appellate courts for the Dungkhag Courts under them; (4) the Dungkhag Courts in some sub-districts - the lowest courts of first instance. Beyond the Supreme Court a person may petition the Druk Gyalpo for Kidu.
Due process: (1) after the Dungkhag Court''s judgment, the aggrieved party files a written appeal, setting out the grounds, with a copy of the judgment, in the Dzongkhag Court within the time limit prescribed by the CCPC (ten days from the judgment); (2) the court registers the appeal, issues summons to the other party and calls for the record of the lower court; (3) both parties are heard and the appellate court affirms, varies or reverses the judgment; (4) a party dissatisfied with the Dzongkhag Court''s decision may then appeal to the High Court, and from the High Court to the Supreme Court. Skipping a level would be dismissed for want of jurisdiction.', null, '[{"point": "No - an appeal from a Dungkhag (Drungkhag) Court lies first to the Dzongkhag Court to which it is subordinate (Sarpang Dzongkhag Court); the High Court hears appeals from Dzongkhag Courts; no leap-frogging", "marks": 1.5}, {"point": "Hierarchy (Constitution Art. 21, CCPC 2001): Supreme Court (highest appellate court, Chief Justice of Bhutan) > High Court > Dzongkhag Courts > Dungkhag Courts; finally appeal/ petition to the Druk Gyalpo for Kidu", "marks": 1.5}, {"point": "Due process: file a written appeal with grounds within the time allowed (CCPC: ten days from judgment), attach the judgment; respondent heard; appellate court decides; further appeal to the High Court, then the Supreme Court; Bench/ larger bench of High Court", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Appeal period given as ten days from the judgment (CCPC 2001) and the effect of the 2011/ 2021 CCPC amendments: legal expert to confirm."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Law", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'S1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'S1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'What are the roles and functions of the Security Council of the UNO? Explain its importance to the world.', 'The Security Council is one of the six principal organs of the UN. It has 15 members: five permanent members with the power of veto (China, France, the Russian Federation, the United Kingdom and the United States) and ten non-permanent members elected by the General Assembly for two years. Under Article 24 of the Charter it has primary responsibility for the maintenance of international peace and security, and under Article 25 all members agree to carry out its decisions.
Roles and functions: (1) peaceful settlement of disputes (Chapter VI) - it may investigate any dispute and recommend methods or terms of settlement; (2) under Chapter VII it determines the existence of a threat to the peace, breach of the peace or act of aggression (Article 39) and decides on measures - economic sanctions, arms embargoes, travel bans (Article 41) or military action (Article 42); (3) authorises peacekeeping operations and regional action; (4) recommends the admission of new members and the appointment of the Secretary-General to the General Assembly; (5) elects the judges of the ICJ together with the General Assembly and may enforce ICJ judgments (Article 94); (6) may refer situations to the International Criminal Court; (7) acts against terrorism and the spread of weapons of mass destruction.
Importance: it is the only UN body whose decisions bind all States, so it is the centre of the collective security system; it has prevented and ended conflicts, deployed peacekeepers, protected civilians and imposed sanctions on aggressors and terrorists. Its effectiveness is limited when a permanent member uses the veto, which is why reform of its membership and the veto is widely debated.', null, '[{"point": "Composition: 15 members, 5 permanent with veto (China, France, Russia, UK, USA), 10 elected for two years; primary responsibility for international peace and security (Art. 24); decisions binding (Art. 25)", "marks": 1}, {"point": "Functions: peaceful settlement of disputes (Chapter VI - investigate, recommend); determine threats to peace (Art. 39); sanctions (Art. 41) and use of force (Art. 42); peacekeeping missions; recommend admission of members and appointment of the Secretary-General; elect ICJ judges with the GA; enforce ICJ judgments (Art. 94); refer situations to the ICC", "marks": 2.5}, {"point": "Importance: only body that can take binding, enforceable decisions on peace; prevents and ends conflicts, peacekeeping, protects civilians, counters terrorism and proliferation; limits - veto paralysis, need for reform", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Law", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'S2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'S2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'If there is a dispute with regard to the right to the water between the Maldives and Sri Lanka, which international body will hear their case?', 'A dispute between two States is settled by peaceful means (UN Charter Articles 2(3) and 33): first negotiation, mediation, conciliation or arbitration. If these fail, the judicial bodies are:
1. The International Court of Justice (The Hague) - the principal judicial organ of the UN. Only States may be parties (ICJ Statute Article 34). Both the Maldives and Sri Lanka are UN members and therefore parties to the Statute, but the Court has jurisdiction only with their consent: a special agreement referring the case, declarations accepting compulsory jurisdiction under Article 36(2), or a treaty clause. Its judgment is final and binding (Article 59; Charter Article 94).
2. Because a water dispute between these two island States would concern sea areas (territorial sea, exclusive economic zone, continental shelf, fishing rights), the UN Convention on the Law of the Sea 1982 applies - both are parties. Under Part XV either State can bring a compulsory, binding procedure before the International Tribunal for the Law of the Sea (Hamburg), the ICJ, or an arbitral tribunal under Annex VII (often administered by the Permanent Court of Arbitration). For example, a special chamber of ITLOS delimited the maritime boundary between Mauritius and the Maldives (judgment 2023).
So the case would normally be heard by the ICJ, or under UNCLOS by ITLOS or an arbitral tribunal, depending on what the parties have accepted.', null, '[{"point": "Peaceful settlement first (UN Charter Art. 2(3), 33): negotiation, mediation, conciliation, arbitration", "marks": 1}, {"point": "International Court of Justice: decides disputes between States by consent - special agreement, optional clause declarations (Art. 36(2)) or a treaty clause; judgment binding (Art. 59, Charter Art. 94)", "marks": 2}, {"point": "Maritime waters: both are parties to UNCLOS 1982 - Part XV compulsory procedures: International Tribunal for the Law of the Sea (Hamburg), ICJ, or Annex VII arbitration (e.g. Permanent Court of Arbitration); example Mauritius/ Maldives special chamber of ITLOS", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Law", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'S3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'S3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'What do you understand by the phrase “public interest litigation”? Does the Constitution of Bhutan 2008 have such a provision to file the case against the individuals or entities in the larger public interest?', 'Public interest litigation (PIL) is litigation brought before a court not to protect a private right of the petitioner but to protect the interest of the public or of a group that cannot easily come to court - for example to protect the environment, public health, the rights of the poor or prisoners, or to make public authorities follow the law. Its key feature is relaxed standing (locus standi): any person or organisation acting in good faith with a sufficient interest may file it. The idea was developed by the Indian Supreme Court (S.P. Gupta v. Union of India, 1981).
Bhutan: the Constitution does not use the words ''public interest litigation'', but it provides a basis for it. Article 7(23) gives every person the right to initiate appropriate proceedings in the Supreme Court or the High Court for the enforcement of the fundamental rights. Article 21(18) provides that every person has the right to approach the courts in matters arising out of the Constitution or other laws, subject to Article 7(23), and Article 21(10) empowers the Supreme Court and the High Court to issue such declarations, orders, directions or writs as are appropriate. Article 8 imposes duties on every person, such as to protect the environment, uphold justice and act against corruption, which support a citizen''s interest in public wrongs. The procedure is regulated by the Civil and Criminal Procedure Code (as amended).
So a case in the larger public interest can be filed against individuals or entities (including government agencies), but the court will require that the petitioner acts bona fide, that there is a real case or controversy, and that the process is not abused for private or political ends.', null, '[{"point": "Meaning: litigation filed for the protection of a public interest (environment, public health, rights of the poor, accountability of public bodies) by a person or group with genuine concern, not for private gain; relaxed standing (locus standi), e.g. India S.P. Gupta (1981)", "marks": 2}, {"point": "Constitution: Article 7(23) - every person may initiate proceedings in the Supreme Court or High Court to enforce fundamental rights; Article 21(18) - every person may approach the courts in matters arising out of the Constitution or other laws (subject to Art. 7(23)); Article 21(10) - courts may issue declarations, orders, directions or writs; Article 8 duties (protect environment, uphold justice, act against corruption)", "marks": 2}, {"point": "Conclusion: no express term ''PIL'' in the Constitution, but these provisions (with the CCPC) allow public interest cases; courts require bona fide interest, a real case and no abuse", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["How the CCPC (Amendment) Act 2011 and later amendments define who may file public interest litigation: legal expert to confirm."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Law", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'S4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'S4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
It is important to apply the legal principles and logic directly relating to the case.
Mr. Karma Wangdi, a journalist from one of the media houses writes a malicious article in the newspaper against the Government trying to malign and tarnish the image of the Government. Mr. Karma has been asked by the Government to furnish a detailed explanation on what basis he has written the news article. Mr. Karma while going through the Constitution of Bhutan, he comes across the Article 7 (2), wherein he can defend his action in the name of the freedom of speech, opinion and expression. If Mr. Karma is taken to the court of law by the Office of Attorney General on behalf of the Government, will he be able to defend the case successfully?

1. What does Article 7(2) of the Constitution protect, and how far does the protection extend? Refer to the other provisions of the Constitution that apply. (10 marks)', 'Article 7(2) guarantees every Bhutanese citizen the right to freedom of speech, opinion and expression. Article 7(5) adds that there shall be freedom of the press, radio and television and other forms of dissemination of information, including electronic, and Article 7(3) gives the right to information. These rights are central to Bhutan''s democracy: they allow citizens and the media to discuss and criticise the policies and conduct of the Government, which keeps the Government accountable. So a journalist cannot be punished simply because his article criticises the Government or embarrasses it, and a demand that he ''explain'' his article must not be used to intimidate the press.
The rights are not absolute. Article 7(22) allows the State to impose reasonable restrictions by law when they concern the sovereignty, security, unity and integrity of Bhutan; the peace, stability and well-being of the nation; friendly relations with foreign States; incitement to an offence on grounds of race, sex, language, religion or region; the disclosure of information received in regard to the affairs of the State or in the discharge of official duties; or the rights and freedom of others - which include the right not to be defamed. Article 8 also places duties on citizens (to respect the law, to foster tolerance and unity). Laws such as the Penal Code (defamation, libel, incitement) and the media law (information, communications and media legislation, journalists'' code of ethics) are restrictions of this kind.
Therefore Article 7(2) protects honest reporting, fair comment and criticism, but not false statements made maliciously to damage reputation or to incite unrest.', null, '[{"point": "Article 7(2): every Bhutanese citizen has the right to freedom of speech, opinion and expression; Article 7(5): freedom of the press, radio, television and other forms of dissemination of information including electronic; Art. 7(3) right to information", "marks": 3}, {"point": "Value: criticism of the Government and public officials is protected - essential to democracy, accountability, media as watchdog; Government cannot punish mere criticism or embarrassment", "marks": 3}, {"point": "Limits: not absolute - Article 7(22) reasonable restrictions by law (sovereignty, security, unity and integrity; peace, stability and well-being of the nation; friendly relations; incitement; State information; rights and freedom of others incl. reputation); Article 8 duties; media laws and ethics", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Law", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-law2012-case1', 1, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
It is important to apply the legal principles and logic directly relating to the case.
Mr. Karma Wangdi, a journalist from one of the media houses writes a malicious article in the newspaper against the Government trying to malign and tarnish the image of the Government. Mr. Karma has been asked by the Government to furnish a detailed explanation on what basis he has written the news article. Mr. Karma while going through the Constitution of Bhutan, he comes across the Article 7 (2), wherein he can defend his action in the name of the freedom of speech, opinion and expression. If Mr. Karma is taken to the court of law by the Office of Attorney General on behalf of the Government, will he be able to defend the case successfully?

2. On what legal grounds could the Office of the Attorney General proceed against Mr. Karma, and what would it have to prove? (10 marks)', 'The Office of the Attorney General represents the Government in civil and criminal proceedings and prosecutes offences. It can take Mr. Karma to court only if his article amounts to an offence or civil wrong defined by law, because under Article 7(22) any restriction on speech must be imposed ''by law'' and must be reasonable.
Possible grounds:
(1) Defamation or libel under the Penal Code of Bhutan 2004 (sections 317-320): publishing false or distorted statements that intentionally damage the reputation of a person or legal person. The OAG would have to prove that the statements were false, that Mr. Karma published them, that he did so intentionally or maliciously, and that they harmed reputation.
(2) If the article went further - for example inciting violence or disaffection, threatening the peace, stability or security of the country, or disclosing confidential State information - the offences in the Penal Code (and the National Security Act) on such acts could apply.
(3) Breaches of the media law and the journalists'' code of ethics (false or unverified reporting), dealt with by the media regulator, which may order a correction, apology or fine.
What must be proved: in a criminal case the prosecution must prove every element beyond reasonable doubt, including falsity and malice. A difficulty is that defamation protects the reputation of persons; the ''image of the Government'' as an institution is not easily protected by defamation law, and many courts (for example the House of Lords in Derbyshire County Council v Times Newspapers, 1993) hold that a government body cannot sue for defamation because that would chill free criticism. Individual ministers or officials named in the article could, however, bring their own case.', null, '[{"point": "OAG: represents the Government in civil and criminal cases (Office of the Attorney General Act); prosecution only if an offence under a law, not for criticism as such; reasonable restriction must be by law (Art. 7(22))", "marks": 3}, {"point": "Possible grounds: criminal defamation/ libel (Penal Code ss. 317-320) - false statement published intentionally that damages reputation; offences such as incitement/ acts against peace and stability or the security of the State if the article goes that far; media-law breaches (false reporting, ethics) through the media regulator", "marks": 4}, {"point": "Burden: prosecution must prove beyond reasonable doubt that the statements were false/ distorted, published by him, malicious (intent), and caused damage; a Government as such has limited ''reputation'' - defamation protects persons; truth, fair comment and public interest are defences", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Penal Code sections 317-320 (defamation, libel) and the defences, and the media law named in general terms: legal expert to confirm."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Law", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-law2012-case1', 2, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
It is important to apply the legal principles and logic directly relating to the case.
Mr. Karma Wangdi, a journalist from one of the media houses writes a malicious article in the newspaper against the Government trying to malign and tarnish the image of the Government. Mr. Karma has been asked by the Government to furnish a detailed explanation on what basis he has written the news article. Mr. Karma while going through the Constitution of Bhutan, he comes across the Article 7 (2), wherein he can defend his action in the name of the freedom of speech, opinion and expression. If Mr. Karma is taken to the court of law by the Office of Attorney General on behalf of the Government, will he be able to defend the case successfully?

3. Will Mr. Karma be able to defend the case successfully? Argue with reasons, and give your view. (10 marks)', 'It depends on the content and the evidence, but on the facts given he is unlikely to succeed by relying on Article 7(2) alone.
Arguments for Mr. Karma: Article 7(2) and 7(5) protect freedom of speech and of the press, and criticism of the Government - however harsh - is at the heart of that freedom in a democracy. If what he wrote is true or substantially true, or is honest opinion (fair comment) on a matter of public interest based on facts, or was published in good faith after reasonable checks (responsible journalism), these are recognised defences to defamation, and the prosecution must prove falsity and malice beyond reasonable doubt. The Government as an institution should tolerate criticism and answer it with facts, not prosecution; using the criminal law against a journalist could chill press freedom.
Arguments against him: the case states that the article is ''malicious'' and written ''to malign and tarnish the image of the Government''. Freedom of expression does not protect deliberately false statements made with malice. Article 7(22) allows reasonable restrictions by law to protect the rights and reputation of others and the peace, stability and well-being of the nation. If the OAG proves that the content was false or distorted and published with the intention of damaging the reputation of the Government''s members or misleading the public, the Penal Code provisions on defamation/ libel and the media law apply, and Article 7(2) will not be a defence.
My view: if Mr. Karma cannot show a factual basis for his article (which is why he was asked to explain it), he will not succeed; Article 7(2) protects responsible criticism, not malicious falsehood. If he can show that his statements are true or fair comment made in good faith, he should succeed. In either case the proportionate remedy is a correction, apology or right of reply, with criminal penalties kept for serious, malicious falsehood.', null, '[{"point": "If the content is true, fair comment on public matters or in good faith for the public interest - he can defend successfully: Article 7(2), 7(5); truth and fair comment defences; criticism of Government is protected; burden on prosecution", "marks": 4}, {"point": "If the article is false and written with malice to malign (as the facts say) - Article 7(2) is no shield; Article 7(22) permits restriction for the rights of others/ peace and stability; liable for defamation/ media sanctions", "marks": 4}, {"point": "Clear view with reasons, e.g. ''likely not, if malice and falsity are proved; yes if he can show truth/ fair comment''; also note responsible journalism, right of reply, correction/ apology, proportionate penalty", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Law", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-law2012-case1', 3, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
It is important to apply the legal principles and logic directly relating to the case.
A contract has been signed and executed between Mr. Banerjee, Kolkata based business man and Mr. Dorji Passang from Thimphu. Mr. Banerjee agreed to supply the leather goods worth Rs. 400,000.00 to Mr. Dorji Passang. The contract was signed at Phuentsholing in the presence of Mr. Jagdish from Jaigaon (witness of Mr. Banerjee) and Mr. Tenzin Dorji from Phuentsholing (witness of Mr. Dorji Passang).
Mr. Dorji Passang has already paid Rs. 200,000.00 on 1st May 2012 as an advance to Mr. Banerjee as per the terms and conditions of the contract. Mr. Dorji Passang accordingly obtained the money receipt. The goods were supposed to reach the Phuentsholing port latest by 31st July 2012 and the balance money was agreed to be paid by Mr. Dorji Passang.
The two witnesses find that Mr. Banerjee has intentionally breached the contract. One of the provisions in the contract also states that any party breaching the contract shall be liable to pay a fine of Nu. 150,000.00.
Mr. Dorji Passang has served repeated written notices (including the final notice) in addition to innumerous telephonic calls made to Mr. Banerjee. Mr. Passang now wants to initiate legal actions against his business partner either to get his goods or reimbursement of Rs. 200,000.00 along with the stipulated fine from Mr. Banerjee.
Mr. Dorji Passang now approaches you to seek your legal advices:

1. Is there any legal ground for Mr. Dorji Passang to seek legal remedy? (6 marks)', 'Yes. There is a valid and enforceable contract: Mr. Banerjee offered to supply leather goods worth Rs. 400,000 and Mr. Dorji Passang accepted; there is consideration, the parties are competent, the object is lawful, and the contract is in writing, signed and witnessed by two persons. Mr. Dorji Passang performed his part by paying an advance of Rs. 200,000 on 1 May 2012, proved by the money receipt.
Mr. Banerjee failed to deliver the goods by the agreed date of 31 July 2012 and ignored repeated written notices and telephone calls; the witnesses also say the breach was intentional. This failure to perform is a breach of contract, which gives Mr. Dorji Passang a cause of action.
He may claim either specific performance (an order to deliver the goods on payment of the balance) or, treating the contract as ended, refund of the advance of Rs. 200,000 with compensation (the agreed sum of Nu. 150,000 or such amount as the court finds reasonable) and interest and costs. Today the Contract Act of Bhutan 2013 governs these remedies.', null, '[{"point": "Yes: a valid contract - offer, acceptance, consideration (Rs. 400,000), competent parties, free consent, lawful object, written, signed and witnessed; part-payment of Rs. 200,000 proved by receipt", "marks": 2}, {"point": "Breach: goods not delivered by 31 July 2012 (time fixed), intentional; repeated notices ignored - cause of action arises", "marks": 2}, {"point": "Remedies: specific performance (delivery) or refund of advance with compensation/ agreed sum and interest; Contract Act of Bhutan 2013 (now) and general contract principles", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6,
    648, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Law", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-law2012-case2', 1, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.5, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.5, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
It is important to apply the legal principles and logic directly relating to the case.
A contract has been signed and executed between Mr. Banerjee, Kolkata based business man and Mr. Dorji Passang from Thimphu. Mr. Banerjee agreed to supply the leather goods worth Rs. 400,000.00 to Mr. Dorji Passang. The contract was signed at Phuentsholing in the presence of Mr. Jagdish from Jaigaon (witness of Mr. Banerjee) and Mr. Tenzin Dorji from Phuentsholing (witness of Mr. Dorji Passang).
Mr. Dorji Passang has already paid Rs. 200,000.00 on 1st May 2012 as an advance to Mr. Banerjee as per the terms and conditions of the contract. Mr. Dorji Passang accordingly obtained the money receipt. The goods were supposed to reach the Phuentsholing port latest by 31st July 2012 and the balance money was agreed to be paid by Mr. Dorji Passang.
The two witnesses find that Mr. Banerjee has intentionally breached the contract. One of the provisions in the contract also states that any party breaching the contract shall be liable to pay a fine of Nu. 150,000.00.
Mr. Dorji Passang has served repeated written notices (including the final notice) in addition to innumerous telephonic calls made to Mr. Banerjee. Mr. Passang now wants to initiate legal actions against his business partner either to get his goods or reimbursement of Rs. 200,000.00 along with the stipulated fine from Mr. Banerjee.
Mr. Dorji Passang now approaches you to seek your legal advices:

2. Advise Mr. Dorji Passang what are the sequential actions required to be taken by him in order to recover the money. (8 marks)', '1. Gather and preserve evidence: the signed contract, the money receipt for Rs. 200,000, copies of all written notices with proof of delivery, call records, and the names and addresses of the two witnesses. Work out the claim: the advance, the agreed sum for breach, interest and costs.
2. Send a formal legal notice (through a lawyer) demanding delivery or refund within a fixed time and stating that legal action will follow.
3. Try a negotiated settlement or mediation (for example through the Bhutan Alternative Dispute Resolution Centre, or arbitration if both agree); the courts also encourage settlement before trial. A settlement is quicker and easier to enforce across the border.
4. If that fails, file a civil suit (petition) in the competent court with the court fee, the documents and a list of witnesses, praying for specific performance or refund of Rs. 200,000 with the agreed sum, interest and costs.
5. The court issues summons to Mr. Banerjee; as he lives in Kolkata, service must be made in India through the procedure the court directs. The case proceeds through the preliminary hearing, opening statements, evidence and cross-examination of witnesses, and closing arguments, to judgment.
6. Execution: once the judgment is in his favour, apply to the court to execute it by attaching any money or goods of Mr. Banerjee in Bhutan; if his assets are only in India, the judgment may have to be enforced there (or a suit filed in India), which takes time. Either party may appeal to the higher court within the time allowed.
7. Only if there is evidence that Mr. Banerjee never intended to supply the goods (deception from the start) could a criminal complaint of cheating/ deceptive practice be made to the police; a mere failure to perform is a civil matter.', null, '[{"point": "Collect evidence: contract, money receipt, notices with proof of delivery, call records, witness details; calculate claim (advance, agreed sum, interest, costs)", "marks": 2}, {"point": "Final legal notice through a lawyer/ demand; attempt negotiated settlement or mediation/ arbitration (ADR) - courts encourage settlement", "marks": 2}, {"point": "File a civil suit (petition) in the competent court with court fee and documents; summons served on defendant (in India, through the court/ proper channels); preliminary hearing, evidence and witnesses, rebuttal, judgment", "marks": 2.5}, {"point": "Execution of the decree - attach property/ money; if defendant''s assets are in India, enforce there or sue in India; appeal rights; consider criminal complaint for cheating only if fraud from the start", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Law", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-law2012-case2', 2, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
It is important to apply the legal principles and logic directly relating to the case.
A contract has been signed and executed between Mr. Banerjee, Kolkata based business man and Mr. Dorji Passang from Thimphu. Mr. Banerjee agreed to supply the leather goods worth Rs. 400,000.00 to Mr. Dorji Passang. The contract was signed at Phuentsholing in the presence of Mr. Jagdish from Jaigaon (witness of Mr. Banerjee) and Mr. Tenzin Dorji from Phuentsholing (witness of Mr. Dorji Passang).
Mr. Dorji Passang has already paid Rs. 200,000.00 on 1st May 2012 as an advance to Mr. Banerjee as per the terms and conditions of the contract. Mr. Dorji Passang accordingly obtained the money receipt. The goods were supposed to reach the Phuentsholing port latest by 31st July 2012 and the balance money was agreed to be paid by Mr. Dorji Passang.
The two witnesses find that Mr. Banerjee has intentionally breached the contract. One of the provisions in the contract also states that any party breaching the contract shall be liable to pay a fine of Nu. 150,000.00.
Mr. Dorji Passang has served repeated written notices (including the final notice) in addition to innumerous telephonic calls made to Mr. Banerjee. Mr. Passang now wants to initiate legal actions against his business partner either to get his goods or reimbursement of Rs. 200,000.00 along with the stipulated fine from Mr. Banerjee.
Mr. Dorji Passang now approaches you to seek your legal advices:

3. Which court has the jurisdiction to hear the case? (8 marks)', 'Jurisdiction depends on where the cause of action arose and where the defendant lives. Here the contract was signed at Phuentsholing, the advance was paid under it, and the goods were to be delivered at Phuentsholing; the breach (non-delivery) therefore occurred in Phuentsholing. A Bhutanese court has jurisdiction over a contract made and to be performed in Bhutan, even though the defendant lives in India.
The court of first instance would be the Phuentsholing Drungkhag (Dungkhag) Court, which hears civil cases arising within its area, or the Chhukha Dzongkhag Court if the matter is outside the Dungkhag Court''s jurisdiction. Appeals would go to the Dzongkhag Court, the High Court and the Supreme Court in turn. The Thimphu Dzongkhag Court is not the proper court merely because Mr. Dorji Passang lives in Thimphu.
Alternatively, because Mr. Banerjee lives and does business in Kolkata, Mr. Dorji Passang could sue him in the competent civil court in India, where enforcement against his assets would be easier. The contract contains no clause choosing the governing law, the forum or arbitration, which is why this question arises at all.', null, '[{"point": "Territorial: contract signed at Phuentsholing, advance paid and goods to be delivered at Phuentsholing - cause of action arose there; Bhutanese courts have jurisdiction over a contract made and to be performed in Bhutan even though defendant lives in India", "marks": 3}, {"point": "Court: Phuentsholing Drungkhag (Dungkhag) Court as court of first instance (or Chhukha Dzongkhag Court if beyond its jurisdiction); Thimphu not proper merely because plaintiff lives there", "marks": 3}, {"point": "Alternative: courts in India where defendant resides/ carries on business (Kolkata) under Indian law - easier enforcement; no jurisdiction or arbitration clause in contract; appeals go up the hierarchy", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Phuentsholing Drungkhag Court as court of first instance and the pecuniary limits of Dungkhag courts: legal expert to confirm."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Law", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-law2012-case2', 3, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
It is important to apply the legal principles and logic directly relating to the case.
A contract has been signed and executed between Mr. Banerjee, Kolkata based business man and Mr. Dorji Passang from Thimphu. Mr. Banerjee agreed to supply the leather goods worth Rs. 400,000.00 to Mr. Dorji Passang. The contract was signed at Phuentsholing in the presence of Mr. Jagdish from Jaigaon (witness of Mr. Banerjee) and Mr. Tenzin Dorji from Phuentsholing (witness of Mr. Dorji Passang).
Mr. Dorji Passang has already paid Rs. 200,000.00 on 1st May 2012 as an advance to Mr. Banerjee as per the terms and conditions of the contract. Mr. Dorji Passang accordingly obtained the money receipt. The goods were supposed to reach the Phuentsholing port latest by 31st July 2012 and the balance money was agreed to be paid by Mr. Dorji Passang.
The two witnesses find that Mr. Banerjee has intentionally breached the contract. One of the provisions in the contract also states that any party breaching the contract shall be liable to pay a fine of Nu. 150,000.00.
Mr. Dorji Passang has served repeated written notices (including the final notice) in addition to innumerous telephonic calls made to Mr. Banerjee. Mr. Passang now wants to initiate legal actions against his business partner either to get his goods or reimbursement of Rs. 200,000.00 along with the stipulated fine from Mr. Banerjee.
Mr. Dorji Passang now approaches you to seek your legal advices:

4. Is there any lacuna in the contract? If yes, point out to Mr. Dorji Passang so that he does not repeat the same in the future. (8 marks)', 'Yes, the contract has several gaps:
1. No dispute-resolution clause: for a cross-border contract there is no clause on the governing law, the court with jurisdiction, or arbitration/ mediation, which now causes uncertainty and delay.
2. No clear delivery terms: who transports the goods, who bears the risk and insurance in transit, who pays customs duties and clearing, and what happens if delivery is late (time is of the essence, extension, termination).
3. No description of the goods: quantity, quality, specification, inspection and the right to reject defective goods.
4. Money terms: the price is in Indian Rupees but the sum for breach is in Ngultrum; the word ''fine'' is a criminal-law term - a private contract can provide only for compensation or liquidated damages, which must be a genuine pre-estimate of loss; a court may reduce a sum that is a penalty. There is no clause for refund of the advance with interest if the seller fails to deliver.
5. No security: he paid 50% in advance without a bank guarantee, letter of credit or performance security.
6. Witnesses: each witness is an associate of one party; witnesses can prove signing, but they cannot ''find'' a breach - that is for the court.
7. No notice clause with addresses for official communication.
Advice for the future: use a written contract that states the governing law and forum (or arbitration in Bhutan), clear delivery and payment terms (Incoterms), specifications, a liquidated damages clause in one currency, a refund clause, and payment through a letter of credit or against delivery, and have it checked by a lawyer.', null, '[{"point": "No governing-law, jurisdiction or arbitration clause in a cross-border contract; no clause on delivery terms (who transports, insures, pays duties; risk), quality/ specification and inspection of goods", "marks": 3}, {"point": "Money terms: price in Rs. but ''fine'' in Nu.; ''fine'' is a criminal term - should be liquidated damages (genuine pre-estimate) or courts may reduce a penalty; no clause on refund of advance, interest on delay, time being of the essence, termination", "marks": 3}, {"point": "Security: 50% advance without bank guarantee/ performance security; witnesses are each party''s own associates and cannot ''find'' breach; no notice/ address clause; advice for future contracts", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Treatment of penalty clauses under the Contract Act of Bhutan 2013: legal expert to confirm."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Law", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-law2012-case2', 4, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'By the practice set by the UN General Assembly in 1946, the Secretary-General of the United Nations is appointed for a term of:', null, 'The Charter (Article 97) does not fix the term; General Assembly resolution 11(I) of 1946 set a five-year term with possible re-appointment, and Secretaries-General have served at most two terms (Ban Ki-moon 2007-2016).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Ten years, and may be re-appointed', false, 1), ('B', 'Five years, and may be re-appointed', true, 2), ('C', 'Seven years, not renewable', false, 3), ('D', 'Three years, not renewable', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is a non-member observer State of the United Nations, and not a member State?', null, 'The Holy See (and the State of Palestine) have non-member observer State status; Nepal (1955), Bhutan (1971) and Switzerland (2002) are full members.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Bhutan', false, 1), ('B', 'Nepal', false, 2), ('C', 'The Holy See', true, 3), ('D', 'Switzerland', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In the World Trade Organization, decisions are normally taken by:', null, 'The WTO continues the GATT practice of decision-making by consensus (Article IX of the Marrakesh Agreement); voting, one member one vote, is rare.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The five largest trading members', false, 1), ('B', 'The Director-General alone', false, 2), ('C', 'A two-thirds vote weighted by share of world trade', false, 3), ('D', 'Consensus among all members', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A draft resolution of the UN Security Council on a substantive (non-procedural) matter is NOT adopted if:', null, 'Article 27(3) of the Charter: substantive decisions need nine affirmative votes including the concurring votes of the permanent members - a negative vote by any permanent member is a veto; by practice an abstention is not a veto.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Any non-permanent member votes against it', false, 1), ('B', 'Fewer than twelve members vote in favour', false, 2), ('C', 'Any permanent member abstains', false, 3), ('D', 'Any permanent member votes against it', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which one of the following is a specialised agency of the United Nations?', null, 'WHO is linked to the UN by an agreement under Articles 57 and 63 of the Charter; NATO, NAM and SAARC are separate organisations outside the UN system.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'World Health Organization (WHO)', true, 1), ('B', 'North Atlantic Treaty Organization (NATO)', false, 2), ('C', 'Non-Aligned Movement (NAM)', false, 3), ('D', 'South Asian Association for Regional Cooperation (SAARC)', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The legal principle on which a court''s decision is based, which binds lower courts as precedent, is called the:', null, 'The ratio decidendi (''reason for deciding'') is the binding part of a judgment; obiter dicta are remarks made in passing that are only persuasive; res judicata bars re-litigating a decided matter.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'N6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Res judicata', false, 1), ('B', 'Obiter dictum', false, 2), ('C', 'Amicus curiae', false, 3), ('D', 'Ratio decidendi', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Under Article 25 of the UN Charter, the decisions of the Security Council are:', null, 'Article 25: members agree to accept and carry out the decisions of the Security Council in accordance with the Charter - unlike most General Assembly resolutions, which are recommendations.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'N7', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Binding on all members of the United Nations, which agree to accept and carry them out', true, 1), ('B', 'Binding only after approval by the General Assembly', false, 2), ('C', 'Binding only on the members of the Security Council', false, 3), ('D', 'Recommendations that members may follow', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Under the Constitution of the Kingdom of Bhutan, the National Council consists of:', null, 'Article 11(1) of the Constitution: the National Council has twenty-five members - one elected by the voters of each of the twenty Dzongkhags and five eminent members nominated by the Druk Gyalpo; it is apolitical (candidates may not belong to a party).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'N8', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Twenty-five members: one elected from each of the twenty Dzongkhags and five eminent persons nominated by the Druk Gyalpo', true, 1), ('B', 'Twenty members, one elected from each Dzongkhag', false, 2), ('C', 'Forty-seven members elected from the constituencies', false, 3), ('D', 'Fifty-five members elected on party lines', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N8';
commit;

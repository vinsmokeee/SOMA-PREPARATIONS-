-- ME Paper III (Technical, Law): BCSE 2018, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'law', 'Law' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'law') is null then raise exception 'unknown specialisation law'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following intellectual property rights is automatically protected even without registration?', null, 'Copyright arises automatically when an original work is created and fixed (Berne Convention: no formalities); patents, designs and trademarks need registration.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Law", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Design', false, 1), ('B', 'Copyright', true, 2), ('C', 'Trademark', false, 3), ('D', 'Patent', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Kyoto Protocol on the United Nations Framework Convention on Climate Change came into force in', null, 'The Kyoto Protocol was adopted in 1997 and entered into force on 16 February 2005, after Russia''s ratification met the 55-party/ 55% emissions threshold.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Law", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1998', false, 1), ('B', '2001', false, 2), ('C', '2005', true, 3), ('D', '2007', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The United Nations Framework Convention on Climate Change, the United Nations Convention on Combatting Desertification and the Convention of Biological Diversity are commonly known as', null, 'The UNFCCC, the CBD and the UNCCD are called the Rio Conventions because they come from the 1992 Rio Earth Summit.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Law", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Kyoto Conventions', false, 1), ('B', 'Rio Conventions', true, 2), ('C', 'Vienna Conventions', false, 3), ('D', 'Paris Conventions', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The United Nations has 193 member states at present. How many member states did it have when it was established on 24th October 1945?', null, 'The UN began with 51 original members (the States at San Francisco plus Poland), when the Charter came into force on 24 October 1945.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Law", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '47', false, 1), ('B', '37', false, 2), ('C', '51', true, 3), ('D', '43', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following country is a permanent member of the Security Council of the United Nations?', null, 'The five permanent members are China, France, Russia, the United Kingdom and the United States (Charter Article 23).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Law", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Australia', false, 1), ('B', 'Japan', false, 2), ('C', 'France', true, 3), ('D', 'Germany', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In 2001, the United Nations was awarded the', null, 'The Nobel Peace Prize 2001 was awarded jointly to the United Nations and its Secretary-General Kofi Annan.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Law", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'World Bank Award for Poverty Reduction', false, 1), ('B', 'Nobel Peace Prize', true, 2), ('C', 'Global Climate Change Initiative Award', false, 3), ('D', 'International Space Award', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Norwegian Foreign Minister, Trygve Lie was the', null, 'Trygve Lie of Norway was the first Secretary-General of the United Nations (1946-1952).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Law", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'presiding judge in the Nuremberg War Crimes Trials after World War II.', false, 1), ('B', 'author of the Universal Declaration of Human Rights.', false, 2), ('C', 'first presiding judge of the International Court of Justice.', false, 3), ('D', 'first Secretary General of the United Nations.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The United Nations General Assembly approved a resolution to partition Palestine, approving the creation of the state of Israel in', null, 'General Assembly resolution 181 (II) of 29 November 1947 recommended the partition of Palestine into Arab and Jewish States.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Law", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1945', false, 1), ('B', '1946', false, 2), ('C', '1947', true, 3), ('D', '1948', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Kofi Annan was the Secretary General of the United Nations during', null, 'Kofi Annan of Ghana was Secretary-General from 1 January 1997 to 31 December 2006.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Law", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1997-2006', true, 1), ('B', '2001-2011', false, 2), ('C', '2011-2016', false, 3), ('D', '1992-1997', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which one of the following is a principal organ of the United Nations?', null, 'Article 7 of the Charter: the principal organs are the General Assembly, Security Council, ECOSOC, Trusteeship Council, ICJ and Secretariat; WIPO is a specialised agency, the ICC and WTO are outside the UN.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Law", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'World Trade Organization.', false, 1), ('B', 'International Criminal Court.', false, 2), ('C', 'Economic and Social Council.', true, 3), ('D', 'World Intellectual Property Organization.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Universal Declaration of Human Rights was adopted in', null, 'The General Assembly adopted the Universal Declaration of Human Rights on 10 December 1948 in Paris.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Law", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1946', false, 1), ('B', '1950', false, 2), ('C', '1952', false, 3), ('D', '1948', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Under the Convention on the Rights of the Child, a child is', null, 'Article 1 of the CRC: a child is every human being below the age of eighteen years unless majority is attained earlier under national law.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Law", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'a person below the age of 18 years.', true, 1), ('B', 'a person between the age of 12 and 16 years.', false, 2), ('C', 'a person between the age of 12 and 18 years.', false, 3), ('D', 'a person below the age of 12 years.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The acronym UNEP stands for', null, 'UNEP is the United Nations Environment Programme, set up after the 1972 Stockholm Conference, with headquarters in Nairobi.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Law", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'United Nations for Eradication of Poverty.', false, 1), ('B', 'United Nations Economic Program.', false, 2), ('C', 'United Nations Environment Program.', true, 3), ('D', 'United Nations Education Program.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The members of the United Nations Human Rights Council (HRC) are selected by the UN General Assembly for staggered three-year terms on a regional group basis. It has:', null, 'The Human Rights Council (2006) has 47 members elected by the General Assembly for three-year terms on the basis of equitable geographical distribution.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Law", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '57 members', false, 1), ('B', '47 members', true, 2), ('C', '53 members', false, 3), ('D', '63 members', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'WIPO has its Headquarters at', null, 'WIPO''s headquarters are in Geneva, Switzerland.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Law", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The Hague', false, 1), ('B', 'New York', false, 2), ('C', 'Vienna', false, 3), ('D', 'Geneva', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The International Court of Justice was established in place of', null, 'The ICJ, the principal judicial organ of the UN (1945), succeeded the League''s Permanent Court of International Justice; its Statute is based on the PCIJ Statute.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Law", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Permanent Court of International Justice', true, 1), ('B', 'International Court of War Crimes', false, 2), ('C', 'The International War Crimes Tribunal', false, 3), ('D', 'The International Criminal Court', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The rulings of the ICJ are enforced under Chapter XIV of the UN Charter by', null, 'Article 94(2) of the Charter (Chapter XIV): if a party fails to comply with a judgment, the other party may have recourse to the Security Council, which may make recommendations or decide on measures.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Law", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'UN Legal Council', false, 1), ('B', 'UN Security Council', true, 2), ('C', 'UN Justice Council', false, 3), ('D', 'UN Judgment Enforcement Council', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Under Article 9 of the Statute of International Court of Justice, the membership of the court is supposed to have', null, 'Article 9 of the ICJ Statute: the body as a whole should represent the main forms of civilization and the principal legal systems of the world.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Law", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'representation on the basis of main forms of civilization and of the principal legal systems of the world.', true, 1), ('B', 'representation on the basis of principal political, economic, cultural and social systems of the world.', false, 2), ('C', 'balanced regional representation of member states.', false, 3), ('D', 'equitable representation of the developed, developing and underdeveloped member states.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The World Trade Organization was established on', null, 'The WTO came into being on 1 January 1995 under the Marrakesh Agreement (1994).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Law", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1st January 1990', false, 1), ('B', '1st January 1992', false, 2), ('C', '1st January 1995', true, 3), ('D', '1st January 1988', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which one of the following is not a principle of the trading system under the WTO?', null, 'WTO principles include non-discrimination (MFN and national treatment), reciprocity/ freer trade, binding and enforceable commitments, transparency and fair competition; a ''favourable balance of payments'' is not one.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Law", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M33', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M33' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Favourable Balance of Payment', true, 1), ('B', 'Reciprocity', false, 2), ('C', 'Non-discrimination', false, 3), ('D', 'Binding and enforceable commitments', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M33';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which one of the following is not a major thematic area under human rights in international law?', null, 'Human rights are usually grouped as civil, political, economic, social and cultural rights; privacy is one civil right, not a separate major category.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Law", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M35', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M35' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Privacy rights.', true, 1), ('B', 'Cultural rights.', false, 2), ('C', 'Economic rights.', false, 3), ('D', 'Political rights.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M35';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Because of historical reasons, which country considers the “Dignity of Life” as more important than “Right to Life” itself?', null, 'Germany''s Basic Law (1949) begins with ''Human dignity shall be inviolable'' (Article 1), a response to Nazi crimes; the Constitutional Court has treated dignity as the highest value, above the right to life itself (e.g. Aviation Security Act case, 2006).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Law", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M36', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M36' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Russia', false, 1), ('B', 'China', false, 2), ('C', 'Japan', false, 3), ('D', 'Germany', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M36';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which one of the following is non-justiciable?', null, 'Directive Principles of State Policy (in Bhutan, the Principles of State Policy in Article 9) are goals for the State and cannot be enforced in court.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Law", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M37', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M37' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Fundamental duties', false, 1), ('B', 'Fair trial', false, 2), ('C', 'Fundamental rights', false, 3), ('D', 'Directive Principles of State Policy', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M37';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which one of the following is not a Due Process Right?', null, 'Due process (fair trial) rights include counsel, cross-examination of witnesses and adequate time to prepare a defence; there is no right to the lowest penalty.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Law", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M38', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M38' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Right to be imposed lowest penalty.', true, 1), ('B', 'Right to legal counsel.', false, 2), ('C', 'Right for adequate time to prepare defense.', false, 3), ('D', 'Right to cross examine a witness.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M38';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Civil and political rights are categorized under', null, 'Civil and political rights are first-generation rights; economic, social and cultural rights are second-generation; solidarity rights are third-generation.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Law", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M39', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M39' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Second Generation Rights', false, 1), ('B', 'Fourth Generation Rights', false, 2), ('C', 'First Generation Rights', true, 3), ('D', 'Third Generation Rights', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M39';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which one of the following is the correct sequence in which the UN adopted the important Human Rights instruments?', null, 'UDHR 1948; ICCPR and ICESCR both adopted on 16 December 1966; CEDAW 1979 - only option a has the UDHR first and CEDAW last.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Law", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M40', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M40' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'UDHR, CEDAW, ICESCR, ICCPR', false, 1), ('B', 'UDHR, ICCPR, ICESCR, CEDAW', true, 2), ('C', 'ICESCR, CEDAW, UDHR, ICCPR', false, 3), ('D', 'ICCPR, ICESCR, CEDAW, UDHR', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M40';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The UDHR was framed by the Human Rights Commission under the Chairmanship of', null, 'Eleanor Roosevelt chaired the UN Commission on Human Rights that drafted the UDHR (John Humphrey and René Cassin were leading drafters).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Law", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M41', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M41' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Rene Cassin.', false, 1), ('B', 'Eleanor Roosevelt.', true, 2), ('C', 'Teddy Roosevelt.', false, 3), ('D', 'John Humphrey.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M41';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which one of the following is Bhutan not a member of?', null, 'Bhutan is a member of SAARC, BIMSTEC and the Non-Aligned Movement; NATO is a North Atlantic military alliance.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Law", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M42', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M42' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'SAARC', false, 1), ('B', 'NAM', false, 2), ('C', 'BIMSTEC', false, 3), ('D', 'NATO', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M42';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'PETA is', null, 'PETA (People for the Ethical Treatment of Animals) is an animal rights organisation.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Law", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M43', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M43' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'a trade organization.', false, 1), ('B', 'a climate change organization.', false, 2), ('C', 'an animal rights organization.', true, 3), ('D', 'a human rights organization.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M43';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A treaty may come into force for a state in the following ways EXCEPT:', null, 'VCLT Article 11: consent to be bound may be expressed by signature, exchange of instruments (e.g. notes), ratification, acceptance, approval or accession; proclamation is not a way of becoming bound.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Law", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M44', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M44' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Exchange of Notes.', false, 1), ('B', 'Ratification.', false, 2), ('C', 'Proclamation.', true, 3), ('D', 'Accession.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M44';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The sustainable development goals adopted by the UN General Assembly has', null, 'The 2030 Agenda (General Assembly, September 2015) has 17 Sustainable Development Goals.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Law", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M45', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M45' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '17 development goals.', true, 1), ('B', '21 development goals.', false, 2), ('C', '15 development goals.', false, 3), ('D', '19 development goals.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M45';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The following are the main sources of international laws EXCEPT:', null, 'Article 38(1) of the ICJ Statute: treaties, international custom, general principles of law recognised by civilized nations, and judicial decisions and teachings as subsidiary means; the national laws of particular States are not a source.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Law", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'M46', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M46' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Customary international law', false, 1), ('B', 'General principles of law recognized by civilized nations', false, 2), ('C', 'Treaty law', false, 3), ('D', 'Roman, Greek and American laws', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M46';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Describe briefly the treaty making process starting with negotiation to ratification.', 'Treaties are made in stages, set out in the Vienna Convention on the Law of Treaties 1969 (VCLT):
1. Negotiation: the States appoint representatives who hold full powers (VCLT Article 7); Heads of State, Heads of Government and Foreign Ministers, and heads of diplomatic missions for treaties with the host State, need no full powers. Bilateral treaties are negotiated directly; multilateral treaties usually at an international conference or within an international organisation.
2. Adoption of the text: the agreed text is adopted by the consent of all States taking part, or at an international conference by a two-thirds majority of the States present and voting unless they decide otherwise (Article 9).
3. Authentication: the text is established as authentic and definitive, by the procedure agreed or by signature, signature ad referendum or initialling (Article 10). After this the text cannot be changed except by a new agreement.
4. Signature: often the treaty is signed subject to ratification. Signature alone does not bind the State unless the treaty says so, but the signatory must not defeat the object and purpose of the treaty before it enters into force (Article 18).
5. Expression of consent to be bound: by signature, exchange of instruments, ratification, acceptance, approval or accession (Articles 11-15). Accession is used by States that did not sign. Reservations may be made unless prohibited or incompatible with the object and purpose (Article 19).
6. Ratification: the State first completes its domestic procedure - in Bhutan treaties are ratified by Parliament (Constitution Article 10(25) read with the Rules of Procedure for Treaty Making 2016) - and then the instrument of ratification is exchanged (bilateral) or deposited with the depositary (multilateral).
7. Entry into force and registration: the treaty enters into force as it provides, e.g. after a set number of ratifications (Article 24), and is registered with the UN Secretariat (Charter Article 102) so that it can be invoked before UN organs.', null, '[{"point": "Negotiation: by representatives with full powers (VCLT Article 7) - Heads of State/ Government and Foreign Ministers without full powers; bilateral talks or conferences (1)", "marks": 1}, {"point": "Adoption of the text: consent of all participating States, or two-thirds at an international conference (Article 9) (1)", "marks": 1}, {"point": "Authentication: the text is made definitive - by signature, signature ad referendum or initialling (Article 10) (1)", "marks": 1}, {"point": "Expression of consent to be bound: signature, exchange of instruments, ratification, acceptance, approval or accession (Articles 11-15); signature subject to ratification creates the duty not to defeat the object and purpose (Article 18); reservations (Article 19) (1)", "marks": 1}, {"point": "Ratification: domestic approval (in Bhutan, Parliament - Constitution Article 10(25), Rules of Procedure for Treaty Making 2016), then exchange or deposit of the instrument; entry into force (Article 24); registration with the UN Secretariat (Charter Article 102) (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Law", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'S1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'S1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Under International Trade Law, what do you understand by National/Domestic Treatment of Goods (foreign goods)?', 'National treatment is one of the two pillars of the WTO principle of non-discrimination (the other is most-favoured-nation treatment, which forbids discrimination between trading partners). It means that a member must treat imported goods, once they have crossed the border and entered its market, no less favourably than like goods produced at home. It is set out in Article III of the GATT 1994.
Scope: (1) internal taxes and other internal charges must not be applied to imported products in excess of those applied to like domestic products (Article III:2); (2) laws, regulations and requirements affecting the internal sale, offering for sale, purchase, transportation, distribution or use of goods must give imported goods treatment no less favourable than like domestic goods (Article III:4); (3) internal quantitative rules must not require a specified share of domestic products. ''Like products'' are judged by their properties, end uses, consumer tastes and tariff classification.
National treatment applies only after the goods have entered the market: charging a customs duty at the border is not a breach, even if local goods pay no duty. The same principle applies to services (GATS Article XVII, for committed sectors) and intellectual property (TRIPS Article 3).
Exceptions: government procurement for its own use (Article III:8(a)), subsidies paid only to domestic producers (Article III:8(b)), and the general exceptions of Article XX (public morals, health, conservation, etc.) and security exceptions.
Example: if a country taxes imported whisky or soft drinks at a higher rate than locally made drinks that compete with them, or requires retailers to stock only local goods, it breaches national treatment. Its purpose is to stop internal measures from being used as hidden protection that cancels tariff concessions.', null, '[{"point": "Meaning: imported goods, once they have entered the market (after customs), must be treated no less favourably than like domestic goods - GATT 1994 Article III; together with MFN it is the WTO non-discrimination principle (2)", "marks": 2}, {"point": "Scope: internal taxes and charges (III:2) and laws, regulations and requirements on sale, purchase, transport, distribution and use (III:4); ''like products''; applies after the border - customs duties at the border are allowed; also in GATS (Article XVII) and TRIPS (Article 3) (2)", "marks": 2}, {"point": "Exceptions/ example: government procurement (III:8), subsidies to domestic producers, general exceptions (Article XX); example - a higher sales tax on imported than on local beverages violates it (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Law", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'S2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'S2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'What are the general grounds for refusal of extradition of a person accused of a crime from one country to another?', 'Extradition is the surrender of a person accused or convicted of a crime by one State (the requested State) to another (the requesting State), usually under a treaty, a convention or national law. Requests may be refused on these general grounds:
1. No double criminality: the act must be an offence in both States (often punishable with at least a minimum term, e.g. one year).
2. Political offence exception: extradition is refused for political offences; modern treaties exclude terrorism, genocide, war crimes and attacks on heads of State from this exception.
3. Military or fiscal offences: purely military offences (desertion) and, in older treaties, tax offences may be excluded.
4. Discrimination clause: refusal where the request is really made to prosecute or punish the person because of race, religion, nationality, ethnic origin, sex or political opinion.
5. Human rights grounds: real risk of torture or cruel, inhuman or degrading treatment, of a flagrantly unfair trial, or of the death penalty unless assurances are given (non-refoulement; Convention against Torture Article 3).
6. Nationality: many States do not extradite their own nationals; they must then prosecute them at home (aut dedere aut judicare).
7. Ne bis in idem: the person has already been tried and acquitted, convicted or pardoned for the same offence.
8. Lapse of time: prosecution or punishment barred by limitation in either State.
9. Pending proceedings in the requested State for the same act, or the offence was committed in its territory.
10. Insufficient evidence (no prima facie case) or defects in the request; no treaty or reciprocity.
11. Rule of speciality not assured (the person may be tried only for the offence for which he was surrendered), trial in absentia without a retrial, or humanitarian reasons such as age or serious illness.', null, '[{"point": "Offence-related: no double criminality; political offence exception (not for terrorism/ genocide-type crimes under treaties); purely military or fiscal offences in some treaties; offence too minor (below the penalty threshold) (1.5)", "marks": 1.5}, {"point": "Person/ human rights: risk of persecution on grounds of race, religion, nationality, political opinion (discrimination clause); risk of torture or inhuman treatment, unfair trial or death penalty without assurances; non-refoulement; humanitarian reasons (age, health) (1.5)", "marks": 1.5}, {"point": "Procedural/ other: nationality of the person (many States do not extradite own nationals - aut dedere aut judicare); ne bis in idem (already tried/ acquitted or pardoned); lapse of time/ prescription; pending prosecution in the requested State; insufficient evidence; no treaty or reciprocity; rule of speciality not assured (2)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Law", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'S3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'S3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Explain the maxim Pacta Sunt Servenda and describe its importance or significance in international law.', 'Meaning: pacta sunt servanda is Latin for ''agreements must be kept''. Article 26 of the Vienna Convention on the Law of Treaties 1969 states it: every treaty in force is binding upon the parties to it and must be performed by them in good faith. It is also a rule of customary international law and a general principle of law, and Article 2(2) of the UN Charter requires members to fulfil in good faith the obligations they have assumed under the Charter.
Corollary: under Article 27 of the VCLT, a party may not invoke the provisions of its internal law as justification for its failure to perform a treaty. A State that breaks a treaty commits an internationally wrongful act and must make reparation (Chorzów Factory case).
Significance:
1. It is the foundation of the law of treaties and of much of international law - without it treaties would be mere statements of intention.
2. It brings certainty, stability and predictability to relations between States and builds mutual trust, so States can plan and cooperate (trade, borders, human rights, environment).
3. It protects small and weak States, which depend on agreements rather than power.
4. It supports the functioning of international organisations, which are created by treaties.
5. Good faith also governs interpretation (Article 31) and prevents a party from defeating the object of a treaty.
Limits: the rule applies only to valid treaties in force. A treaty procured by coercion or fraud, or conflicting with a peremptory norm (jus cogens, Article 53), is void; a treaty may be terminated or suspended for material breach (Article 60), supervening impossibility of performance (Article 61) or a fundamental change of circumstances - rebus sic stantibus (Article 62), which tribunals apply very narrowly (Gabčíkovo-Nagymaros case, 1997).', null, '[{"point": "Meaning: ''agreements must be kept'' - every treaty in force is binding on the parties and must be performed by them in good faith (VCLT Article 26); also customary law; UN Charter Article 2(2) good faith (1.5)", "marks": 1.5}, {"point": "Corollary: a party may not invoke its internal law as justification for failure to perform a treaty (Article 27); State responsibility for breach (1)", "marks": 1}, {"point": "Significance: foundation of treaty law and international order - certainty, stability, trust and predictability in relations; basis of the binding force of international obligations; protects weaker States; underpins international organisations and trade (1.5)", "marks": 1.5}, {"point": "Limits: treaty must be valid and in force - void for coercion, fraud or conflict with jus cogens (Article 53); termination for material breach (Article 60), supervening impossibility (Article 61), fundamental change of circumstances - rebus sic stantibus (Article 62), applied narrowly (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Law", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'S4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'S4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
You are a licensed, practicing lawyer retained on an annual basis by Kinley.
Kinley and Tenzin were playing cards on 15th June 2018. Tenzin lost Nu. 50,000/- to Kinley during the course of their gaming session. However, Tenzin had only Nu. 5000/- with him. They agreed that Tenzin could pay what he had that evening, and pay the remaining Nu. 45,000/- within 2 months.
Kinley and Tenzin executed an agreement on the above conditions of payment of gambling debt, which was witnessed.
Tenzin refused to honour the agreement after the expiry of two months and pay the remaining money to Kinley.
Tenzin came to your office seeking legal advice and representation.
Subsequently, Kinley too came to you for legal counsel.

1. Advice Tenzin your inability to give him legal advice and representation. (5 marks)', 'Advice to Tenzin:
1. I must decline to advise or represent you because of a conflict of interest. I am retained on an annual basis by Kinley, so he is my existing client. Your dispute is with Kinley over the very debt you would want my help on, so your interests and his are directly opposed. A lawyer cannot act for both sides of the same dispute, or against an existing client in the same matter.
2. My professional duties make this compulsory: I owe Kinley loyalty and confidentiality, and I must be able to give independent advice. The rules of ethical conduct for Jabmis (under the Jabmi Act 2003, now overseen by the Bar Council of Bhutan constituted under the Jabmi (Amendment) Act 2016) forbid acting where there is such a conflict; doing so would be professional misconduct and could harm both of you.
3. What happens now: I will not give you any advice on the merits and I will not charge you. Whatever you have told me so far will be kept confidential and will not be used for or disclosed to anyone else. I advise you to consult another Jabmi of your choice (or legal aid services) without delay, since there may be time limits and other consequences to consider.', null, '[{"point": "Conflict of interest: you are on an annual retainer for Kinley - an existing client whose interests are directly adverse to Tenzin''s in the same matter (the same debt); a lawyer cannot act for both sides (2)", "marks": 2}, {"point": "Duties to Kinley and to the profession: loyalty, confidentiality, independence; rules of professional conduct for Jabmis (Jabmi Act 2003, Bar Council under the Jabmi (Amendment) Act 2016) - acting would be professional misconduct (1.5)", "marks": 1.5}, {"point": "How to decline: tell Tenzin promptly and politely, without disclosing Kinley''s affairs; keep anything Tenzin has said confidential and do not use it; advise him to consult another Jabmi or legal aid; no fee, no advice on the merits (1.5)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan-specific law written by Claude from web sources (Penal Code sections 393-395 and 430-431 as reported in Bhutanese news). An expert should confirm the sentencing range for a petty misdemeanour, fine in lieu of imprisonment, how section 430 applies to a co-offender, the Contract Act 2013 provisions on unlawful agreements and the Evidence Act 2005/ Bar Council rules on privilege and conflict of interest."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Law", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-law2018-case1', 1, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
You are a licensed, practicing lawyer retained on an annual basis by Kinley.
Kinley and Tenzin were playing cards on 15th June 2018. Tenzin lost Nu. 50,000/- to Kinley during the course of their gaming session. However, Tenzin had only Nu. 5000/- with him. They agreed that Tenzin could pay what he had that evening, and pay the remaining Nu. 45,000/- within 2 months.
Kinley and Tenzin executed an agreement on the above conditions of payment of gambling debt, which was witnessed.
Tenzin refused to honour the agreement after the expiry of two months and pay the remaining money to Kinley.
Tenzin came to your office seeking legal advice and representation.
Subsequently, Kinley too came to you for legal counsel.

2. Advice Kinley on the enforceability of the agreement against Tenzin. (5 marks)', 'Advice to Kinley:
1. The debt comes from gambling. Under section 393 of the Penal Code of Bhutan 2004 a person is guilty of gambling if he stakes or wagers something of value on a contest of chance or a future contingent event not under his control. Playing cards for money is exactly that, and it is not an authorised lottery (the only exception, section 395). So the Nu. 50,000 ''won'' is the result of a criminal offence committed by both of you.
2. A valid contract needs, among other things, a lawful object and lawful consideration (Contract Act of Bhutan 2013). An agreement to pay a gambling loss has as its consideration an act forbidden by the Penal Code; its object is to give effect to a crime. Such an agreement is unlawful and void. Putting it in writing and having it witnessed does not make it valid - the defect is illegality, not lack of proof. Courts follow the principle that no action arises from an illegal cause (ex turpi causa non oritur actio).
3. Effect: the agreement cannot be enforced against Tenzin; you cannot recover the remaining Nu. 45,000 in court. Equally, Tenzin is unlikely to be able to recover the Nu. 5,000 he paid, because both parties were equally at fault.
4. Practical advice: do not file a suit or try to collect the money by pressure. Filing would put the written agreement - evidence of your own offence - before the court and the police, and threatening Tenzin could create further liability.', null, '[{"point": "Gambling is a crime under the Penal Code of Bhutan (section 393; card games for money; authorised lottery excepted, section 395); the debt arises from that crime (1.5)", "marks": 1.5}, {"point": "An agreement whose object or consideration is forbidden by law/ criminal is unlawful and void under contract law (Contract Act of Bhutan 2013, lawful object and consideration needed) - writing and witnesses do not cure illegality; courts will not help a party to an illegal transaction (ex turpi causa) (2)", "marks": 2}, {"point": "Advice: the agreement cannot be enforced; Kinley cannot recover the Nu. 45,000 (and Tenzin likely cannot recover the Nu. 5,000 paid - parties equally at fault); suing would expose Kinley''s own offence - do not file a suit (1.5)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan-specific law written by Claude from web sources (Penal Code sections 393-395 and 430-431 as reported in Bhutanese news). An expert should confirm the sentencing range for a petty misdemeanour, fine in lieu of imprisonment, how section 430 applies to a co-offender, the Contract Act 2013 provisions on unlawful agreements and the Evidence Act 2005/ Bar Council rules on privilege and conflict of interest."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Law", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-law2018-case1', 2, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
You are a licensed, practicing lawyer retained on an annual basis by Kinley.
Kinley and Tenzin were playing cards on 15th June 2018. Tenzin lost Nu. 50,000/- to Kinley during the course of their gaming session. However, Tenzin had only Nu. 5000/- with him. They agreed that Tenzin could pay what he had that evening, and pay the remaining Nu. 45,000/- within 2 months.
Kinley and Tenzin executed an agreement on the above conditions of payment of gambling debt, which was witnessed.
Tenzin refused to honour the agreement after the expiry of two months and pay the remaining money to Kinley.
Tenzin came to your office seeking legal advice and representation.
Subsequently, Kinley too came to you for legal counsel.

3. Advice Kinley on his liability for the offence of gambling under the Penal Code. (7.5 marks)', '1. The offence: section 393 of the Penal Code of Bhutan 2004 makes a person guilty of gambling if he stakes or wagers something of value upon the outcome of a contest of chance or a future contingent event not under his control or influence. The only exception is an authorised lottery (section 395).
2. Application to you: on 15 June 2018 you and Tenzin played cards for money and Tenzin ''lost'' Nu. 50,000 to you. Each of you staked money on the outcome of a card game, which depends largely on chance. This satisfies the elements of section 393. It does not matter that you won rather than lost - the offence is the staking or wagering itself - and a private game among friends is not an authorised lottery. The Nu. 5,000 you received and the written, witnessed agreement to pay the ''gambling debt'' are strong evidence against you (and against Tenzin, who is equally liable).
3. Grading and penalty: under section 394 gambling is graded a petty misdemeanour. The Penal Code''s sentencing range for a petty misdemeanour is imprisonment of at least one month and less than one year; for lower-grade offences the court may permit payment of a fine in lieu of imprisonment (thrimthue). The money gained from the crime may also be confiscated.
4. Advice: you are therefore exposed to prosecution for gambling. The prosecution must prove each element beyond reasonable doubt, and you have the right to counsel and a fair trial. If charged, mitigating factors such as a first offence, a private game, remorse and cooperation can reduce the sentence. Above all, do not try to enforce the gambling agreement, which would itself bring the offence to the notice of the authorities.', null, '[{"point": "Elements of section 393 explained: staking or wagering something of value on the outcome of a contest of chance or a future contingent event not under the defendant''s control (2)", "marks": 2}, {"point": "Application: Kinley played cards for money on 15 June 2018 and won Nu. 50,000 - he staked value on a game of chance; winning is no defence; not an authorised lottery (section 395); the written, witnessed agreement and the Nu. 5,000 received are evidence; Tenzin equally liable (2.5)", "marks": 2.5}, {"point": "Grading and penalty: petty misdemeanour (section 394) - imprisonment of at least one month and less than one year; the court may allow a fine in lieu of imprisonment (thrimthue) for such grades; possible forfeiture of the winnings (1.5)", "marks": 1.5}, {"point": "Advice: prosecution must prove the elements beyond reasonable doubt; right to counsel and a fair trial; mitigating factors (first offence, small private game, cooperation); do not try to enforce the debt (1.5)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 7.5,
    810, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan-specific law written by Claude from web sources (Penal Code sections 393-395 and 430-431 as reported in Bhutanese news). An expert should confirm the sentencing range for a petty misdemeanour, fine in lieu of imprisonment, how section 430 applies to a co-offender, the Contract Act 2013 provisions on unlawful agreements and the Evidence Act 2005/ Bar Council rules on privilege and conflict of interest."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Law", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-law2018-case1', 3, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 4.5, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
You are a licensed, practicing lawyer retained on an annual basis by Kinley.
Kinley and Tenzin were playing cards on 15th June 2018. Tenzin lost Nu. 50,000/- to Kinley during the course of their gaming session. However, Tenzin had only Nu. 5000/- with him. They agreed that Tenzin could pay what he had that evening, and pay the remaining Nu. 45,000/- within 2 months.
Kinley and Tenzin executed an agreement on the above conditions of payment of gambling debt, which was witnessed.
Tenzin refused to honour the agreement after the expiry of two months and pay the remaining money to Kinley.
Tenzin came to your office seeking legal advice and representation.
Subsequently, Kinley too came to you for legal counsel.

4. Advice Kinley on the criminal liability for failure to report the offence of gambling under the Penal Code. (7.5 marks)', '1. The offence: section 430 of the Penal Code of Bhutan 2004 makes a person guilty of failure to report a crime if he witnesses the commission of a crime and fails to notify the lawful authority, such as the Royal Bhutan Police. Under section 431 it is graded a violation, the lowest grade of offence, which is punished with a fine rather than imprisonment.
2. Application: gambling is a crime (section 393). On 15 June 2018 you saw Tenzin commit it - he staked and lost money at cards - and you did not report it. Read literally, section 430 could apply to you (and equally to Tenzin, who saw you gamble).
3. Arguments in your favour: you were not a bystander but a participant in the same act. The purpose of section 430 is to make witnesses inform the authorities; requiring an offender to report a crime in which he himself took part would force him to incriminate himself, which is contrary to the right against self-incrimination and the presumption of innocence recognised in a fair criminal process. In practice, where the same person can be charged with the main offence, the prosecution charges that offence (gambling), and the failure-to-report charge adds little. A court would also consider whether punishing you twice for the same conduct is fair.
4. Conclusion: your risk of a separate conviction for failure to report is low but cannot be ruled out; if convicted, it would only be a violation punishable with a fine. If you decide to come forward voluntarily, that cooperation may count in mitigation for the gambling offence. Do not take any step to enforce the gambling debt.', null, '[{"point": "Section 430: a person is guilty of failure to report a crime if he witnesses the commission of a crime and fails to notify the lawful authority (police); graded a violation (section 431) - the lowest grade, punished by a fine (2.5)", "marks": 2.5}, {"point": "Application: Kinley witnessed Tenzin''s gambling (a crime) and did not report it - on the words of the section he could be liable; Tenzin likewise (2)", "marks": 2}, {"point": "But: Kinley was himself a participant - the duty is aimed at bystanders; reporting would mean confessing his own crime (principle against self-incrimination); in practice the prosecution charges the main offence (gambling) and the minor charge adds little; the court may treat it as part of the same conduct (2)", "marks": 2}, {"point": "Advice: risk is low but not nil; voluntary disclosure/ cooperation could mitigate; take no step to enforce the debt (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 7.5,
    810, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan-specific law written by Claude from web sources (Penal Code sections 393-395 and 430-431 as reported in Bhutanese news). An expert should confirm the sentencing range for a petty misdemeanour, fine in lieu of imprisonment, how section 430 applies to a co-offender, the Contract Act 2013 provisions on unlawful agreements and the Evidence Act 2005/ Bar Council rules on privilege and conflict of interest."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Law", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-law2018-case1', 4, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 4.5, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
You are a licensed, practicing lawyer retained on an annual basis by Kinley.
Kinley and Tenzin were playing cards on 15th June 2018. Tenzin lost Nu. 50,000/- to Kinley during the course of their gaming session. However, Tenzin had only Nu. 5000/- with him. They agreed that Tenzin could pay what he had that evening, and pay the remaining Nu. 45,000/- within 2 months.
Kinley and Tenzin executed an agreement on the above conditions of payment of gambling debt, which was witnessed.
Tenzin refused to honour the agreement after the expiry of two months and pay the remaining money to Kinley.
Tenzin came to your office seeking legal advice and representation.
Subsequently, Kinley too came to you for legal counsel.

5. What is your liability as a lawyer for failure to report an offence under the Penal Code? (5 marks)', '1. The offence of failure to report a crime (section 430, Penal Code of Bhutan 2004) applies to a person who witnesses the commission of a crime and fails to notify the lawful authority. I did not witness the card game of 15 June 2018; I learnt about it only when Tenzin and Kinley came to my office for legal advice. The element of ''witnessing'' is therefore missing.
2. What I learnt, I learnt in professional confidence. Communications between a client and his Jabmi for the purpose of legal advice are privileged (lawyer-client privilege under the Evidence Act of Bhutan 2005) and a lawyer has a professional duty of confidentiality under the rules of conduct for Jabmis. A lawyer cannot be compelled, and is not allowed, to disclose such communications without the client''s consent. This protects the right to counsel: clients must be able to speak freely. So I have no liability for failing to report the past gambling offence.
3. Limits: the privilege does not protect communications made to obtain help in committing a future crime or fraud, and my duty to the court means I must not assist an unlawful purpose. I must therefore refuse to file a suit or take any step to enforce the gambling debt, and must not mislead any court. If I acted on Kinley''s instructions to collect the debt, I could expose myself to disciplinary action and possibly criminal liability.', null, '[{"point": "Section 430 applies to a person who witnesses the commission of a crime - the lawyer did not witness the card game; he learnt of it from clients (2)", "marks": 2}, {"point": "Lawyer-client privilege and confidentiality (Evidence Act of Bhutan 2005; Jabmi professional rules): communications made to a lawyer for legal advice cannot be disclosed without the client''s consent; the lawyer cannot be compelled to report a past offence - so no liability (2)", "marks": 2}, {"point": "Limits: privilege does not cover advice sought to commit a future crime or fraud; the lawyer must not help to enforce the illegal debt or mislead the court (duty to the court) (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan-specific law written by Claude from web sources (Penal Code sections 393-395 and 430-431 as reported in Bhutanese news). An expert should confirm the sentencing range for a petty misdemeanour, fine in lieu of imprisonment, how section 430 applies to a co-offender, the Contract Act 2013 provisions on unlawful agreements and the Evidence Act 2005/ Bar Council rules on privilege and conflict of interest."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Law", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-law2018-case1', 5, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'C1Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C1Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
Ugyen has been married to Wangmo for 15 years. Neither of them had received any inheritance nor had they accrued any property before they were married. Since their marriage, they had started and maintained a very successful family business. However, they also have an outstanding loan of Nu. 1,000,000/- against the business.
They have two children, Kinga, aged 7 and Penjor aged 13.
Ugyen had subsequently left Wangmo for Zangmo, and had told Wangmo he would like to get a divorce. Wangmo thinks it''s better to agree to the divorce as she feels she cannot trust Ugyen again anyway.
You are Wangmo''s lawyer. Advise her on the following issues under Bhutanese law:

1. Compensation(s) she is entitled to. (10 marks)', 'Advice to Wangmo on compensation:
1. Compensation for the extramarital relationship: the Marriage Act of Bhutan 1980, as amended in 1996 and 2009, treats an extramarital relationship by a married person as a ground for divorce and for compensation. As the aggrieved spouse, you may claim compensation from Ugyen for his relationship with Zangmo and, if Zangmo knew that Ugyen was married, from Zangmo as well. The amount is fixed by the court under the Act. You will need evidence of the relationship (for example that Ugyen left you to live with Zangmo, witnesses, messages).
2. Compensation on divorce (alimony): Ugyen is the spouse at fault - he left you for another woman and is the one who wants the divorce. You may therefore claim compensation from him as part of the divorce. The court decides the amount, considering the long marriage of 15 years, your contribution to the family and the business, Ugyen''s income and assets, and your needs after the divorce.
3. Your other entitlements (advised separately): an equal share of the joint property including the business, custody of the children, and child support from Ugyen.
4. Procedure: as you both agree to the divorce, it can be by mutual consent, but it must be granted by the court (the Dzongkhag/ Dungkhag Court), which can also refer the parties to mediation. Do not sign a quick private settlement that gives up these claims; ask the court to record the compensation, property division, custody and maintenance in its judgment so that they can be enforced.', null, '[{"point": "Compensation for the extramarital relationship: under the Marriage Act of Bhutan 1980 (amended 1996, 2009) the aggrieved spouse may claim compensation from the erring spouse and from the third party (Zangmo, if she knew Ugyen was married); amount fixed by the court; evidence of the relationship needed (4)", "marks": 4}, {"point": "Divorce compensation/ alimony: Ugyen is the spouse at fault who left the marriage and seeks the divorce - Wangmo may claim compensation from him on divorce, fixed by the court considering the 15-year marriage, his means and her needs (3)", "marks": 3}, {"point": "Other entitlements and procedure: equal share of the joint property, child custody and child support (separately); divorce by mutual consent through the court or court-annexed mediation; she should not waive claims in a hurried settlement; keep evidence (3)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan-specific family law written by Claude from secondary sources: an expert should confirm the Marriage Act 1980 (amended 1996, 2009) rules on adultery and divorce compensation, the custody age (below nine years with the mother), the child-support share (commonly cited 20 per cent of income until 18) and the division of joint property and debts. A new Marriage Bill was debated in 2026; the answer follows the law in force at the time of the exam."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Law", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-law2018-case2', 1, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
Ugyen has been married to Wangmo for 15 years. Neither of them had received any inheritance nor had they accrued any property before they were married. Since their marriage, they had started and maintained a very successful family business. However, they also have an outstanding loan of Nu. 1,000,000/- against the business.
They have two children, Kinga, aged 7 and Penjor aged 13.
Ugyen had subsequently left Wangmo for Zangmo, and had told Wangmo he would like to get a divorce. Wangmo thinks it''s better to agree to the divorce as she feels she cannot trust Ugyen again anyway.
You are Wangmo''s lawyer. Advise her on the following issues under Bhutanese law:

2. Custody over the children and Child maintenance. (10 marks)', 'Advice to Wangmo on custody and maintenance:
1. Custody of Kinga (7 years): under the Marriage Act, custody of a child below nine years is normally given to the mother, unless she is found unfit (for example because of neglect or abuse). Kinga will therefore stay with you.
2. Custody of Penjor (13 years): for a child aged nine or above, the court decides custody, giving considerable weight to the child''s own wishes and to his welfare. The overriding test, in the Child Care and Protection Act of Bhutan 2011 and the Convention on the Rights of the Child (Article 3), is the best interests of the child - his schooling, stability, emotional ties and keeping the two brothers together. If Penjor wishes to live with you and you can care for him, you have a strong case for custody of both children.
3. Rights of the other parent: Ugyen remains the children''s father; the court will normally give him reasonable visiting rights unless that harms the children, and both parents remain responsible for their upbringing. Custody orders can be varied later if circumstances change.
4. Child maintenance: the parent who does not have custody must pay maintenance for each child. Under the Marriage Act this is fixed by the court as a share of the paying parent''s income (commonly cited as 20 per cent of his income) and continues until the child reaches 18 years. It is for the child''s food, clothing, education and health care. Ask the court to fix the amount in the divorce judgment; if Ugyen does not pay, you can apply to the court to enforce it, for example by deduction from his salary or attachment of his property.', null, '[{"point": "Custody: under the Marriage Act a child below nine years normally stays with the mother unless she is unfit - Kinga (7) with Wangmo; for a child of nine or above (Penjor, 13) the court decides, giving weight to the child''s own wishes; best interests of the child are paramount (Child Care and Protection Act 2011; CRC Article 3) (4)", "marks": 4}, {"point": "Rights of the other parent: visitation/ access for Ugyen, both parents keep responsibility; keeping siblings together; custody can be reviewed if circumstances change (2)", "marks": 2}, {"point": "Maintenance: the parent without custody (Ugyen) must pay child support - fixed by the court as a share of his income (commonly cited 20 per cent of income) for each child until the child reaches 18; covers food, education, health; recoverable by court order/ salary deduction (4)", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan-specific family law written by Claude from secondary sources: an expert should confirm the Marriage Act 1980 (amended 1996, 2009) rules on adultery and divorce compensation, the custody age (below nine years with the mother), the child-support share (commonly cited 20 per cent of income until 18) and the division of joint property and debts. A new Marriage Bill was debated in 2026; the answer follows the law in force at the time of the exam."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Law", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-law2018-case2', 2, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
Ugyen has been married to Wangmo for 15 years. Neither of them had received any inheritance nor had they accrued any property before they were married. Since their marriage, they had started and maintained a very successful family business. However, they also have an outstanding loan of Nu. 1,000,000/- against the business.
They have two children, Kinga, aged 7 and Penjor aged 13.
Ugyen had subsequently left Wangmo for Zangmo, and had told Wangmo he would like to get a divorce. Wangmo thinks it''s better to agree to the divorce as she feels she cannot trust Ugyen again anyway.
You are Wangmo''s lawyer. Advise her on the following issues under Bhutanese law:

3. Entitlement of the share in the family business. (5 marks)', 'Neither you nor Ugyen had any property or inheritance before the marriage, and the family business was started and built up during the 15-year marriage through your joint effort. It is therefore joint (marital) property, whoever''s name it is registered in. Under the Marriage Act, property acquired jointly during the marriage is divided equally between the spouses on divorce. You are entitled to one half of the business - in practice, half of its net value after the outstanding business loan is taken into account.
The division can be made by (1) valuing the business and selling it and dividing the proceeds, (2) one spouse buying out the other''s half (for example you keep the business, which also supports the children, and pay Ugyen for his share, or the reverse), or (3) continuing as co-owners under a written agreement. The arrangement should be recorded in the court''s divorce judgment. Until then, Ugyen cannot sell the business or transfer your share to Zangmo; if he tries, you can ask the court for an order to preserve the property.', null, '[{"point": "Neither spouse had property or inheritance before marriage; the business was started and run during the marriage by joint effort - it is joint (marital) property regardless of whose name it is in (2)", "marks": 2}, {"point": "On divorce joint property is divided equally between the spouses under the Marriage Act - Wangmo entitled to one half of the net value of the business (after the business loan) (2)", "marks": 2}, {"point": "How: valuation; sale and split, buy-out of one spouse''s half, or continued co-ownership; court order/ agreement recorded; Ugyen cannot transfer her share to Zangmo (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan-specific family law written by Claude from secondary sources: an expert should confirm the Marriage Act 1980 (amended 1996, 2009) rules on adultery and divorce compensation, the custody age (below nine years with the mother), the child-support share (commonly cited 20 per cent of income until 18) and the division of joint property and debts. A new Marriage Bill was debated in 2026; the answer follows the law in force at the time of the exam."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Law", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-law2018-case2', 3, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
Ugyen has been married to Wangmo for 15 years. Neither of them had received any inheritance nor had they accrued any property before they were married. Since their marriage, they had started and maintained a very successful family business. However, they also have an outstanding loan of Nu. 1,000,000/- against the business.
They have two children, Kinga, aged 7 and Penjor aged 13.
Ugyen had subsequently left Wangmo for Zangmo, and had told Wangmo he would like to get a divorce. Wangmo thinks it''s better to agree to the divorce as she feels she cannot trust Ugyen again anyway.
You are Wangmo''s lawyer. Advise her on the following issues under Bhutanese law:

4. Liabilities with regard to the outstanding loan. (5 marks)', '1. Between you and Ugyen: the loan of Nu. 1,000,000 was taken for the family business during the marriage, so it is a joint liability. Just as the joint property is divided equally, joint debts are shared equally: each of you is responsible for half (Nu. 500,000), or the loan is paid from the business assets before the net value is divided.
2. Towards the bank: the divorce does not change the loan contract. Whoever signed the loan as borrower, co-borrower or guarantor remains liable to the bank for the whole amount until it is repaid, and any property mortgaged as security can still be sold by the bank. If you signed the loan, the bank can recover from you even if the court orders Ugyen to pay his share.
3. Advice: check the loan documents to see whose names appear. Ask the court to state clearly in the divorce judgment how the loan will be repaid - for example, the spouse who keeps the business takes over the whole loan and indemnifies the other. Then inform the bank and, if possible, have the loan refinanced in that spouse''s name so that you are released from it.', null, '[{"point": "The Nu. 1,000,000 loan was taken for the joint business during the marriage - a joint liability, shared equally like the assets (Nu. 500,000 each) or paid from the business before division (2)", "marks": 2}, {"point": "Towards the bank: the loan contract is not changed by the divorce - the borrowers, co-borrowers and guarantors named in it (and any mortgaged property) remain liable to the bank in full until repaid or refinanced (2)", "marks": 2}, {"point": "Advice: settle in the divorce judgment who repays (e.g. whoever keeps the business takes over the loan with an indemnity), inform the bank, get a release/ refinance; check the loan papers (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan-specific family law written by Claude from secondary sources: an expert should confirm the Marriage Act 1980 (amended 1996, 2009) rules on adultery and divorce compensation, the custody age (below nine years with the mother), the child-support share (commonly cited 20 per cent of income until 18) and the division of joint property and debts. A new Marriage Bill was debated in 2026; the answer follows the law in force at the time of the exam."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Law", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-law2018-case2', 4, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Convention Establishing the World Intellectual Property Organization (1967) was signed at:', null, 'The WIPO Convention was signed at Stockholm on 14 July 1967 and entered into force in 1970; WIPO''s headquarters are in Geneva.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Stockholm', true, 1), ('B', 'Berne', false, 2), ('C', 'Paris', false, 3), ('D', 'Geneva', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Group of 77 at the United Nations is:', null, 'The G77 was founded in 1964 by 77 developing countries (now about 134 members) to articulate and promote their collective economic interests in the UN system.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A regional group of European States', false, 1), ('B', 'A coalition of developing countries that promotes their collective economic interests and joint negotiating capacity', true, 2), ('C', 'The group of the world''s largest industrialised economies', false, 3), ('D', 'The permanent and non-permanent members of the Security Council', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which treaty deals specifically with discrimination on the ground of race?', null, 'ICERD, adopted by the General Assembly in December 1965, is the core treaty on racial discrimination; CEDAW covers women and the CRPD disability.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Convention relating to the Status of Refugees (1951)', false, 1), ('B', 'International Convention on the Elimination of All Forms of Racial Discrimination (1965)', true, 2), ('C', 'Convention on the Rights of Persons with Disabilities (2006)', false, 3), ('D', 'Convention on the Elimination of All Forms of Discrimination against Women (1979)', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Under Article 3 of the Vienna Convention on Diplomatic Relations (1961), which of the following is a function of a diplomatic mission?', null, 'Article 3 lists representing the sending State, protecting its interests and nationals, negotiating with the receiving State''s government, reporting on conditions there and promoting friendly relations.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Representing the sending State in the receiving State', true, 1), ('B', 'Collecting taxes from nationals of the receiving State', false, 2), ('C', 'Commanding the armed forces of the receiving State', false, 3), ('D', 'Deciding cases in the courts of the receiving State', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The main purpose of the World Intellectual Property Organization (WIPO), a specialised agency of the United Nations, is to:', null, 'Article 3 of the WIPO Convention: to promote the protection of intellectual property throughout the world through cooperation among States, and to ensure administrative cooperation among the IP Unions. There is no single worldwide patent.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Settle trade disputes between States', false, 1), ('B', 'Grant a single worldwide patent valid in every country', false, 2), ('C', 'Regulate international telecommunications', false, 3), ('D', 'Promote the protection of intellectual property throughout the world', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Paris Convention (1883), administered by WIPO, protects:', null, 'The Paris Convention for the Protection of Industrial Property covers patents, marks, industrial designs, utility models, trade names, geographical indications and unfair competition; literary and artistic works fall under the Berne Convention (1886).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'N6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Industrial property such as patents, trademarks and industrial designs', true, 1), ('B', 'Performers and producers of phonograms', false, 2), ('C', 'Literary and artistic works', false, 3), ('D', 'New varieties of plants', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which WTO body settles trade disputes between members and adopts panel and Appellate Body reports?', null, 'Under the Dispute Settlement Understanding, the General Council meeting as the Dispute Settlement Body establishes panels, adopts reports and authorises retaliation.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'N7', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The International Court of Justice', false, 1), ('B', 'The UN Security Council', false, 2), ('C', 'The Trade Policy Review Body', false, 3), ('D', 'The Dispute Settlement Body', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Magna Carta was sealed by King John of England in:', null, 'The Magna Carta (1215) limited royal power, e.g. no taxes (scutage or aid) without the common counsel of the realm and no imprisonment except by lawful judgment or the law of the land.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'N8', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1689', false, 1), ('B', '1215', true, 2), ('C', '1066', false, 3), ('D', '1776', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The maxim nemo iudex in causa sua means:', null, 'Nemo iudex in causa sua (rule against bias) and audi alteram partem (hear the other side) are the two rules of natural justice; pacta sunt servanda means agreements must be kept and nullum crimen sine lege no crime without law.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'law'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Law): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'law'), null)
  returning id
)
insert into me_q select 'N9', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Agreements must be kept', false, 1), ('B', 'There is no crime without a law', false, 2), ('C', 'Hear the other side', false, 3), ('D', 'No one should be a judge in his own cause', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N9';
commit;

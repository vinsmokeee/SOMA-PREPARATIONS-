-- ME Paper III (Technical, Fishery Science): BCSE 2011, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'fishery-science', 'Fishery Science' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'fishery') is null then raise exception 'unknown specialisation fishery'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Aquaculture is a three thousand year old practice started by the:', null, 'Fish culture is recorded in ancient Egypt (tilapia in ponds) and China, where common carp culture dates back about 3,000 years (Fan Li''s treatise).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Fishery Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Harrapan', false, 1), ('B', 'Minoan', false, 2), ('C', 'Mesopotamian', false, 3), ('D', 'Egyptian and the Chinese', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Fish that migrate within freshwater system are called:', null, 'Potamodromous fish migrate wholly within fresh water (e.g. mahseer, snow trout); anadromous and catadromous fish move between sea and fresh water.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Fishery Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Potamodromous', true, 1), ('B', 'Oceanodromous', false, 2), ('C', 'Anadromous', false, 3), ('D', 'Catadromous', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Vertical migrations undertaken by organisms living in the pelagic zone in 24 hour cycle in response to ecological gradients are called:', null, 'Diel vertical migration: plankton and fish move up at night and down by day over a 24-hour cycle, in response to light, food and predators.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Fishery Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Photic Migrations', false, 1), ('B', 'Diel Migrations', true, 2), ('C', 'Pelagic Migrations', false, 3), ('D', 'Daily Migrations', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Practice in which the by-products (wastes) from one species are recycled to become inputs (fertilizers, food) for another is called:', null, 'In integrated multi-trophic aquaculture the wastes of fed species become food or fertiliser for extractive species (filter feeders, detritivores, plants).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Fishery Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Mariculture', false, 1), ('B', 'Polyculture', false, 2), ('C', 'Integrated Multi Trophic Aquaculture', true, 3), ('D', 'Carp Culture', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Growth of shrimp farming most importantly has led to:', null, 'Clearing coastal mangroves for shrimp ponds has been the most serious environmental effect of shrimp farming in Asia and Latin America.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Fishery Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Decrease in fin-fish farming', false, 1), ('B', 'Decrease in available freshwater', false, 2), ('C', 'Destruction of farmlands', false, 3), ('D', 'Destruction of mangrove forest', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Brood fish must be tranquilized before transport to:', null, 'Tranquilising (light sedation) calms brood fish so they do not struggle and injure themselves (and lowers oxygen use) during handling and transport.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Fishery Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Prevent water spillage', false, 1), ('B', 'Prevent injury', true, 2), ('C', 'Keep them fresh', false, 3), ('D', 'Reduce food consumption', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A water body can be classified into different zones depending on the depth. In the figure below, Zone A represents:', null, 'Zone A is the surface layer down to 200 m: the sunlit epipelagic zone; B (200-1000 m) is mesopelagic, C (1000-3000 m) bathypelagic, D abyssopelagic.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Fishery Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), '/papers/me/tech3-fish-2011-depth-zones.png')
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Bathypelagic Zone', false, 1), ('B', 'Epipelagic Zone', true, 2), ('C', 'Mesopelagic Zone', false, 3), ('D', 'Abyssopelagic Zone', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Maximum fish species occur in the:', null, 'The epipelagic (sunlit) zone has photosynthesis and the highest productivity, so most fish species live there.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Fishery Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Epipelagic Zone', true, 1), ('B', 'Mesopelagic Zone', false, 2), ('C', 'Abyssopelagic Zone', false, 3), ('D', 'Aphotic Zone', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which chemical is not used as anesthetics in fish?', null, 'Formalin is a disinfectant and parasite treatment, not an anaesthetic; MS-222, benzocaine and clove oil are fish anaesthetics.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Fishery Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Formalin', true, 1), ('B', 'MS-222 or Tricaine Methanosulfonate', false, 2), ('C', 'Benzocaine', false, 3), ('D', 'Clove Oil', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is a non-chemical method to induce anesthesia in fish?', null, 'Hypothermia (cooling the water) slows metabolism and sedates fish without chemicals; it is used in transport.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Fishery Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Reduced feeding', false, 1), ('B', 'Bleeding', false, 2), ('C', 'Heating', false, 3), ('D', 'Hypothermia', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which is the only approved anesthetic with zero withdrawal time for transport of "food fish" by the United States Food and Drug Administration?', null, 'Carbon dioxide is allowed by the US FDA as a low regulatory priority anaesthetic with no withdrawal time; MS-222 needs a 21-day withdrawal and clove oil/ 2-phenoxyethanol are not approved for food fish.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Fishery Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Clove Oil', false, 1), ('B', 'Carbon dioxide', true, 2), ('C', 'MS-222', false, 3), ('D', '2-Phenoxyethanol', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is the causative agent for Bacterial Gill Disease (BGD) in fish?', null, 'Bacterial gill disease is caused mainly by Flavobacterium branchiophilum, usually in crowded hatchery fish with poor water quality.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Fishery Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Gyrodactylus', false, 1), ('B', 'Trichodina', false, 2), ('C', 'Aeromonas salmonicida', false, 3), ('D', 'Flavobacterium branchiophilum', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Fin Rot and Furunculosis in fish is caused by:', null, 'Aeromonas salmonicida causes furunculosis in salmonids and is a cause of fin rot/ erosion; the other options are parasites or a water mould.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Fishery Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Chilodonella', false, 1), ('B', 'Aeromonas salmonicida', true, 2), ('C', 'Ichtyobodo', false, 3), ('D', 'Saprolegnia', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The purpose of specially made grass mats or kakabans is to:', null, 'Kakabans (mats of grass, palm fibre or weed) give adhesive common carp eggs a surface to stick to during spawning.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Fishery Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Dry fish during processing', false, 1), ('B', 'Lay fish food for drying', false, 2), ('C', 'Provide resting spots for fish', false, 3), ('D', 'Enable fish to deposit their eggs', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Dubisch ponds are special:', null, 'The Dubisch pond is a small, shallow, grass-bottomed pond in which common carp brood fish are allowed to spawn naturally.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Fishery Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Nursing ponds for wonded or sick ponds', false, 1), ('B', 'Rearing ponds for fingerlings', false, 2), ('C', 'Rearing ponds for broodstock', false, 3), ('D', 'Spawning ponds', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The scientific name for Grass Carp is:', null, 'Grass carp is Ctenopharyngodon idella; H. molitrix is silver carp, A. nobilis bighead carp and C. carpio common carp.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Fishery Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Aristichthys nobilis', false, 1), ('B', 'Cyprinus carpio', false, 2), ('C', 'Ctenopharyngodon idella', true, 3), ('D', 'Hypophthalmichthys molitrix', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which one of the following does not fall under Chinese Major Carps or Indian Major Carps ?', null, 'Catla and rohu are Indian major carps and bighead (A. nobilis) a Chinese major carp; common carp is neither (it is an exotic carp of European/ Asian origin, often grouped with the Chinese carps in composite culture).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Fishery Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Cyprinus carpio', true, 1), ('B', 'Aristichthys nobilis', false, 2), ('C', 'Catla catla', false, 3), ('D', 'Labeo rohita', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The biggest potential impact facing Bhutan''s river are:', null, 'Bhutan''s rivers are steep and largely free of industry; dams for hydropower, which block migration and change flows, are seen as the greatest potential impact.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "flag", "issues": ["Uncertain: a fact in this answer could not be confirmed from a reliable source; the subject expert must check it before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Fishery Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Water extraction for irrigation', false, 1), ('B', 'Hydropower dams', true, 2), ('C', 'Industrial pollution', false, 3), ('D', 'Sewage effluents', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is not a national or international quality standard for fishery products:', null, 'HACCP is a food-safety management system (a preventive approach), not a product quality standard; Codex, US FDA and BIS set product standards.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Fishery Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Hazard Analysis Critical Control Points (HACCP)', true, 1), ('B', 'Codex Standards', false, 2), ('C', 'Bureau of Indian Standards', false, 3), ('D', 'US FDA Standards', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Growth Rate Potential in fish is determined by:', null, 'The growth rate potential (maximum possible growth) is set by the fish''s genetic makeup; the environment and feed decide how much of it is reached.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Fishery Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Oxygen availability', false, 1), ('B', 'Feed quantity', false, 2), ('C', 'Genetic makeup', true, 3), ('D', 'Feed Quality', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Increased feed in an aquaculture system does not lead to:', null, 'More feed adds uneaten feed and faeces, so suspended solids increase (not decrease), along with ammonia, nitrate and lower oxygen.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Fishery Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Decrease dissolved oxygen', false, 1), ('B', 'Increased ammonia', false, 2), ('C', 'Decreased suspended solids', true, 3), ('D', 'Increased nitrate', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '"Piping" is the term used when fish is observed at the surface of the water, gulping freshwater and running it through the gills. This is an indication of:', null, 'Piping (gulping at the surface) shows oxygen shortage, typical of eutrophic ponds with heavy algae, especially at dawn or after an algal die-off.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Fishery Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Exploring the water for food', false, 1), ('B', 'Eutrophic water conditions', true, 2), ('C', 'Osmoregulation activity among fish', false, 3), ('D', 'Affinity of fish towards light', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is not considered a part of aquaculture production system?', null, 'Capture fisheries harvest wild stocks; aquaculture is the farming of aquatic organisms (fish, shrimp, ornamental fish, seaweeds).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Fishery Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Aquatic plants like sea weed', false, 1), ('B', 'Ornamental fishes', false, 2), ('C', 'Fish farms', false, 3), ('D', 'Capture fisheries', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Define the following terms:
(i) Aquaculture
(ii) Limnology
(iii) Capture Fisheries
(iv) Recreational Fisheries', '(i) Aquaculture is the farming of aquatic organisms such as fish, crustaceans, molluscs and aquatic plants, involving some human intervention in the rearing process to increase production (stocking, feeding, fertilising, protection from predators), together with individual or corporate ownership of the stock being cultivated (FAO). Example: carp culture in ponds, trout in raceways. (ii) Limnology is the scientific study of inland waters - lakes, ponds, reservoirs, rivers, streams and wetlands - covering their physical (light, temperature, currents), chemical (oxygen, nutrients, pH) and biological (plankton, plants, fish) features and how these interact. (iii) Capture fisheries are the harvesting of wild fish and other aquatic animals from natural waters such as seas, rivers, lakes and reservoirs, using gears such as nets, traps and hooks, where the stock is not owned or reared by the fisher. (iv) Recreational fisheries are fishing activities carried out mainly for sport, leisure or pleasure rather than for food or income, usually by angling with rod and line, often under a licence or permit and sometimes as catch-and-release; in Bhutan, angling is allowed only with a fishing permit in permitted waters.', null, '[{"point": "Aquaculture: farming of aquatic organisms (fish, molluscs, crustaceans, plants) with intervention in rearing (stocking, feeding, protection) and ownership of the stock", "marks": 1.25}, {"point": "Limnology: the study of inland waters (lakes, ponds, rivers, wetlands) - their physical, chemical and biological features", "marks": 1.25}, {"point": "Capture fisheries: harvesting of wild fish and other aquatic animals from natural waters (rivers, lakes, sea) that are not owned/ reared", "marks": 1.25}, {"point": "Recreational fisheries: fishing for sport or pleasure, not mainly for food or sale (angling, catch-and-release, permits)", "marks": 1.25}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Fishery Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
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
  values ('ME', 'short_answer', 'Write a short note on fishing gears. (5 marks)', 'Fishing gears are the tools and devices used to catch fish and other aquatic animals. The choice of gear depends on the target species, its size and behaviour, the water body (river, lake, sea), depth and current, and the season. Gears are grouped as active gears, which are moved to chase or enclose the fish - seine nets (beach and purse seines), trawls, dredges, cast nets (falling gear), scoop and lift nets, and electrofishing gear - and passive gears, which stay in place while the fish come to them - gill nets and trammel nets (fish are gilled or entangled), traps, pots and fyke nets, and hooks and lines (hand lines, long lines, rod and line). In Bhutan''s rivers, cast nets, gill nets, traps and rod and line are the common gears, and angling is the main legal method under a permit. Good gear management uses suitable mesh and hook sizes so that young fish escape (selectivity), reduces bycatch and habitat damage, and bans destructive methods such as poisoning, explosives and electrocution by untrained people, in line with the FAO Code of Conduct for Responsible Fisheries.', null, '[{"point": "Definition: tools/ devices used to catch fish; choice depends on target species, habitat and season", "marks": 1}, {"point": "Classification: active (seines, trawls, cast nets, dredges) vs passive (gill nets, trammel nets, traps, hooks and lines)", "marks": 1.5}, {"point": "Main types with how they catch: entangling/ gilling nets, surrounding nets, dragged gear, falling gear, traps, hooks and lines, electrofishing", "marks": 1.5}, {"point": "Selectivity (mesh size), bycatch and responsible use; destructive methods (poison, explosives) banned", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Fishery Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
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
  values ('ME', 'short_answer', 'Write a short note on liming of fish ponds. (5 marks)', 'Liming is the application of calcium-containing compounds to pond soil and water. Many pond soils, especially in high-rainfall areas, are acidic, and acidic water with low alkalinity is unproductive. Purposes and benefits: lime neutralises acidity and raises pH to the desirable range of about 7-8; it raises total alkalinity and hardness (ideally above 20 mg/L as CaCO3), which buffers daily pH swings; it makes phosphorus from fertilisers available, so plankton production and fish yield increase; it speeds up decomposition of organic matter in the mud; and quicklime kills parasites, disease organisms and unwanted fish when applied to a dry or drained pond. Materials: agricultural limestone (calcium carbonate) or dolomite is safest for regular use; quicklime (calcium oxide) and slaked lime (calcium hydroxide) act quickly and disinfect but can raise pH sharply, so they are used carefully and not with fish present in large doses. Method: lime is spread evenly over the dry pond bottom before filling, or mixed into a slurry and spread over the water surface; the dose depends on soil pH, typically a few hundred to over a thousand kg per hectare for acidic soils, followed by smaller maintenance doses. Lime and fertilisers are applied about a week apart, because lime added together with ammonium fertilisers or manure causes nitrogen loss.', null, '[{"point": "Purpose: corrects soil and water acidity (raises pH to about 7-8), raises total alkalinity/ hardness above about 20 mg/L", "marks": 1.5}, {"point": "Benefits: better effect of fertilisers (releases phosphorus), more plankton/ productivity, buffers pH swings, disinfects pond bottom, speeds decomposition of organic matter", "marks": 1.5}, {"point": "Materials: agricultural limestone (CaCO3), dolomite, quicklime (CaO), slaked lime (Ca(OH)2); quicklime for disinfection", "marks": 1}, {"point": "Method and dose: spread on dry bottom before filling (about 200-1000 kg/ha depending on soil pH) or as slurry over water; apply before fertilisers, not together", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Fishery Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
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
  values ('ME', 'short_answer', 'Write a short note on thermal stratification in a water body. (5 marks)', 'Thermal stratification is the layering of a lake, reservoir or deep pond into zones of different temperature, caused by the fact that warm water is lighter (less dense) than cold water (water is densest at about 4 °C). In summer the sun heats the surface, forming three layers: the epilimnion, a warm upper layer mixed by wind, with light, photosynthesis and plenty of oxygen; the metalimnion with the thermocline, where temperature falls quickly with depth (about 1 °C or more per metre) and which acts as a barrier to mixing; and the hypolimnion, the cold, dark bottom layer where decomposition uses up oxygen and gases such as hydrogen sulphide, ammonia and methane can build up. In autumn the surface cools, the density difference disappears and wind mixes the whole lake (overturn); in cold-climate lakes ice cover in winter gives inverse stratification (colder water above), followed by a spring overturn. Lakes are thus monomictic, dimictic or polymictic depending on how often they mix. Importance for fisheries: fish are squeezed into the oxygenated upper layer in summer, nutrients are locked in the bottom water, and a sudden overturn can bring oxygen-poor, toxic water to the surface and cause fish kills. In fish ponds, aeration, mixing and avoiding excessive depth and organic load reduce these problems.', null, '[{"point": "Definition: layering of a lake/ deep pond by temperature (density), as warm water is lighter", "marks": 1}, {"point": "Layers: epilimnion (warm, mixed, oxygen-rich), metalimnion/ thermocline (rapid fall in temperature, about 1 °C per metre or more), hypolimnion (cold, dark, often oxygen-poor)", "marks": 2}, {"point": "Seasonal cycle: summer stratification, autumn/ spring overturn (mixing), winter inverse stratification in cold lakes; monomictic/ dimictic lakes", "marks": 1}, {"point": "Importance: oxygen depletion and toxic gases (H2S, ammonia) in the hypolimnion, nutrient trapping, fish kills at overturn; aeration/ mixing in ponds", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Fishery Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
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
  values ('ME', 'passage', 'CASE 1:
You are conducting a sampling to estimate fish population in a farmers'' pond to suggest management improvements to the farmer. The sampling time was set at 2 hours with 10 cast net throws per hour. During the first sampling, you caught, marked and released 196 fish. A second sampling using the same technique was conducted after a week and resulted in catching 81 fish among which 9 were observed with marks.
Formula: N = (M + 1)(C + 1) / (R + 1)
N = population estimate in numbers of fish;
M = number of fish caught, marked and released in first sample;
C = total number of fish caught in second sample (unmarked + recaptures);
R = number of recaptures in second sample (of the fish marked and released in first sample).
The Poisson distribution table is shown in the figure.

(i) What is the catch per unit effort (CPUE) for first sampling and second sampling? (7 marks)
(ii) Using the given formula calculate the population of fish in the pond. (7 marks) (14 marks)', '(i) Fishing effort in each sampling = 2 hours × 10 cast net throws per hour = 20 throws. CPUE = catch ÷ effort. First sampling: 196 fish ÷ 20 throws = 9.8 fish per throw (or 196 ÷ 2 = 98 fish per hour). Second sampling: 81 ÷ 20 = 4.05 fish per throw (40.5 fish per hour). CPUE is a relative index of abundance; the fall to less than half may reflect fish avoiding the net after the first capture, or changes in conditions, since 196 fish were returned to the pond.

(ii) Chapman (modified Petersen) estimate: M = 196 marked and released, C = 81 caught in the second sample, R = 9 recaptured with marks. N = (M + 1)(C + 1)/(R + 1) = (197 × 82)/(10) = 16,154/10 = 1,615.4, so the pond holds about 1,615 fish (assuming a closed population, no mark loss, and marked and unmarked fish equally catchable and well mixed).', null, '[{"point": "(i) Effort = 2 h × 10 throws/h = 20 cast net throws per sampling", "marks": 2}, {"point": "(i) First sampling CPUE = 196/20 = 9.8 fish per throw (98 fish per hour)", "marks": 2.5}, {"point": "(i) Second sampling CPUE = 81/20 = 4.05 fish per throw (40.5 fish per hour); lower CPUE shows fish became net-shy/ lower catchability", "marks": 2.5}, {"point": "(ii) M = 196, C = 81, R = 9 correctly identified", "marks": 2}, {"point": "(ii) N = (197 × 82)/(9 + 1) = 16,154/10 = 1,615 fish", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 14,
    1512, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Fishery Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-fish2011-case1', 1, null, null, (select id from public.specialisations where code = 'fishery'), '/papers/me/tech3-fish-2011-poisson-table.png')
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 8.5, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.5, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 1:
You are conducting a sampling to estimate fish population in a farmers'' pond to suggest management improvements to the farmer. The sampling time was set at 2 hours with 10 cast net throws per hour. During the first sampling, you caught, marked and released 196 fish. A second sampling using the same technique was conducted after a week and resulted in catching 81 fish among which 9 were observed with marks.
Formula: N = (M + 1)(C + 1) / (R + 1)
N = population estimate in numbers of fish;
M = number of fish caught, marked and released in first sample;
C = total number of fish caught in second sample (unmarked + recaptures);
R = number of recaptures in second sample (of the fish marked and released in first sample).
The Poisson distribution table is shown in the figure.

(iii) Using the formula above and Poisson distribution tables below, find the upper and lower limit of estimated fish in the pond. (8 marks)', 'With only 9 recaptures, 95% confidence limits are found from the Poisson table: for R = 9, lower = 4.0 and upper = 17.1. Substituting them for R in the formula: the larger value gives the lower population limit, N(lower) = (197 × 82)/(17.1 + 1) = 16,154/18.1 = 892 fish; the smaller value gives the upper population limit, N(upper) = 16,154/(4.0 + 1) = 16,154/5.0 = 3,231 fish. So the population is estimated at about 1,615 fish, with 95% limits of about 892 to 3,231 fish. The wide range shows that more recaptures (larger samples) would give a more precise estimate.', null, '[{"point": "For R = 9 the Poisson limits are lower 4.0 and upper 17.1", "marks": 3}, {"point": "Lower limit of N = 16,154/(17.1 + 1) = 16,154/18.1 ≈ 892 fish", "marks": 2.5}, {"point": "Upper limit of N = 16,154/(4.0 + 1) = 16,154/5.0 ≈ 3,231 fish; estimate 1,615 (892-3,231)", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Fishery Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-fish2011-case1', 2, null, null, (select id from public.specialisations where code = 'fishery'), '/papers/me/tech3-fish-2011-poisson-table.png')
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 1:
You are conducting a sampling to estimate fish population in a farmers'' pond to suggest management improvements to the farmer. The sampling time was set at 2 hours with 10 cast net throws per hour. During the first sampling, you caught, marked and released 196 fish. A second sampling using the same technique was conducted after a week and resulted in catching 81 fish among which 9 were observed with marks.
Formula: N = (M + 1)(C + 1) / (R + 1)
N = population estimate in numbers of fish;
M = number of fish caught, marked and released in first sample;
C = total number of fish caught in second sample (unmarked + recaptures);
R = number of recaptures in second sample (of the fish marked and released in first sample).
The Poisson distribution table is shown in the figure.

(iv) Calculate and suggest a daily feeding program to the farmer based on the following assumptions: (20 marks)
(a) The pond water temperature is 9.5⁰C.
(b) The average weight of each fish is 200 grams.
(c) Use the answer in (ii) as the number of fishes.
(d) Feeding Chart as below:
Feeding chart (all values are in percent of body weight to be fed each day; temperature in degrees Celsius):
Nos. of Fish/KG | 3-5 ºC | 5-7 ºC | 7-9 ºC | 9-10 ºC | 11-12 ºC
88 | 2.5 | 2.7 | 3 | 3.5 | 3.6
66 | 1.8 | 2.4 | 2.7 | 3.1 | 3.3
44 | 1.6 | 2 | 2.4 | 2.7 | 3
33 | 1.4 | 1.7 | 2.1 | 2.4 | 2.7
26 | 1.3 | 1.6 | 1.9 | 2 | 2
20 | 1.2 | 1.4 | 1.7 | 1.8 | 2.1
15 | 1.1 | 1.2 | 1.5 | 1.6 | 2
13 | 1 | 1.1 | 1.3 | 1.5 | 1.8
11 | 0.9 | 1 | 1.2 | 1.3 | 1.6
7 | 0.7 | 0.8 | 1 | 1.2 | 1.4
2 | 0.5 | 0.7 | 0.8 | 1 | 1.1
<2 | 0.4 | 0.5 | 0.7 | 0.8 | 0.9 (20 marks)', 'Step 1 - biomass: number of fish from (ii) = 1,615; average weight 200 g; total biomass = 1,615 × 0.2 kg = 323 kg.
Step 2 - size class: fish per kg = 1000 ÷ 200 = 5 fish/kg. This lies between the 7 and 2 fish/kg rows, nearer to 7, so the 7 fish/kg row is used.
Step 3 - feeding rate: water temperature 9.5 °C falls in the 9-10 °C column; for 7 fish/kg the chart gives 1.2% of body weight per day (the 2 fish/kg row gives 1.0%; interpolating for 5 fish/kg gives about 1.1%).
Step 4 - daily ration: 323 kg × 1.2/100 = 3.88 kg, about 3.9 kg of feed per day (about 3.6 kg if the interpolated 1.1% is used).
Step 5 - feeding programme for the farmer: give about 3.9 kg of good-quality pellets of a size suited to 200 g fish each day, divided into 3 meals of about 1.3 kg (morning, midday, afternoon), at the same times and places, spread over the water so all fish can feed. Watch the fish while feeding: stop when they lose interest and reduce the next ration if feed is left. Do not feed when fish are stressed, oxygen is low or the water turns much colder. Weigh a sample of fish every 2 weeks and recalculate the ration from the new biomass and temperature; keep records of feed used and growth to work out the feed conversion ratio.', null, '[{"point": "Total biomass = 1,615 × 200 g = 323,000 g = 323 kg", "marks": 4}, {"point": "Fish per kg = 1000/200 = 5; nearest chart row is 7 fish/kg (5 lies between 7 and 2, closer to 7)", "marks": 4}, {"point": "At 9.5 °C use the 9-10 °C column: 1.2% of body weight per day (1.0% for the 2 fish/kg row; interpolation about 1.1%)", "marks": 4}, {"point": "Daily feed = 323 kg × 1.2% ≈ 3.9 kg per day (about 3.6 kg if interpolated)", "marks": 4}, {"point": "Programme: split into 2-4 meals (e.g. 3 × 1.3 kg) at fixed times and places, right pellet size, observe and adjust, re-sample and recalculate every 2 weeks, reduce in cold/ low oxygen, keep records/ FCR", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Fishery Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-fish2011-case1', 3, null, null, (select id from public.specialisations where code = 'fishery'), '/papers/me/tech3-fish-2011-poisson-table.png')
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 1:
You are conducting a sampling to estimate fish population in a farmers'' pond to suggest management improvements to the farmer. The sampling time was set at 2 hours with 10 cast net throws per hour. During the first sampling, you caught, marked and released 196 fish. A second sampling using the same technique was conducted after a week and resulted in catching 81 fish among which 9 were observed with marks.
Formula: N = (M + 1)(C + 1) / (R + 1)
N = population estimate in numbers of fish;
M = number of fish caught, marked and released in first sample;
C = total number of fish caught in second sample (unmarked + recaptures);
R = number of recaptures in second sample (of the fish marked and released in first sample).
The Poisson distribution table is shown in the figure.

(v) What is the calculated earning if the farmer was to sell all the fish at 400 grams considering that the farm gate price of fish is Nu. 60 per KG: (8 marks)', 'Number of fish = 1,615. If all are sold at 400 g each, the harvest = 1,615 × 0.4 kg = 646 kg. At a farm gate price of Nu. 60 per kg the earning = 646 × 60 = Nu. 38,760. This is a gross figure that assumes 100% survival; mortality and costs of feed, seed and labour would lower the net income.', null, '[{"point": "Harvest weight = 1,615 fish × 0.4 kg = 646 kg", "marks": 4}, {"point": "Earning = 646 kg × Nu. 60 = Nu. 38,760 (gross, assuming all fish survive and are sold)", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Fishery Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-fish2011-case1', 4, null, null, (select id from public.specialisations where code = 'fishery'), '/papers/me/tech3-fish-2011-poisson-table.png')
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
(i) You are a fisheries officer promoting polyculture system of carp culture with stocking density of 4 fish per meter sq. in a rural area. A farmer has a land with water supply that can accommodate 20 x 30 meter pond.
Species | Percentage composition for Grass Carp as lead species | Expected growth in 6 months (grams)
Grass Carp | 35 | 1000
Common Carp | 25 | 800
Rohu | 10 | 250
Mirgal | 5 | 250
Silver Carp | 20 | 1000
Catla | 5 | 1000
(ii) You are asked to design a trout rearing facility with a rearing capacity of 30,000 KG of rainbow trout per harvest.
(iii) Carp culture is referred to as warm water fish culture and trout culture as cold water fish culture in Bhutan.

(i)(a) Calculate the number of fish of each species that is recommended to be stocked in the pond if grass carp was the lead species based on the given table. (10 marks)
(i)(b) If the input cost was negligible and carp fetches Nu. 150/KG in the market, what is the projected income of the farmer after six months? (5 marks) (15 marks)', '(a) Pond area = 20 m × 30 m = 600 m². At 4 fish per m², total stocking = 600 × 4 = 2,400 fish. With grass carp as the lead species: grass carp 35% = 0.35 × 2,400 = 840; common carp 25% = 600; rohu 10% = 240; mrigal 5% = 120; silver carp 20% = 480; catla 5% = 120. Check: 840 + 600 + 240 + 120 + 480 + 120 = 2,400.

(b) Expected harvest after 6 months (number × expected weight, assuming all fish survive): grass carp 840 × 1.0 kg = 840 kg; common carp 600 × 0.8 kg = 480 kg; rohu 240 × 0.25 kg = 60 kg; mrigal 120 × 0.25 kg = 30 kg; silver carp 480 × 1.0 kg = 480 kg; catla 120 × 1.0 kg = 120 kg. Total = 2,010 kg. With negligible input cost, projected income = 2,010 kg × Nu. 150 = Nu. 301,500. With realistic survival (for example 80%) it would be about 1,608 kg and Nu. 241,200.', null, '[{"point": "(a) Pond area = 20 × 30 = 600 m²; total fish = 600 × 4 = 2,400", "marks": 4}, {"point": "(a) Grass carp 35% = 840; common carp 25% = 600; rohu 10% = 240; mrigal 5% = 120; silver carp 20% = 480; catla 5% = 120 (total 2,400)", "marks": 6}, {"point": "(b) Production: grass carp 840 kg, common carp 480 kg, rohu 60 kg, mrigal 30 kg, silver carp 480 kg, catla 120 kg = 2,010 kg", "marks": 3}, {"point": "(b) Income = 2,010 × Nu. 150 = Nu. 301,500 (assuming full survival)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Fishery Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-fish2011-case2', 1, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
(i) You are a fisheries officer promoting polyculture system of carp culture with stocking density of 4 fish per meter sq. in a rural area. A farmer has a land with water supply that can accommodate 20 x 30 meter pond.
Species | Percentage composition for Grass Carp as lead species | Expected growth in 6 months (grams)
Grass Carp | 35 | 1000
Common Carp | 25 | 800
Rohu | 10 | 250
Mirgal | 5 | 250
Silver Carp | 20 | 1000
Catla | 5 | 1000
(ii) You are asked to design a trout rearing facility with a rearing capacity of 30,000 KG of rainbow trout per harvest.
(iii) Carp culture is referred to as warm water fish culture and trout culture as cold water fish culture in Bhutan.

(i)(c) What are the recommended management measures that you would instruct the farmer to perform for good growth of carp in his pond? (5 marks)', 'I would advise the farmer to: (1) prepare the pond well - drain and dry it, remove weeds, predatory and unwanted fish, repair dykes, apply lime according to soil pH and a basal dose of manure before filling; (2) stock healthy fingerlings of good size (above about 5-10 cm) at the recommended density and species ratio, acclimatising them slowly to the pond water; (3) keep up natural food by regular manuring or inorganic fertiliser, and give supplementary feed (rice bran and oil cake mixture or pellets at about 2-3% of body weight daily, fresh grass and weeds for grass carp) at fixed times and places; (4) maintain water quality - depth of about 1-1.5 m, a green water colour with Secchi transparency around 30-40 cm, no foul smells, adequate oxygen (watch for fish gulping at dawn), pH 7-8.5, and add or exchange water when needed; (5) protect fish health - net a sample monthly to check growth and disease, remove dead fish, avoid overfeeding and overloading with manure, control predators (birds, otters, snakes) and weeds, and harvest the bigger fish partially to reduce crowding; and (6) keep simple records of stocking, feeding and growth.', null, '[{"point": "Pond preparation: drying, removing predators/ weeds, liming, basal fertilisation before stocking", "marks": 1}, {"point": "Healthy, correctly sized fingerlings, stocked at the right density and acclimatised", "marks": 1}, {"point": "Regular fertilisation (manure/ inorganic) and supplementary feeding (rice bran + oil cake, grass for grass carp) at 2-3% body weight", "marks": 1}, {"point": "Water quality: depth 1-2 m, check colour/ transparency, oxygen, pH; water exchange; avoid overfeeding", "marks": 1}, {"point": "Health and protection: sample growth monthly, watch for disease, control predators/ weeds, partial harvesting, records", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Fishery Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-fish2011-case2', 2, null, null, (select id from public.specialisations where code = 'fishery'), null)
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
(i) You are a fisheries officer promoting polyculture system of carp culture with stocking density of 4 fish per meter sq. in a rural area. A farmer has a land with water supply that can accommodate 20 x 30 meter pond.
Species | Percentage composition for Grass Carp as lead species | Expected growth in 6 months (grams)
Grass Carp | 35 | 1000
Common Carp | 25 | 800
Rohu | 10 | 250
Mirgal | 5 | 250
Silver Carp | 20 | 1000
Catla | 5 | 1000
(ii) You are asked to design a trout rearing facility with a rearing capacity of 30,000 KG of rainbow trout per harvest.
(iii) Carp culture is referred to as warm water fish culture and trout culture as cold water fish culture in Bhutan.

(ii)(a) Calculate the minimum tank/raceway/pond size needed for the fish rearing facility. Assume that the standard depth of water for the facility is 1.5 meters deep and stocking density for trout is 20 KG/ cubic meter. (10 marks)', 'Water volume needed = harvest biomass ÷ stocking density = 30,000 kg ÷ 20 kg/m³ = 1,500 m³. With a water depth of 1.5 m, the minimum surface area = 1,500 ÷ 1.5 = 1,000 m². In practice this would be divided into several raceways for management and grading, for example 10 concrete raceways each about 33.4 m long × 3 m wide × 1.5 m deep (10 × 150.3 m³ ≈ 1,503 m³), or 8 raceways of about 42 m × 3 m, arranged in parallel and fed from a common header channel with screened inlets and outlets. A reliable flow of cold (10-18 °C), well-oxygenated water is essential, plus extra tanks for fry, grading and quarantine.', null, '[{"point": "Volume = 30,000 kg / 20 kg per m³ = 1,500 m³", "marks": 4}, {"point": "Area = 1,500 m³ / 1.5 m = 1,000 m²", "marks": 4}, {"point": "Practical arrangement: e.g. 10 raceways of 33.4 m × 3 m (or 8 of 42 m × 3 m), plus water supply/ flow requirement", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Fishery Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-fish2011-case2', 3, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
(i) You are a fisheries officer promoting polyculture system of carp culture with stocking density of 4 fish per meter sq. in a rural area. A farmer has a land with water supply that can accommodate 20 x 30 meter pond.
Species | Percentage composition for Grass Carp as lead species | Expected growth in 6 months (grams)
Grass Carp | 35 | 1000
Common Carp | 25 | 800
Rohu | 10 | 250
Mirgal | 5 | 250
Silver Carp | 20 | 1000
Catla | 5 | 1000
(ii) You are asked to design a trout rearing facility with a rearing capacity of 30,000 KG of rainbow trout per harvest.
(iii) Carp culture is referred to as warm water fish culture and trout culture as cold water fish culture in Bhutan.

(ii)(c) Briefly state the potential dangers to the environment on rearing rainbow trout in Bhutan. (8 marks)', 'Rainbow trout is an exotic species in Bhutan, so farming it carries environmental risks: (1) Escapes during floods, dyke failure or careless handling - trout are carnivorous and can prey on and compete with native fish such as snow trout and juvenile mahseer, and could establish wild populations that change river food webs. (2) Disease and parasites - imported eggs or fish may bring pathogens (for example whirling disease or viral diseases such as IHN) that spread to wild fish. (3) Pollution - effluent with uneaten feed and faeces adds nutrients, organic matter and suspended solids to small streams, lowering oxygen and causing algal growth downstream. (4) Chemicals and drugs - formalin, salt, disinfectants and antibiotics used in farms can harm aquatic life and promote resistance. (5) Water diversion - taking stream water for raceways reduces flow in the stream between intake and outlet. Mitigation includes environmental impact assessment and licensing, using certified disease-free (preferably sterile triploid) seed, screens and settling ponds, careful use of chemicals, and monitoring.', null, '[{"point": "Escapes: exotic predator competing with and preying on native fish (snow trout, mahseer fry), possible establishment", "marks": 2}, {"point": "Disease and parasite introduction to wild fish (e.g. whirling disease, IHN, imported eggs)", "marks": 2}, {"point": "Water pollution from farm effluent: uneaten feed and faeces - nutrients, solids, low oxygen downstream", "marks": 2}, {"point": "Water diversion from streams, chemicals/ drugs (antibiotics, formalin), genetic and ecological change; need for EIA, screens, effluent treatment", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Fishery Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-fish2011-case2', 4, null, null, (select id from public.specialisations where code = 'fishery'), null)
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
  values ('ME', 'passage', 'CASE II
(i) You are a fisheries officer promoting polyculture system of carp culture with stocking density of 4 fish per meter sq. in a rural area. A farmer has a land with water supply that can accommodate 20 x 30 meter pond.
Species | Percentage composition for Grass Carp as lead species | Expected growth in 6 months (grams)
Grass Carp | 35 | 1000
Common Carp | 25 | 800
Rohu | 10 | 250
Mirgal | 5 | 250
Silver Carp | 20 | 1000
Catla | 5 | 1000
(ii) You are asked to design a trout rearing facility with a rearing capacity of 30,000 KG of rainbow trout per harvest.
(iii) Carp culture is referred to as warm water fish culture and trout culture as cold water fish culture in Bhutan.

(iii)(a) List out some differences between the two systems. (6 marks)
(iii)(b) List out some similarities between the two systems. (6 marks) (12 marks)', '(a) Differences: Carp culture (warm water) uses species such as common, grass and silver carp and the Indian major carps that grow best at about 20-30 °C, so it is done in the warmer southern foothills and low valleys; trout culture (cold water) uses rainbow trout, which needs water below about 20 °C (best 10-18 °C) and is done in the cold, higher areas. Carp are grown in still-water earthen ponds, while trout need raceways or tanks with a continuous flow of clean, cold, highly oxygenated water. Carp culture is usually semi-intensive polyculture that relies on pond fertilisation for natural food plus cheap supplementary feed, because carps are herbivores, plankton feeders or omnivores; trout culture is intensive monoculture of a carnivore that depends entirely on expensive high-protein pellets. Carp are bred by hypophysation (hormone injection) in summer and monsoon, whereas trout eggs are stripped and fertilised in winter and incubated in troughs. Trout farming needs more capital, technical skill and feed but gets a higher market price.

(b) Similarities: both are forms of freshwater aquaculture aimed at producing fish for food, nutrition and income and reducing fish imports; both depend on hatchery-produced seed; both follow the same basic steps of site selection, construction, stocking, feeding, growth monitoring and harvesting; both need good water quality, health management and biosecurity, careful feeding and record-keeping; in Bhutan the main species in both are exotic, so both carry escape and disease risks to native fish; and both are supported by government centres through seed supply, training and extension.', null, '[{"point": "(a) Temperature and location: carp 20-30 °C, warm southern foothills/ valleys; trout below about 20 °C (10-18 °C), cold high-altitude areas", "marks": 1.5}, {"point": "(a) Water and culture unit: carp in still-water earthen ponds; trout in raceways/ tanks with continuous flowing, highly oxygenated water", "marks": 1.5}, {"point": "(a) Feeding and intensity: carp semi-intensive polyculture using natural food + supplementary feed (herbivore/ omnivore); trout intensive monoculture, carnivore needing high-protein pellets", "marks": 1.5}, {"point": "(a) Breeding and cost: carp induced breeding (hypophysation), cheap; trout stripping of eggs in winter, higher capital and feed costs, higher price", "marks": 1.5}, {"point": "(b) Both are freshwater aquaculture for food and income, using hatchery-produced seed and similar steps (site selection, stocking, feeding, harvest)", "marks": 2}, {"point": "(b) Both need good water quality management, disease control and biosecurity, feed/ FCR management and records", "marks": 2}, {"point": "(b) Both use exotic species in Bhutan and are promoted by the government with farmer training; both face market, feed cost and escape risks", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Fishery Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-fish2011-case2', 5, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'C2Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C2Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 7.0, 1 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A Secchi disc is used in limnology to measure the:', null, 'The Secchi disc (a black-and-white disc lowered on a rope) shows the depth to which it stays visible, an index of transparency and plankton density.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Transparency of water', true, 1), ('B', 'Speed of water current', false, 2), ('C', 'Hardness of water', false, 3), ('D', 'Dissolved oxygen of water', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The most suitable water pH range for carp culture ponds is about:', null, 'Fish grow best in slightly alkaline to neutral water (about pH 6.5-8.5); acidic ponds are limed to raise pH and improve productivity.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2.0-4.0', false, 1), ('B', '4.0-5.0', false, 2), ('C', '6.5-8.5', true, 3), ('D', '9.5-11.0', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'For good growth of rainbow trout in raceways, the dissolved oxygen of the water should be kept:', null, 'Trout need cold, well-oxygenated water; dissolved oxygen should stay above about 6-7 mg/L, and values below about 5 mg/L stress them.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: FAO Cultured Aquatic Species Information Programme, Oncorhynchus mykiss https://www.fao.org/fishery/en/culturedspecies/oncorhynchus_mykiss"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Below 1 mg/L', false, 1), ('B', 'Around 2-3 mg/L', false, 2), ('C', 'Above about 6 mg/L', true, 3), ('D', 'Around 1-2 mg/L', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is an essential amino acid that must be supplied in fish feed?', null, 'Fish need ten essential amino acids from the diet (including lysine, methionine, arginine); glycine, alanine and serine can be made in the body.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Lysine', true, 1), ('B', 'Alanine', false, 2), ('C', 'Serine', false, 3), ('D', 'Glycine', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a trout hatchery, fertilised eggs are safest to handle, pick and ship once they reach the:', null, 'From soon after fertilisation until the eyes show, trout eggs are very sensitive to shock; eyed eggs can be handled and transported safely.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Blastula stage', false, 1), ('B', 'Eyed stage', true, 2), ('C', 'Gastrula stage', false, 3), ('D', 'Early cleavage stage', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The toxic un-ionised form of ammonia (NH3) in pond water increases when:', null, 'The NH3/ NH4+ balance shifts towards toxic NH3 at higher pH and temperature, so ammonia is most dangerous on warm afternoons with high pH.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'N6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'pH and temperature rise', true, 1), ('B', 'Dissolved oxygen rises', false, 2), ('C', 'pH and temperature fall', false, 3), ('D', 'Water hardness rises', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Brown trout (Salmo trutta), found in many rivers of Bhutan, is a/an:', null, 'Brown trout is native to Europe and was introduced into Bhutan''s rivers in the first half of the 20th century for sport fishing.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Petr, T. (ed.) Fish and fisheries at higher altitudes: Asia, FAO Fisheries Technical Paper 385 (1999) https://www.fao.org/4/x2614e/x2614e00.htm"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'N7', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Hybrid of snow trout and mahseer', false, 1), ('B', 'Marine species that enters rivers to spawn', false, 2), ('C', 'Introduced (exotic) species', true, 3), ('D', 'Native species endemic to Bhutan', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N7';
update public.questions set flagged = true, flag_note = 'Uncertain fact: the subject expert must check the answer before publishing.' where id in (select id from me_q where key in ('M21'));
insert into public.question_appearances (question_id, year, note) select q.id, 2011, 'Also asked in BCSE 2011 Main Examination, Technical Paper III, Fishery Science (2011 MCQ 17)' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'fishery') and q.ai_review->'source'->>'year' = '2023' and strpos(q.stem, 'What is the process of initiating breeding in fish through the administration of pituitary extracts') > 0 on conflict do nothing;
insert into public.question_appearances (question_id, year, note) select q.id, 2011, 'Also asked in BCSE 2011 Main Examination, Technical Paper III, Fishery Science (2011 MCQ 22)' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'fishery') and q.ai_review->'source'->>'year' = '2023' and strpos(q.stem, 'What is the scientific name of Golden Mahseer?') > 0 on conflict do nothing;
insert into public.question_appearances (question_id, year, note) select q.id, 2011, 'Also asked in BCSE 2011 Main Examination, Technical Paper III, Fishery Science (2011 MCQ 26)' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'fishery') and q.ai_review->'source'->>'year' = '2012' and strpos(q.stem, 'Allowable growth rate in fish is not determined by:') > 0 on conflict do nothing;
insert into public.question_appearances (question_id, year, note) select q.id, 2011, 'Also asked in BCSE 2011 Main Examination, Technical Paper III, Fishery Science (2011 short answer Q2 b)' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'fishery') and q.ai_review->'source'->>'year' = '2020' and strpos(q.stem, 'Discuss the importance of fish processing technology') > 0 on conflict do nothing;
insert into public.question_appearances (question_id, year, note) select q.id, 2011, 'Also asked in BCSE 2011 Main Examination, Technical Paper III, Fishery Science (2011 short answer Q2 c)' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'fishery') and q.ai_review->'source'->>'year' = '2012' and strpos(q.stem, 'Propagation of Common Carp') > 0 on conflict do nothing;
insert into public.question_appearances (question_id, year, note) select q.id, 2011, 'Also asked in BCSE 2011 Main Examination, Technical Paper III, Fishery Science (2011 short answer Q2 e)' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'fishery') and q.ai_review->'source'->>'year' = '2019' and strpos(q.stem, 'Mention any method for controlling the aquatic weeds in fishpond') > 0 on conflict do nothing;
insert into public.question_appearances (question_id, year, note) select q.id, 2011, 'Also asked in BCSE 2011 Main Examination, Technical Paper III, Fishery Science (2011 short answer Q3)' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'fishery') and q.ai_review->'source'->>'year' = '2012' and strpos(q.stem, 'If you were a program manager of National Centre for Aquaculture') > 0 on conflict do nothing;
insert into public.question_appearances (question_id, year, note) select q.id, 2011, 'Also asked in BCSE 2011 Main Examination, Technical Paper III, Fishery Science (2011 Case 1 (vi))' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'fishery') and q.ai_review->'source'->>'year' = '2012' and strpos(q.stem, 'Discuss the types of feeding techniques in aquaculture systems') > 0 on conflict do nothing;
insert into public.question_appearances (question_id, year, note) select q.id, 2011, 'Also asked in BCSE 2011 Main Examination, Technical Paper III, Fishery Science (2011 Case II (ii)(b))' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'fishery') and q.ai_review->'source'->>'year' = '2020' and strpos(q.stem, 'five essential management considerations you would make to ensure successful') > 0 on conflict do nothing;
commit;

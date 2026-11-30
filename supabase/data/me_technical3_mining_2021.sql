-- ME Paper III (Technical, Mining): BCSE 2021, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'mining', 'Mining' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'mining') is null then raise exception 'unknown specialisation mining'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Prilled ammonium nitrate is converted to ammonium nitrate fuel oil (ANFO) by mixing it with', null, 'ANFO is about 94% prilled ammonium nitrate and 6% fuel oil - high speed diesel.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Mining", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Hot water', false, 1), ('B', 'Kerosene', false, 2), ('C', 'High Speed Diesel', true, 3), ('D', 'Petrol', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Cap sensitive means an explosive which', null, 'A cap-sensitive explosive can be initiated by a single detonator (No. 8 strength) without a booster.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Mining", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'explodes on initiation by a detonator of minimum strength.', true, 1), ('B', 'is non-sensitive to ordinary detonator.', false, 2), ('C', 'burns on initiation by a detonator.', false, 3), ('D', 'melts on initiation by the ordinary detonator.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which one of the following minerals is used in paper industry?', null, 'Talc is used as a filler and coating pigment in paper making.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Mining", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Quartzite', false, 1), ('B', 'Gypsum', false, 2), ('C', 'Dolomite', false, 3), ('D', 'Talc', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Ferro-silicon metal is produced from which one of the following minerals?', null, 'Ferro-silicon is made by smelting quartzite (silica) with iron and a carbon reductant.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Mining", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Quartzite', true, 1), ('B', 'Dolomite', false, 2), ('C', 'Granite', false, 3), ('D', 'Limestone', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the use of ERB fund?', null, 'The Environmental Restoration Bond secures restoration and reclamation of mined-out areas.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Mining", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Fund to procure plants and saplings', false, 1), ('B', 'Fund to dump the overburden material', false, 2), ('C', 'Fund to restore and reclaim mined out areas', true, 3), ('D', 'Fund to procure mine machineries', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is Burden?', null, 'Burden is the distance from the blast hole (first row) to the free face.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Mining", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'It is distance between the last row of the blasting and end of the bench.', false, 1), ('B', 'It is distance between the two blast holes.', false, 2), ('C', 'It is the distance between the two subsequent benches.', false, 3), ('D', 'It is the distance between the first row of the blasting and the face of the bench.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Coal seams are usually found in', null, 'Coal forms from buried plant matter in sedimentary basins, so seams occur in sedimentary rocks.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Mining", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Sedimentary rocks', true, 1), ('B', 'Fossil rocks', false, 2), ('C', 'Metamorphic rock', false, 3), ('D', 'Igneous rocks', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'What are various instrument and apparatus used while blasting a blast hole? Write down the use of each instrument.', 'Instruments and apparatus used in blasting, with their uses:
- Measuring tape or weighted line: checks the depth of each hole before charging.
- Scraper or blow pipe/ compressed air: cleans drill cuttings and water out of the hole.
- Wooden (non-sparking) tamping rod: pushes cartridges into place and compacts the stemming.
- Detonators (plain, electric, or non-electric shock-tube) with safety fuse, detonating cord or shock tube: start the explosion.
- Fuse cutter and crimper: cut the fuse squarely and crimp the detonator firmly onto it without damage.
- Exploder (blasting machine): supplies the firing energy for electric or shock-tube initiation.
- Circuit tester (blasting galvanometer/ ohmmeter): checks continuity and resistance of an electric blasting circuit before firing.
- Shot-firing cable: connects the round to the exploder from a safe distance.
- Explosives carrier/ box: carries explosives and detonators separately and safely to the face.
- Warning siren or whistle, red flags and danger boards: warn and keep people out of the danger zone.
- Seismograph/ vibration monitor (where needed): measures ground vibration and air overpressure.', null, '[{"point": "Charging and stemming: wooden tamping rod (push cartridges and stemming, non-sparking), measuring tape/ weighted line (hole depth), scraper/ blow pipe (clean holes)", "marks": 1.5}, {"point": "Initiation: detonators and safety fuse/ detonating cord/ shock tube with fuse cutter/ crimper; exploder (blasting machine) for electric or shock-tube firing; circuit tester/ ohmmeter or galvanometer (check circuit)", "marks": 2}, {"point": "Safety: shot-firing cable, warning siren/ whistle, red flags and danger boards, explosives carrier/ box, PPE; vibration monitor (seismograph)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Mining", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'S2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'S2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'What are the basic rock classification? How are they formed? Give one example of each.', 'Rocks are classified into three basic groups:
1. Igneous rocks - formed by the cooling and solidification of molten magma, either slowly below the surface (intrusive/ plutonic, coarse-grained, e.g. granite) or quickly at the surface as lava (extrusive/ volcanic, fine-grained, e.g. basalt).
2. Sedimentary rocks - formed when older rocks are weathered and eroded, the sediments are transported by water, wind or ice and deposited in layers, then compacted and cemented (lithification); some form by chemical precipitation or from organic remains. Examples: sandstone, shale, limestone, coal.
3. Metamorphic rocks - formed when existing igneous, sedimentary or metamorphic rocks are changed in mineralogy and texture by high temperature, pressure and chemically active fluids, without melting. Examples: marble (from limestone), quartzite (from sandstone), slate, schist, gneiss.', null, '[{"point": "Igneous: from cooling and solidification of magma/ lava (intrusive/ plutonic and extrusive/ volcanic), e.g. granite, basalt", "marks": 1.5}, {"point": "Sedimentary: from weathering, erosion, transport, deposition and compaction/ cementation (lithification) of sediments, or chemical/ organic precipitation, e.g. sandstone, limestone, shale, coal", "marks": 2}, {"point": "Metamorphic: from existing rocks changed by heat, pressure and fluids without melting, e.g. marble, quartzite, slate, gneiss", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Mining", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'S3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'S3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'What is misfire shot? How is it treated in case of both fuse blasting and electrical or detonating cord blasting?', 'A misfire is a charged blast hole, or part of a charge, that fails to explode when the round is fired. It is dangerous because it may explode later (hang-fire) or during loading, drilling or handling.
Treatment - general: guard the area, keep everyone out until the waiting time has passed, let only the competent blaster deal with it, never drill into or near the old hole or pull out the charge by the fuse or leads, search the blasted muck for unexploded explosives, and record and report the misfire.
Fuse blasting: wait the prescribed time (at least 30 minutes, or as the regulations require) after the last shot before approaching, since a slow-burning fuse may still fire. Then remove the stemming carefully with a wooden or copper tool or water jet, insert a new primer and re-fire; or drill a relief hole parallel to the misfired hole at the prescribed safe distance (e.g. at least 30 cm away) and blast it to dislodge the charge.
Electric or detonating cord blasting: first disconnect the firing cable from the exploder and short the leads; wait the prescribed time (shorter than for fuse, e.g. at least 5-15 minutes). Inspect the circuit: if the leads or the cord are undamaged, test, reconnect and re-fire. If not, remove the stemming and re-prime, or drill and fire a relief hole, as for fuse blasting.', null, '[{"point": "Misfire: a charged hole (or part of a charge) that fails to explode when the round is fired; danger of hang-fire", "marks": 1}, {"point": "Fuse blasting: wait the prescribed time (e.g. at least 30 minutes, or as per regulations) before approaching; then a competent blaster removes stemming carefully (wooden/ copper tool or water jet), re-primes and re-fires, or drills a relief hole parallel at a safe distance (e.g. ≥ 30 cm/ as prescribed) and blasts it; search muck for unexploded explosives; record and report", "marks": 2}, {"point": "Electric/ detonating cord: disconnect cable from exploder and short it; wait the prescribed time (shorter, e.g. ≥ 5-15 min); check and repair the circuit and re-fire if the leads/ cord are intact; otherwise remove stemming and re-prime or use a relief hole; same muck search, guarding and recording", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Mining", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'S4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'S4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
You are a Mining Engineer at the Department of Geology & Mines. You are asked by your supervisor to go to a proposed stone quarry site and carry out pre-feasibility study and prepare a report. The figure shows the tentative demarcation of the proposed site with contour lines (heights in metres; line A-A'' is the section line).

1. What are the factors that you will consider while carrying out the pre-feasibility study? Please describe each. (10 marks)', 'Factors for the pre-feasibility study:
1. Geology and reserve - type and quality of the rock (strength, durability, suitability as building stone or aggregate), extent of the deposit, approximate reserve, thickness of overburden and stripping ratio, and structure (dip and strike of beds, joints, faults), which affect stability and quality.
2. Topography - slope of the ground, height of the hill and drainage, which control bench layout, access and the direction of working.
3. Access and infrastructure - existing roads and the length of new road needed, distance to markets and users, availability of power and water, and space for crusher, stockpiles, magazine, office and dumps.
4. Environmental factors - forest cover, streams and springs, drinking water sources, wildlife and protected areas, landslide and erosion risk, dust, noise and vibration effects.
5. Social factors - distance to settlements, farmland, schools, religious and cultural sites, land ownership and community views.
6. Mining method and safety - open-cast benching from the top, equipment needed, slope stability and safe working.
7. Economics - market demand, price, rough capital and operating costs, royalty and taxes, and viability.
8. Legal and administrative - whether the area is free of other rights and outside restricted areas, and which clearances will be needed.', null, '[{"point": "Geology and reserve: rock type and quality (strength, suitability for aggregate), extent, estimated reserve, overburden thickness/ stripping ratio, structure (dip of beds, joints)", "marks": 2.5}, {"point": "Topography, access and infrastructure: slopes, road access, distance to market/ users, power, water, space for crusher, stockpiles and dumps", "marks": 2}, {"point": "Environmental and social: forest, streams and drinking water sources, settlements, religious/ cultural sites, protected areas, land ownership, community views, hazards (landslides, drainage)", "marks": 2.5}, {"point": "Mining method and safety: open-cast benching, equipment, slope stability; economics: rough capital and operating cost, market demand, price, royalty, viability; legal requirements and clearances", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show.", "Bhutan mining law and practice (MMMA 1995/ MMMR or the Act and rules now in force): an expert should check the model answer.", "Map readings (heights at A and A'', dip symbols) are read from the printed figure: check."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Mining", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mining2021-case1', 1, null, null, (select id from public.specialisations where code = 'mining'), '/papers/me/tech3-mining-2021-contours.png')
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
You are a Mining Engineer at the Department of Geology & Mines. You are asked by your supervisor to go to a proposed stone quarry site and carry out pre-feasibility study and prepare a report. The figure shows the tentative demarcation of the proposed site with contour lines (heights in metres; line A-A'' is the section line).

2. Describe the type of land formation from the above drawing. (2 marks)', 'The contours form closed rings rising to a summit of about 790 m inside the proposed lease, so the land formation is a hill (knoll), elongated roughly west-east like a ridge. The ground falls away on all sides; the slope is gentler towards the north-west and west, where the contours are wider apart, and steep towards the south-east and east, where the contours are closely spaced and fall to about 470-520 m.', null, '[{"point": "A hill (knoll) with its summit at about 790 m inside the lease, elongated roughly west-east as a ridge; concentric closed contours rising to the top", "marks": 1}, {"point": "Slopes fall on all sides: gentler towards the north-west and west (wider contour spacing), steep towards the south-east/ east (closely spaced contours down to about 470-520 m)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show.", "Bhutan mining law and practice (MMMA 1995/ MMMR or the Act and rules now in force): an expert should check the model answer.", "Map readings (heights at A and A'', dip symbols) are read from the printed figure: check."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Mining", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mining2021-case1', 2, null, null, (select id from public.specialisations where code = 'mining'), '/papers/me/tech3-mining-2021-contours.png')
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
You are a Mining Engineer at the Department of Geology & Mines. You are asked by your supervisor to go to a proposed stone quarry site and carry out pre-feasibility study and prepare a report. The figure shows the tentative demarcation of the proposed site with contour lines (heights in metres; line A-A'' is the section line).

3. Please draw a cross-section of A-A''. (5 marks)', 'Method: draw a horizontal base line equal to the length of A-A'' on the map and a vertical axis of elevation (for example 500-800 m, with a stated vertical exaggeration). Lay a strip of paper along A-A'', mark each point where a contour crosses the line with its height, transfer the marks to the base line, plot each at its elevation and join the points with a smooth curve. Mark A, A'', the lease boundary, the scales and a title.
Shape of the section: from A at the north-west (about 700 m) the ground rises fairly gently across the 720-770 m contours to a high point of about 780-790 m just south-west of the summit; it then falls steadily, and on the south-eastern side the closely spaced contours give a steep slope down to about 520 m at A''. The section shows an asymmetric hill - gentle on the A side and steep on the A'' side.', null, '[{"point": "Method: horizontal axis = distance along A-A'' to scale, vertical axis = elevation (suitable vertical scale/ exaggeration stated); points where each contour crosses the line transferred and joined smoothly", "marks": 2}, {"point": "Shape: from A (about 700 m) rising gently to about 780-790 m near the summit, then falling steeply to about 520 m at A''", "marks": 2}, {"point": "Labels: A and A'', elevations, scales, title; lease boundary marked", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show.", "Bhutan mining law and practice (MMMA 1995/ MMMR or the Act and rules now in force): an expert should check the model answer.", "Map readings (heights at A and A'', dip symbols) are read from the printed figure: check."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Mining", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mining2021-case1', 3, null, null, (select id from public.specialisations where code = 'mining'), '/papers/me/tech3-mining-2021-contours.png')
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
You are a Mining Engineer at the Department of Geology & Mines. You are asked by your supervisor to go to a proposed stone quarry site and carry out pre-feasibility study and prepare a report. The figure shows the tentative demarcation of the proposed site with contour lines (heights in metres; line A-A'' is the section line).

4. Where will you choose the site to dump the overburden? Give reason. (5 marks)', 'I would place the overburden dump on gentle, stable ground close to the quarry but outside the mineable rock, for example on the gentler north-western/ western side of the hill or in a dry depression nearby - not on the steep south-eastern slope, where closely spaced contours show slopes on which a dump could slide. Reasons: a gentle, stable base gives safe dump slopes; a short haul lowers cost; it does not cover (sterilise) the reserve; it is away from streams and springs and not upslope of settlements, roads or farms, so a failure or runoff would not harm them; and it leaves room for a toe wall, terraces, drains and later revegetation.', null, '[{"point": "Site: on gentle, stable ground close to the working area but outside the deposit (not sterilising reserves) - e.g. the gentler north-western/ western side, or a dry depression; not on the steep south-eastern slope", "marks": 3}, {"point": "Reasons: stable foundation and safe dump slopes, short haul, away from streams/ springs and not upslope of settlements, roads or farms, easy drainage control, space for terraces, toe wall and later reclamation", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show.", "Bhutan mining law and practice (MMMA 1995/ MMMR or the Act and rules now in force): an expert should check the model answer.", "Map readings (heights at A and A'', dip symbols) are read from the printed figure: check."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Mining", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mining2021-case1', 4, null, null, (select id from public.specialisations where code = 'mining'), '/papers/me/tech3-mining-2021-contours.png')
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
You are a Mining Engineer at the Department of Geology & Mines. You are asked by your supervisor to go to a proposed stone quarry site and carry out pre-feasibility study and prepare a report. The figure shows the tentative demarcation of the proposed site with contour lines (heights in metres; line A-A'' is the section line).

5. Identify some of the environmental impact that are likely to take place because of the quarry operation and mention some of the mitigation methods. (10 marks)', 'Likely impacts and mitigation:
- Loss of forest, vegetation and wildlife habitat - clear only the area needed, phase the clearing, compensatory plantation and progressive reclamation.
- Soil erosion, slope failure and landslides from benches and dumps on the hill - proper bench design and stable slopes, topsoil stored for reuse, toe walls, gabions and terraced dumps, revegetation.
- Water pollution and sedimentation of streams from runoff - catch drains around the quarry and dumps, check dams and settling ponds, no dumping near streams.
- Dust from drilling, blasting, crushing and haul roads - wet drilling, water spraying, covered trucks, speed limits, green belts.
- Noise, ground vibration and fly rock from blasting and machines - controlled blast design (proper burden and stemming, delays), fixed blasting times with warnings, maintained machines, buffer zone from houses.
- Visual impact and loss of landscape - progressive benching from the top, plantation on finished benches.
- Traffic, safety and social effects on communities - road maintenance, signs, consultation and grievance redress.
Monitoring of air, water, noise and slopes and the Environmental Restoration Bond ensure that the measures are carried out.', null, '[{"point": "Impacts (at least five): loss of forest/ vegetation and habitat, soil erosion and landslides from benches and dumps, water pollution/ sedimentation of streams, dust, noise, ground vibration and fly rock, visual impact, traffic, effects on nearby communities", "marks": 5}, {"point": "Matching mitigation: clear only as needed, topsoil storage, benching and stable slopes, toe walls and gabions, drains and settling ponds, water spraying, controlled blasting and blasting times, covered trucks, buffer zones, progressive reclamation and plantation, monitoring, ERB", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show.", "Bhutan mining law and practice (MMMA 1995/ MMMR or the Act and rules now in force): an expert should check the model answer.", "Map readings (heights at A and A'', dip symbols) are read from the printed figure: check."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Mining", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mining2021-case1', 5, null, null, (select id from public.specialisations where code = 'mining'), '/papers/me/tech3-mining-2021-contours.png')
  returning id
)
insert into me_q select 'C1Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C1Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
You are a Mining Engineer at the Department of Geology & Mines. You are asked by your supervisor to go to a proposed stone quarry site and carry out pre-feasibility study and prepare a report. The figure shows the tentative demarcation of the proposed site with contour lines (heights in metres; line A-A'' is the section line).

6. Which agencies are responsible to demarcate the quarry boundary? (3 marks)', 'The quarry boundary is demarcated in a joint field exercise led by the Department of Geology and Mines (which checks the lease area against the approved plan and fixes the boundary pillars), with the land authority - the National Land Commission Secretariat and the Dzongkhag land record/ survey officials - for the cadastral survey and land ownership, and the Department of Forests and Park Services (territorial forest division) and the Dzongkhag and Gewog administration for forest land and local verification. [Examiner: check against the current rules.]', null, '[{"point": "Department of Geology and Mines (technical demarcation, lease area as per approved plan)", "marks": 1}, {"point": "Land authority - National Land Commission Secretariat/ Dzongkhag land record and survey (land ownership, cadastral survey)", "marks": 1}, {"point": "Department of Forests and Park Services/ territorial forest division and Dzongkhag/ Gewog administration (joint verification on site)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show.", "Bhutan mining law and practice (MMMA 1995/ MMMR or the Act and rules now in force): an expert should check the model answer.", "Map readings (heights at A and A'', dip symbols) are read from the printed figure: check."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Mining", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mining2021-case1', 6, null, null, (select id from public.specialisations where code = 'mining'), '/papers/me/tech3-mining-2021-contours.png')
  returning id
)
insert into me_q select 'C1Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C1Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
You are a Mining Engineer at the Department of Geology & Mines. You are asked by your supervisor to go to a proposed stone quarry site and carry out pre-feasibility study and prepare a report. The figure shows the tentative demarcation of the proposed site with contour lines (heights in metres; line A-A'' is the section line).

7. What basic instrument you should carry with you while carrying out Pre-feasibility Study? (5 marks)', 'Topographic map and site plan of the area; handheld GPS to record locations and boundary points; geological (Brunton) compass with clinometer to measure dip, strike and slope angles; measuring tape; geological hammer and chisel to break fresh rock; hand lens to identify minerals; dilute hydrochloric acid to test for carbonates; sample bags, markers and labels; field notebook, pencil and camera; and safety equipment - helmet, safety boots and a first-aid kit.', null, '[{"point": "Map and location: topographic map/ site map, GPS, compass/ clinometer (Brunton) for dip, strike and slope", "marks": 2}, {"point": "Geological: geological hammer, hand lens, sample bags, markers, acid bottle (HCl), measuring tape", "marks": 2}, {"point": "Recording and safety: field notebook, camera, laptop/ tablet, PPE (helmet, boots), first aid", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show.", "Bhutan mining law and practice (MMMA 1995/ MMMR or the Act and rules now in force): an expert should check the model answer.", "Map readings (heights at A and A'', dip symbols) are read from the printed figure: check."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Mining", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mining2021-case1', 7, null, null, (select id from public.specialisations where code = 'mining'), '/papers/me/tech3-mining-2021-contours.png')
  returning id
)
insert into me_q select 'C1Q7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C1Q7' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
You are a Mining Engineer at the Department of Geology & Mines. You are asked by your supervisor to go to a proposed stone quarry site and carry out pre-feasibility study and prepare a report. The figure shows the tentative demarcation of the proposed site with contour lines (heights in metres; line A-A'' is the section line).

8. What are the different ways of leasing a mine/quarry in Bhutan? (5 marks)', 'In general terms: (1) an individual or company identifies a site and applies to the Department of Geology and Mines for a lease, with the required documents, and the application is processed through the steps in the Act and rules; (2) the government identifies mineral sites or blocks and leases them through open competitive bidding or auction; and (3) the government allots strategic minerals or sites to state-owned enterprises (such as the State Mining Corporation Limited) or for public works. [Examiner: check against the Act and rules now in force.]', null, '[{"point": "Application by an individual/ company for an area it identifies, with the required documents, processed by the department (first come first served where allowed)", "marks": 2}, {"point": "Open competitive bidding/ auction of mineral blocks or sites identified by the government", "marks": 2}, {"point": "Allotment of strategic minerals/ sites to state-owned enterprises (e.g. SMCL) or for public works as decided by the government", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show.", "Bhutan mining law and practice (MMMA 1995/ MMMR or the Act and rules now in force): an expert should check the model answer.", "Map readings (heights at A and A'', dip symbols) are read from the printed figure: check."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Mining", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mining2021-case1', 8, null, null, (select id from public.specialisations where code = 'mining'), '/papers/me/tech3-mining-2021-contours.png')
  returning id
)
insert into me_q select 'C1Q8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C1Q8' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
You are a Mining Engineer working for a private mining company in Bhutan. You are given a responsibility to design and develop a new mine. The mine is leased for 10 years with stripping ratio of 0.10 : 1.0 (OB : Mineral). The mine is situated on a hill having a slope of 60° with flat top and base. The mine area is 30 acres. There is a small stream located at a distance of 300 meters from the mine. The production target of the Company is 100,000 MT per year.

1. What type of mining method will you propose for the operation of the mine? Why? (5 marks)', 'I would propose open-cast mining by the hillside (contour) benching method, developed from the flat top downwards in benches. Reasons: the stripping ratio is very low (0.1 : 1), so little waste must be moved; the mineral forms the hill above the base level, so it can be worked from the surface with natural drainage; the production target (100,000 t a year) is moderate and suits excavators and dumpers; costs are lower and recovery higher than underground mining; and working top-down on benches keeps the 60° slope stable and safe.', null, '[{"point": "Open-cast (surface) mining by the hillside/ contour benching method, working top-down from the flat top", "marks": 3}, {"point": "Reasons: very low stripping ratio (0.1 : 1), deposit forms the hill above base level, moderate production, lower cost, natural drainage, safe and simple, as Bhutan practice", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan mining law and practice (MMMA 1995/ MMMR or the Act and rules now in force): an expert should check the model answer.", "Q2 bench dimensions and Q10 water quantities are illustrative estimates: check."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Mining", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mining2021-case2', 1, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
You are a Mining Engineer working for a private mining company in Bhutan. You are given a responsibility to design and develop a new mine. The mine is leased for 10 years with stripping ratio of 0.10 : 1.0 (OB : Mineral). The mine is situated on a hill having a slope of 60° with flat top and base. The mine area is 30 acres. There is a small stream located at a distance of 300 meters from the mine. The production target of the Company is 100,000 MT per year.

2. What bench height and width you will propose for the operation of the mine? Give reason. (4 marks)', 'I would propose benches about 5-6 m high and at least 6-10 m wide (working benches wider for dumper turning). Reasons: the height should not exceed the digging reach of the hydraulic excavator, so the face can be scaled and loaded safely; on a steep 60° hillside, modest benches with a bench face of about 60-70° and a wide berm give a stable overall slope; the width must be greater than the height and enough for the drill, excavator and dumper to work and turn with a safety berm at the edge; and wide benches catch falling rock. The final figures must follow the approved mine plan and the safety rules.', null, '[{"point": "Proposal, e.g. bench height about 5-6 m (not more than the reach of the excavator) and width at least 6-10 m (more than the bench height/ width of largest machine plus safety berm)", "marks": 2}, {"point": "Reasons: safe digging reach, slope stability on a 60° hill, room for drilling, loading and dumper movement, catch bench for falling rock; follow the approved mine plan/ rules", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan mining law and practice (MMMA 1995/ MMMR or the Act and rules now in force): an expert should check the model answer.", "Q2 bench dimensions and Q10 water quantities are illustrative estimates: check."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Mining", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mining2021-case2', 2, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
You are a Mining Engineer working for a private mining company in Bhutan. You are given a responsibility to design and develop a new mine. The mine is leased for 10 years with stripping ratio of 0.10 : 1.0 (OB : Mineral). The mine is situated on a hill having a slope of 60° with flat top and base. The mine area is 30 acres. There is a small stream located at a distance of 300 meters from the mine. The production target of the Company is 100,000 MT per year.

3. What are various activity you need to carry before you actually start excavation of the material/mineral? (5 marks)', 'Before excavation: complete the statutory requirements - sign the lease agreement, obtain the approved mine plan and environmental clearance and follow their conditions, deposit the Environmental Restoration Bond, fix the boundary pillars and get permits for explosives and tree felling. Prepare the site - build the access road and ramps, clear vegetation only in the first working area, strip and store topsoil, dig catch drains and a settling pond, prepare the overburden dump with a toe wall, and set up the site office, magazine, workshop, first-aid room, water supply and warning signs. Mobilise equipment and trained manpower, give safety induction training, record baseline environmental data, and inform the department, Dzongkhag and the community of the start of work.', null, '[{"point": "Statutory: lease agreement signed, approved mine plan/ FMFS and environmental clearance conditions, ERB deposited, boundary pillars fixed, permits (explosives, forest)", "marks": 2}, {"point": "Site preparation: access road and ramps, clearing vegetation, topsoil removal and storage, drains and settling pond, dump site with toe wall, magazine, site office, first aid, signs", "marks": 2}, {"point": "Manpower and equipment, safety training, baseline monitoring, informing community/ authorities", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan mining law and practice (MMMA 1995/ MMMR or the Act and rules now in force): an expert should check the model answer.", "Q2 bench dimensions and Q10 water quantities are illustrative estimates: check."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Mining", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mining2021-case2', 3, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
You are a Mining Engineer working for a private mining company in Bhutan. You are given a responsibility to design and develop a new mine. The mine is leased for 10 years with stripping ratio of 0.10 : 1.0 (OB : Mineral). The mine is situated on a hill having a slope of 60° with flat top and base. The mine area is 30 acres. There is a small stream located at a distance of 300 meters from the mine. The production target of the Company is 100,000 MT per year.

4. During monsoon, there are chances of mine runoff water going into the stream. What precautionary method you will develop in order to avoid the muddy water going into the stream? (4 marks)', 'Construct garland (catch) drains above the working area to divert clean upslope water away from the mine. Collect all runoff from benches, haul roads and dumps in stone-lined drains and lead it into a series of settling ponds and check dams so that silt settles before the water is released; desilt the ponds before and during the monsoon. Protect disturbed ground: toe walls and gabions at the dump, slight back-slope and drains on benches, silt fences, and early revegetation of finished benches and dumps. Keep a strip of natural vegetation as a buffer beside the stream, do not dump near it, and monitor the stream''s turbidity.', null, '[{"point": "Divert clean water: catch drains/ garland drains above the mine to keep upslope water out", "marks": 1}, {"point": "Collect mine runoff in lined/ stone drains and pass it through settling (sedimentation) ponds/ check dams before release; clean ponds regularly", "marks": 1.5}, {"point": "Stabilise disturbed ground: toe walls/ gabions for dumps, bench drains, revegetation, silt fences; buffer of undisturbed vegetation near the stream; monitor water quality", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan mining law and practice (MMMA 1995/ MMMR or the Act and rules now in force): an expert should check the model answer.", "Q2 bench dimensions and Q10 water quantities are illustrative estimates: check."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Mining", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mining2021-case2', 4, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
You are a Mining Engineer working for a private mining company in Bhutan. You are given a responsibility to design and develop a new mine. The mine is leased for 10 years with stripping ratio of 0.10 : 1.0 (OB : Mineral). The mine is situated on a hill having a slope of 60° with flat top and base. The mine area is 30 acres. There is a small stream located at a distance of 300 meters from the mine. The production target of the Company is 100,000 MT per year.

5. What type of explosives and what method of initiation will you propose to excavate the given amount of production target? (5 marks)', 'Explosives: ANFO as the column charge in dry holes, because it is cheap, safe to handle and suitable for medium-strength rock; cartridged emulsion or slurry explosive as the primer (booster) and in wet holes, especially in the monsoon, because ANFO is not water resistant. Initiation: non-electric shock-tube (NONEL) detonators with surface and in-hole delays, or detonating cord with cord relays, fired by an exploder. These are safer than safety fuse, are not affected by stray currents or lightning as much as electric detonators, and delays fire the holes one after another, which reduces ground vibration and fly rock and improves fragmentation for the 100,000 t a year target.', null, '[{"point": "Explosives: ANFO as the main column charge in dry holes; cartridged emulsion/ slurry as primer and in wet holes (monsoon)", "marks": 2.5}, {"point": "Initiation: non-electric shock-tube (NONEL) detonators with delays, or detonating cord with cord relays; electric detonators possible; safety fuse avoided; reasons - safety, delays reduce vibration and fly rock, better fragmentation", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan mining law and practice (MMMA 1995/ MMMR or the Act and rules now in force): an expert should check the model answer.", "Q2 bench dimensions and Q10 water quantities are illustrative estimates: check."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Mining", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mining2021-case2', 5, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'C2Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C2Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
You are a Mining Engineer working for a private mining company in Bhutan. You are given a responsibility to design and develop a new mine. The mine is leased for 10 years with stripping ratio of 0.10 : 1.0 (OB : Mineral). The mine is situated on a hill having a slope of 60° with flat top and base. The mine area is 30 acres. There is a small stream located at a distance of 300 meters from the mine. The production target of the Company is 100,000 MT per year.

6. What Occupational Health and Safety (OHS) method will you adopt for the workers working in the mine? (5 marks)', 'Provide and enforce personal protective equipment - helmets, safety boots, high-visibility vests, gloves, goggles, ear protection and dust masks. Train all workers at induction and regularly; write safe operating procedures and permits for blasting, machine operation and work at heights; enforce the blasting danger zone, warnings and guards; inspect benches and slopes daily and scale loose rock; set haul road rules (speed limits, berms, right of way); maintain machines; and display safety signs. Protect health with water spraying for dust, noise control, periodic medical check-ups and limited working hours with rest breaks. Keep a first-aid room and trained first-aiders, an emergency response plan with drills, and report and investigate accidents and near misses. Provide welfare facilities - drinking water, toilets and a rest shelter.', null, '[{"point": "PPE: helmet, safety boots, high-visibility vest, gloves, goggles, ear protection, dust masks", "marks": 1.5}, {"point": "Safe systems: training/ induction, SOPs and permits, blasting rules and danger zone, bench and slope inspections, haul road rules, machine maintenance, signage", "marks": 2}, {"point": "Health and emergency: dust and noise control, health check-ups, first aid and trained first aider, emergency plan and drills, accident reporting, welfare (drinking water, toilets, rest), working hours", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan mining law and practice (MMMA 1995/ MMMR or the Act and rules now in force): an expert should check the model answer.", "Q2 bench dimensions and Q10 water quantities are illustrative estimates: check."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Mining", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mining2021-case2', 6, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'C2Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C2Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
You are a Mining Engineer working for a private mining company in Bhutan. You are given a responsibility to design and develop a new mine. The mine is leased for 10 years with stripping ratio of 0.10 : 1.0 (OB : Mineral). The mine is situated on a hill having a slope of 60° with flat top and base. The mine area is 30 acres. There is a small stream located at a distance of 300 meters from the mine. The production target of the Company is 100,000 MT per year.

7. How many metric tons of material/mineral you need to excavate on daily basis? Show the rough calculation. (4 marks)', 'Mineral = 100,000 t per year. Overburden = 0.10 x 100,000 = 10,000 t per year (taking the stripping ratio by weight). Total material = 110,000 t per year.
Assuming 300 working days a year: mineral = 100,000 / 300 ≈ 333 t/day; overburden = 10,000 / 300 ≈ 33 t/day; total ≈ 367 t/day (about 370 t/day). With one 8-hour shift this is about 46 t per hour. (If fewer working days are assumed because of the monsoon, e.g. 250 days, the total is 440 t/day.)', null, '[{"point": "Overburden = 0.10 x 100,000 = 10,000 t/yr; total material = 110,000 t/yr (assuming the ratio by weight)", "marks": 1.5}, {"point": "Working days stated (e.g. 300/yr): mineral ≈ 333 t/day, OB ≈ 33 t/day, total ≈ 367 t/day", "marks": 2}, {"point": "Assumptions stated (days, ratio basis; per shift if one shift)", "marks": 0.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan mining law and practice (MMMA 1995/ MMMR or the Act and rules now in force): an expert should check the model answer.", "Q2 bench dimensions and Q10 water quantities are illustrative estimates: check."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Mining", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mining2021-case2', 7, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'C2Q7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C2Q7' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'C2Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
You are a Mining Engineer working for a private mining company in Bhutan. You are given a responsibility to design and develop a new mine. The mine is leased for 10 years with stripping ratio of 0.10 : 1.0 (OB : Mineral). The mine is situated on a hill having a slope of 60° with flat top and base. The mine area is 30 acres. There is a small stream located at a distance of 300 meters from the mine. The production target of the Company is 100,000 MT per year.

8. What precautionary method will you develop for the overburden dump yard? (4 marks)', 'Locate the dump on stable, gentle ground away from the stream, drainage lines and settlements, and remove and store the topsoil first. Build a toe wall or gabion wall at the base; dump in lifts (terraces) of about 5-10 m with berms, keeping the overall slope at the angle of repose or flatter (about 26-28° or less) and compacting the material. Provide garland drains around and drains on the berms leading to a settling pond, and never dump in water courses. Keep a safety berm (bund) at the tipping edge for dumpers, revegetate finished terraces, and inspect regularly for cracks, bulging or movement, especially in the monsoon.', null, '[{"point": "Site and foundation: stable, gentle ground away from the stream (300 m)/ drainage lines and settlements; topsoil removed and stored", "marks": 1}, {"point": "Design: toe wall/ gabion, dumping in lifts/ terraces with berms, overall slope about 28° or flatter, compaction", "marks": 1.5}, {"point": "Drainage and protection: garland drains, settling pond, no dumping in water courses, revegetation, monitoring for cracks/ movement, safety berm at the tipping edge", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan mining law and practice (MMMA 1995/ MMMR or the Act and rules now in force): an expert should check the model answer.", "Q2 bench dimensions and Q10 water quantities are illustrative estimates: check."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Mining", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mining2021-case2', 8, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'C2Q8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C2Q8' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'C2Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
You are a Mining Engineer working for a private mining company in Bhutan. You are given a responsibility to design and develop a new mine. The mine is leased for 10 years with stripping ratio of 0.10 : 1.0 (OB : Mineral). The mine is situated on a hill having a slope of 60° with flat top and base. The mine area is 30 acres. There is a small stream located at a distance of 300 meters from the mine. The production target of the Company is 100,000 MT per year.

9. What are the different types of waste that you expect will be generated from the mine operation? How will you dispose it? (5 marks)', 'Wastes and their disposal:
- Overburden and waste rock - placed on the engineered dump or used to backfill mined-out benches; some may be used for roads.
- Topsoil - stored separately and protected for reclamation.
- Silt and fines from settling ponds and the crusher - dried and placed on the dump or used where suitable.
- Used oil, grease, filters and batteries (hazardous) - collected in sealed containers on a bunded floor and handed to authorised recyclers; never poured on the ground.
- Scrap metal, worn parts and tyres - collected and sold for recycling.
- Explosive packaging - destroyed under supervision as the explosives rules require; never left lying.
- Domestic waste from the camp and office - segregated, biodegradable waste composted, the rest taken to the municipal landfill; sewage to septic tanks and soak pits.', null, '[{"point": "Waste types: overburden/ waste rock and topsoil; fines/ silt from settling ponds and crusher; used oil, grease, filters, batteries, tyres, scrap; explosive packaging; domestic waste and sewage", "marks": 2.5}, {"point": "Disposal: OB to engineered dump/ backfill; topsoil stored for reclamation; silt to dump or reuse; used oil and hazardous waste stored and sent to authorised recyclers; scrap/ tyres sold for recycling; explosive packaging burnt under supervision as per rules; domestic waste segregated - compost/ municipal landfill; septic tanks", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan mining law and practice (MMMA 1995/ MMMR or the Act and rules now in force): an expert should check the model answer.", "Q2 bench dimensions and Q10 water quantities are illustrative estimates: check."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Mining", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mining2021-case2', 9, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'C2Q9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C2Q9' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
You are a Mining Engineer working for a private mining company in Bhutan. You are given a responsibility to design and develop a new mine. The mine is leased for 10 years with stripping ratio of 0.10 : 1.0 (OB : Mineral). The mine is situated on a hill having a slope of 60° with flat top and base. The mine area is 30 acres. There is a small stream located at a distance of 300 meters from the mine. The production target of the Company is 100,000 MT per year.

10. Please estimate the quantity of water required in liters for different activities in mine operation. (4 marks)', 'Illustrative estimate (assumptions stated):
- Dust suppression on haul roads: 1 km x 7 m = 7,000 m², sprayed at about 1 L/m², 3 times a day ≈ 21,000 L/day.
- Dust suppression at faces, loading and stockpiles: ≈ 3,000 L/day.
- Wet drilling: ≈ 1,000 L/day.
- Washing of equipment and vehicles: ≈ 1,500 L/day.
- Domestic use for about 30 workers at about 45 L per person per day ≈ 1,350 L/day.
- Plantation and nursery for reclamation: ≈ 1,000 L/day.
Total ≈ 28,850 L/day, say about 30,000 litres per day in the dry season (less in the monsoon, when road spraying is not needed).', null, '[{"point": "Activities listed: dust suppression on haul roads/ faces, wet drilling, crusher/ screening dust control (if any), equipment washing, domestic use of workers, plantation/ nursery", "marks": 1.5}, {"point": "Reasonable estimate for each with assumptions (e.g. road spraying ~1 L/m² x area x times/day; workers ~45 L/person/day)", "marks": 2}, {"point": "Total per day (e.g. about 25,000-35,000 L/day) clearly added", "marks": 0.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan mining law and practice (MMMA 1995/ MMMR or the Act and rules now in force): an expert should check the model answer.", "Q2 bench dimensions and Q10 water quantities are illustrative estimates: check."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Mining", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mining2021-case2', 10, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'C2Q10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C2Q10' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'C2Q10';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q10';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The main purpose of a mine closure plan is to', null, 'A closure plan sets out how the mine will be made safe, stable and rehabilitated when mining ends.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'calculate the royalty due', false, 1), ('B', 'transfer the lease to another company', false, 2), ('C', 'increase production in the last year of the lease', false, 3), ('D', 'make sure the site is left safe, stable and restored for a suitable after-use', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Compared with a full Environmental Impact Assessment (EIA), an Initial Environmental Examination (IEE) is', null, 'An IEE is a screening-level assessment; projects with significant impacts need a full EIA.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'a preliminary, less detailed assessment for projects with limited impacts', true, 1), ('B', 'done only after the mine has closed', false, 2), ('C', 'a more detailed study for very large projects', false, 3), ('D', 'a financial study of the project', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'An environmental restoration bond deposited by a lessee is normally', null, 'The bond is security for restoration: released when restoration is satisfactory, forfeited if the lessee fails to restore.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'added to the royalty every month', false, 1), ('B', 'paid to the workers as a bonus', false, 2), ('C', 'returned after the mined area has been satisfactorily restored', true, 3), ('D', 'used to buy mining machinery', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following best shows that a restored mine bench has been successfully reclaimed?', null, 'Successful reclamation means stable landforms with vegetation that can sustain itself, controlling erosion.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A large stockpile of overburden on the bench', false, 1), ('B', 'Standing water on the bench', false, 2), ('C', 'Stable slopes with established, self-sustaining vegetation', true, 3), ('D', 'Bare, freshly graded slopes', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Baseline environmental data for the EIA of a mining project should be collected', null, 'Baseline data describe the environment before the project, so impacts can be predicted and later monitored against it.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'after mining has started', false, 1), ('B', 'before the project starts, to describe existing conditions', true, 2), ('C', 'only at mine closure', false, 3), ('D', 'only if there is a complaint', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'An explosives magazine is fitted with a lightning conductor mainly to', null, 'Lightning could ignite the explosives; a properly earthed lightning conductor protects the store.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'N6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'keep the magazine dry', false, 1), ('B', 'light up the magazine at night', false, 2), ('C', 'protect the magazine from a lightning strike that could set off the explosives', true, 3), ('D', 'warn people away from the magazine', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Explosives in a magazine should be issued', null, 'First in, first out keeps explosives within shelf life and avoids deteriorated, sensitive stock.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'N7', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'only after they have expired', false, 1), ('B', 'in any order', false, 2), ('C', 'oldest stock first (first in, first out)', true, 3), ('D', 'newest stock first', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'While blast holes are being charged, which of the following is NOT permitted near the explosives?', null, 'Smoking and naked flames are prohibited near explosives; wooden tamping rods are used because they do not spark.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'N8', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Keeping unauthorised people away', false, 1), ('B', 'Using a wooden tamping rod', false, 2), ('C', 'Counting the number of holes charged', false, 3), ('D', 'Smoking or naked flames', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Gypsum is chemically', null, 'Gypsum is hydrated calcium sulphate; calcite is CaCO₃, dolomite CaMg(CO₃)₂, quartz SiO₂.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'N9', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'CaSO₄·2H₂O', true, 1), ('B', 'CaMg(CO₃)₂', false, 2), ('C', 'SiO₂', false, 3), ('D', 'CaCO₃', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The angle of repose of a loose material is the', null, 'Angle of repose is the maximum slope, from the horizontal, at which a loose heap remains stable.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'N10', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'angle measured from the vertical at which the material slides', false, 1), ('B', 'steepest angle, measured from the horizontal, at which the material stays stable when piled', true, 2), ('C', 'angle of the haul road', false, 3), ('D', 'angle between two benches', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A horizontal or nearly horizontal entry driven into a hillside to reach a mineral deposit is called', null, 'An adit is a near-horizontal entry from the surface; a shaft is vertical; winzes and raises connect underground levels.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'N11', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'an adit', true, 1), ('B', 'a winze', false, 2), ('C', 'a shaft', false, 3), ('D', 'a raise', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In the bord and pillar method of underground coal mining, the coal is', null, 'Development forms bords and pillars; pillars support the roof and may be extracted (depillaring) later.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'N12', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'all removed in one long face', false, 1), ('B', 'first worked by driving roadways (bords) that leave pillars of coal, which may be extracted later', true, 2), ('C', 'dissolved and pumped out', false, 3), ('D', 'mined only from the surface', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'On a topographic map, contour lines that are very close together indicate', null, 'Closely spaced contours mean a large change in height over a short distance - a steep slope.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'N13', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'a river', false, 1), ('B', 'a steep slope', true, 2), ('C', 'a gentle slope', false, 3), ('D', 'flat ground', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The main purpose of an Environmental Management Plan (EMP) for a mine is to', null, 'The EMP sets mitigation, monitoring and responsibilities for the impacts identified in the EIA.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'N14', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'list the mine''s employees', false, 1), ('B', 'fix the selling price of the mineral', false, 2), ('C', 'design the processing plant', false, 3), ('D', 'set out the measures to prevent, reduce and monitor environmental impacts', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '''Dead rent'' in a mining lease is', null, 'Dead rent is a minimum annual payment, normally payable when royalty falls below it, which discourages holding idle leases.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'N15', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'royalty paid on minerals that are not sold', false, 1), ('B', 'a minimum fixed annual payment due whether or not the mine produces', true, 2), ('C', 'rent for the workers'' housing', false, 3), ('D', 'a fine for an accident', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Regulations (rules) made under a mining Act', null, 'Subordinate legislation gets its authority from the parent Act and cannot go beyond it.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'N16', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'must be consistent with the Act under which they are made', true, 1), ('B', 'can override the Act', false, 2), ('C', 'apply only to foreign companies', false, 3), ('D', 'do not have legal force', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'When a misfire is suspected after a blast, the blaster should', null, 'A hang-fire may explode late, so nobody returns before the waiting time; misfires are then treated by a competent blaster.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'N17', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'let the excavator dig out the muck', false, 1), ('B', 'drill out the charge immediately', false, 2), ('C', 'go to the face at once to check', false, 3), ('D', 'not approach the face until the prescribed waiting time has passed, then inspect and deal with it safely', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The main purpose of limiting working hours and giving rest intervals to mine workers is to', null, 'Fatigue reduces alertness and raises accident risk, so hours of work and rest breaks are controlled.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'N18', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'shorten the life of the mine', false, 1), ('B', 'reduce fatigue and fatigue-related accidents', true, 2), ('C', 'increase overtime', false, 3), ('D', 'reduce the wage bill', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'In bench blasting, explain the terms burden, spacing, stemming and sub-drilling, and state why each is important.', 'Burden is the distance from a blast hole to the nearest free face (or between rows). It decides how much rock each hole must break: too large a burden gives poor fragmentation, toes and boulders; too small a burden lets gas escape through the face, causing fly rock and air blast.
Spacing is the distance between adjacent holes in the same row, usually 1 to 1.5 times the burden. It controls how evenly the rock between holes is broken and the size of the fragments.
Stemming is inert material, such as drill cuttings or crushed stone, placed in the upper part of the hole above the charge, usually about 0.7-1 times the burden in length. It confines the explosive gases so that their energy breaks rock instead of escaping, and reduces fly rock, air blast and noise.
Sub-drilling is the length a hole is drilled below the planned bench floor, usually about 0.3 times the burden. It makes the blast break the rock at floor level, giving a level floor without toes, which helps loading and the next bench.', null, '[{"point": "Burden: distance from the hole to the free face (or between rows); too large - poor fragmentation, toe, fly rock from collar; too small - fly rock, air blast", "marks": 1.5}, {"point": "Spacing: distance between holes in a row (usually 1-1.5 x burden); controls fragment size and even breakage", "marks": 1}, {"point": "Stemming: inert material (drill cuttings/ crushed stone) in the top of the hole (about 0.7-1 x burden); confines gases, reduces fly rock and air blast", "marks": 1.25}, {"point": "Sub-drilling: drilling below the bench floor (about 0.3 x burden); breaks the toe to give a level floor", "marks": 1.25}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'S5', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S5';
commit;

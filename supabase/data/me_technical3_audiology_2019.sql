-- ME Paper III (Technical, Audiology and Speech Language Pathology): BCSE 2019, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'audiology-and-speech-language-pathology', 'Audiology and Speech Language Pathology' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'audiology') is null then raise exception 'unknown specialisation audiology'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following describes best for the sound /s/ ?', null, '/s/ is a voiceless alveolar fricative.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'audiology-and-speech-language-pathology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Audiology and Speech Language Pathology): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Audiology and Speech Language Pathology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'audiology'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'dental plosive', false, 1), ('B', 'affricate consonant', false, 2), ('C', 'fricative consonant', true, 3), ('D', 'voiced consonant', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Format of words and phrases to construct a sentence in speech is known as ____________ skills.', null, 'Syntax is the rule system for ordering words and phrases into sentences.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'audiology-and-speech-language-pathology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Audiology and Speech Language Pathology): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Audiology and Speech Language Pathology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'audiology'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'pragmatics', false, 1), ('B', 'syntax', true, 2), ('C', 'prelinguistics', false, 3), ('D', 'semantics', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which cranial nerve is affected by an acoustic neuroma?', null, 'Acoustic neuroma (vestibular schwannoma) arises from the vestibular part of the VIII (vestibulocochlear) nerve.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'audiology-and-speech-language-pathology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Audiology and Speech Language Pathology): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Audiology and Speech Language Pathology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'audiology'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'VII', false, 1), ('B', 'VIII', true, 2), ('C', 'X', false, 3), ('D', 'VI', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Melodic intonation therapy (MIT) aims to', null, 'MIT uses exaggerated melody (intoned/ sung phrases with hand tapping) and gradually fades the melody so that intoned phrases become normal speech.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'audiology-and-speech-language-pathology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Audiology and Speech Language Pathology): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Audiology and Speech Language Pathology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'audiology'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'emphasize melodic pattern of speech.', false, 1), ('B', 'speak with tapping feet.', false, 2), ('C', 'both (a) and (b)', true, 3), ('D', 'convert singing into speech.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Noise induced hearing loss is diagnosed when', null, 'NIHL typically shows a notch at 4 kHz (3-6 kHz) with recovery at 8 kHz.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'audiology-and-speech-language-pathology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Audiology and Speech Language Pathology): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Audiology and Speech Language Pathology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'audiology'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'audiogram shows 4 KHz notch.', true, 1), ('B', 'audiogram shows 2 KHz notch.', false, 2), ('C', 'audiogram shows 6 KHz notch.', false, 3), ('D', 'None of the above.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Type A Tympanogram is always associated with', null, 'Type A (normal peak and pressure) indicates normal middle ear and tympanic membrane mobility.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'audiology-and-speech-language-pathology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Audiology and Speech Language Pathology): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Audiology and Speech Language Pathology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'audiology'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ossicles.', false, 1), ('B', 'All of the above.', false, 2), ('C', 'fluid in the cochlea.', false, 3), ('D', 'normal tympanic membrane.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Basal Part of cochlea is responsible for hearing sounds at', null, 'Tonotopy: the narrow, stiff base of the basilar membrane responds to high frequencies.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'audiology-and-speech-language-pathology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Audiology and Speech Language Pathology): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Audiology and Speech Language Pathology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'audiology'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'high frequencies.', true, 1), ('B', 'mid frequencies.', false, 2), ('C', 'None of the above.', false, 3), ('D', 'low frequencies.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Biological mechanisms of noise induced hearing loss is', null, 'Noise damages the outer hair cells first (metabolic and mechanical injury, stereocilia damage); inner hair cells are affected later.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'audiology-and-speech-language-pathology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Audiology and Speech Language Pathology): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Audiology and Speech Language Pathology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'audiology'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'damage of inner hair cells.', false, 1), ('B', 'damage of outer hair cells.', true, 2), ('C', 'damage of basal part of cochlea.', false, 3), ('D', 'demage of apex part of cochlea.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Vocal cord nodule is also known as', null, 'Vocal nodules are called singer''s (or screamer''s) nodules, from voice misuse/ overuse.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'audiology-and-speech-language-pathology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Audiology and Speech Language Pathology): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Audiology and Speech Language Pathology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'audiology'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'whisperers nodule.', false, 1), ('B', 'readers nodule.', false, 2), ('C', 'cheer leaders nodule.', false, 3), ('D', 'singers nodule.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Pema Lhamo, 7 years old female has been referred for the hearing test. She is brought with the complaint of being inactive in the classroom. She is usually found staying blank in the classroom and her academic performance is found to be average. She had been treated for sinus infection for last 8 months. Copy of her audiogram is shown below.

If you happen to administer impedance audiometry for Pema lhamo, which of the following results defines her situation?', null, 'Months of sinus infection and a low-frequency conductive loss with normal bone conduction suggest bilateral middle ear effusion: flat type B tympanograms with absent ipsilateral and contralateral reflexes.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'audiology-and-speech-language-pathology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Audiology and Speech Language Pathology): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Audiology and Speech Language Pathology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'audiology'), '/papers/me/tech3-aud-2019-audiogram.png')
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Bilateral A tympanogram with no contra reflexes.', false, 1), ('B', 'Bilateral B tympanogram with no ipsi reflexes.', false, 2), ('C', 'Bilateral B tympanogram with no ipsi and contra reflexes.', true, 3), ('D', 'Bilateral As tympanogram with no ipsi and contra reflexes.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'AC masking is needed when', null, 'Mask for air conduction when the test ear''s AC threshold exceeds the non-test ear''s BC threshold by the interaural attenuation (about 40 dB for supra-aural earphones).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'audiology-and-speech-language-pathology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Audiology and Speech Language Pathology): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Audiology and Speech Language Pathology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'audiology'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'difference in AC of TE and AC of NTE exceeds more than 40dBHL.', false, 1), ('B', 'difference in BC of TE and BC of NTE exceeds more than 40dBHL.', false, 2), ('C', 'None of the above.', false, 3), ('D', 'difference in AC of TE and BC of NTE exceeds more than 40dBHL.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Non organic hearing loss is seen in', null, 'Non-organic (functional) hearing loss includes malingering (deliberate exaggeration).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'audiology-and-speech-language-pathology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Audiology and Speech Language Pathology): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Audiology and Speech Language Pathology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'audiology'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'malingering.', true, 1), ('B', 'acute suppurative otitis media.', false, 2), ('C', 'sensorineural hearing loss.', false, 3), ('D', 'chronic suppurative otitis media.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Tinnitus is the perception of noise or ringing in the ears. Following are the common causes of tinnitus EXCEPT', null, 'Presbycusis, noise, ototoxic drugs and hypertension are recognised causes; dehydration is not a common cause.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'audiology-and-speech-language-pathology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Audiology and Speech Language Pathology): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Audiology and Speech Language Pathology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'audiology'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'hypertension', false, 1), ('B', 'dehydration', true, 2), ('C', 'ototoxicity', false, 3), ('D', 'presbycusis and NIHL', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Briefly discuss the different types of hearing loss.', 'Hearing loss is classified by the part of the auditory system affected. 1) Conductive hearing loss: the problem is in the outer or middle ear, so sound is not carried efficiently to the cochlea. Air-conduction thresholds are raised while bone conduction is normal, giving an air-bone gap; the loss rarely exceeds about 60 dB. Rinne is negative and Weber lateralises to the affected ear. Causes: wax, foreign body, otitis externa, atresia, perforation, otitis media with effusion, chronic suppurative otitis media, otosclerosis and ossicular discontinuity. It is often treatable medically or surgically, and bone conduction aids help. 2) Sensorineural hearing loss: the lesion is in the cochlea (sensory - hair cell damage) or the auditory nerve (neural/ retrocochlear). Air and bone thresholds are raised equally with no gap; Rinne is positive and Weber goes to the better ear; recruitment occurs in cochlear loss and poor speech discrimination or rollover in neural loss. Causes: ageing (presbycusis), noise, ototoxic drugs, genetic and congenital causes (rubella, CMV), meningitis, Ménière''s disease, sudden SNHL, head injury and acoustic neuroma. It is usually permanent and managed with hearing aids or cochlear implants. 3) Mixed hearing loss: a conductive and a sensorineural component together - bone conduction is raised and there is also an air-bone gap, e.g. chronic otitis media with cochlear involvement or advanced otosclerosis. 4) Other types: central hearing loss/ central auditory processing disorder (difficulty processing sound despite normal thresholds, lesions of brainstem or cortex); auditory neuropathy spectrum disorder (OAEs present but ABR absent or abnormal); and functional (non-organic) hearing loss, where the reported loss is not explained by organic pathology. Hearing loss is also described by degree (mild to profound), laterality (unilateral/ bilateral), onset (congenital or acquired, prelingual or postlingual), configuration (flat, sloping, rising, notched) and course (sudden, progressive, fluctuating).', null, '[{"point": "Conductive: lesion in outer/ middle ear; BC normal, AC raised, air-bone gap ≥ 10-15 dB; causes wax, OME/ CSOM, perforation, otosclerosis, atresia; Rinne negative, Weber to affected ear; often medically/ surgically treatable", "marks": 1.5}, {"point": "Sensorineural: cochlea (sensory) or VIII nerve/ retrocochlear (neural); AC and BC both raised, no gap; causes presbycusis, noise, ototoxic drugs, meningitis, genetic, Ménière''s, acoustic neuroma; Rinne positive, Weber to better ear; usually permanent - hearing aids/ CI", "marks": 1.5}, {"point": "Mixed: both components - BC raised plus air-bone gap (e.g. CSOM with cochlear damage, advanced otosclerosis)", "marks": 1}, {"point": "Others: central auditory processing disorder, functional/ non-organic loss, auditory neuropathy spectrum disorder; also classified by degree, onset (congenital/ acquired), laterality and configuration", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'audiology-and-speech-language-pathology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Audiology and Speech Language Pathology): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Audiology and Speech Language Pathology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'audiology'), null)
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
  values ('ME', 'mcq', 'Hypernasal speech with audible nasal emission in a child after cleft palate repair most strongly suggests', null, 'If the velum cannot close the nasopharynx, air and sound escape through the nose; enlarged adenoids cause hyponasality.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'audiology-and-speech-language-pathology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Audiology and Speech Language Pathology): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'audiology'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'laryngeal web', false, 1), ('B', 'enlarged adenoids', false, 2), ('C', 'velopharyngeal insufficiency', true, 3), ('D', 'vocal fold nodules', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A lesion of the left angular gyrus (Brodmann area 39) is classically associated with', null, 'The angular gyrus links visual word forms with language; damage causes loss of reading and writing (part of Gerstmann''s features).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'audiology-and-speech-language-pathology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Audiology and Speech Language Pathology): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'audiology'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'alexia with agraphia', true, 1), ('B', 'hypokinetic dysarthria', false, 2), ('C', 'apraxia of speech', false, 3), ('D', 'spasmodic dysphonia', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The scala media is separated from the scala tympani by the', null, 'Reissner''s (vestibular) membrane separates scala vestibuli from scala media; the basilar membrane, carrying the organ of Corti, separates scala media from scala tympani.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'audiology-and-speech-language-pathology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Audiology and Speech Language Pathology): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'audiology'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'spiral ligament', false, 1), ('B', 'tectorial membrane', false, 2), ('C', 'Reissner''s membrane', false, 3), ('D', 'basilar membrane', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Central masking refers to', null, 'Even when noise does not cross over, masking in one ear raises the threshold of the other ear slightly through central (efferent) pathways.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'audiology-and-speech-language-pathology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Audiology and Speech Language Pathology): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'audiology'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'the noise level needed to mask a pure tone exactly', false, 1), ('B', 'a small threshold shift (about 5 dB) in the test ear when masking noise is put in the non-test ear', true, 2), ('C', 'masking of high frequencies by low-frequency noise', false, 3), ('D', 'masking noise crossing over to the test ear by bone conduction', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The commonest single gene cause of congenital non-syndromic sensorineural hearing loss in many populations is a mutation in', null, 'GJB2 (connexin 26) mutations cause a large share of autosomal recessive non-syndromic deafness (DFNB1); COL4A5 is Alport, PAX3 is Waardenburg, MYO7A is Usher 1B.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'audiology-and-speech-language-pathology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: NIH MedlinePlus Genetics, GJB2 gene https://medlineplus.gov/genetics/gene/gjb2/"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Audiology and Speech Language Pathology): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'audiology'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'COL4A5', false, 1), ('B', 'PAX3', false, 2), ('C', 'MYO7A', false, 3), ('D', 'GJB2 (connexin 26)', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Fibres of the auditory (cochlear) nerve make their first synapse in the', null, 'Every auditory nerve fibre ends in the cochlear nucleus of the brainstem; the pathway then goes to the superior olive, lateral lemniscus, inferior colliculus, medial geniculate and cortex.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'audiology-and-speech-language-pathology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Audiology and Speech Language Pathology): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'audiology'), null)
  returning id
)
insert into me_q select 'N6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'cochlear nucleus', true, 1), ('B', 'inferior colliculus', false, 2), ('C', 'superior olivary complex', false, 3), ('D', 'medial geniculate body', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In DSM-5, the symptoms of autism spectrum disorder are grouped into', null, 'DSM-5 (2013) merged the DSM-IV subtypes into one spectrum with two symptom domains and severity levels.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'audiology-and-speech-language-pathology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: CDC, Clinical testing and diagnosis for autism spectrum disorder (DSM-5 criteria) https://www.cdc.gov/autism/hcp/diagnosis/"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Audiology and Speech Language Pathology): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'audiology'), null)
  returning id
)
insert into me_q select 'N7', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'two domains: social communication/ interaction, and restricted, repetitive behaviours', true, 1), ('B', 'a single domain of language delay', false, 2), ('C', 'four separate disorders including Asperger''s disorder', false, 3), ('D', 'three domains: language, social and cognitive', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A parent-report screening tool for autism risk in toddlers aged 16-30 months is', null, 'The Modified Checklist for Autism in Toddlers, Revised with Follow-Up screens for autism; SSI-4 rates stuttering, GRBAS rates voice, BNT tests naming.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'audiology-and-speech-language-pathology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: M-CHAT official site https://mchatscreen.com/"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Audiology and Speech Language Pathology): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'audiology'), null)
  returning id
)
insert into me_q select 'N8', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'GRBAS', false, 1), ('B', 'SSI-4', false, 2), ('C', 'M-CHAT-R/F', true, 3), ('D', 'Boston Naming Test', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '''Rollover'' of the performance-intensity function for phonetically balanced words (PI-PB) suggests', null, 'A marked fall in word recognition at high levels after the maximum score (rollover index above about 0.45) points to an VIII nerve/ brainstem lesion.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'audiology-and-speech-language-pathology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Audiology and Speech Language Pathology): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'audiology'), null)
  returning id
)
insert into me_q select 'N9', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'normal hearing', false, 1), ('B', 'a retrocochlear lesion', true, 2), ('C', 'a cochlear (outer hair cell) loss only', false, 3), ('D', 'a conductive hearing loss', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Under the Joint Committee on Infant Hearing ''1-3-6'' goals, newborn hearing screening should be completed by', null, 'Screen by 1 month, diagnose by 3 months and begin intervention by 6 months (JCIH 2019 encourages 1-2-3 where possible).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'audiology-and-speech-language-pathology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: JCIH Year 2019 Position Statement https://digitalcommons.usu.edu/jehdi/vol4/iss2/1/"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Audiology and Speech Language Pathology): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'audiology'), null)
  returning id
)
insert into me_q select 'N10', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '3 months of age', false, 1), ('B', '12 months of age', false, 2), ('C', '1 month of age', true, 3), ('D', '6 months of age', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Air-conduction thresholds of 40 dB HL with bone-conduction thresholds of 5 dB HL at the same frequencies indicate', null, 'Normal bone conduction with an air-bone gap (here 35 dB) means the loss is in the outer or middle ear.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'audiology-and-speech-language-pathology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Audiology and Speech Language Pathology): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'audiology'), null)
  returning id
)
insert into me_q select 'N11', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'a mixed hearing loss', false, 1), ('B', 'a sensorineural hearing loss', false, 2), ('C', 'a functional hearing loss', false, 3), ('D', 'a conductive hearing loss', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In the Marx classification of microtia, a small vestige of soft tissue (''peanut ear'') with an absent or stenotic canal is', null, 'Grade I: small ear with most structures; II: some structures missing; III: small peanut-shaped vestige; IV: anotia.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'audiology-and-speech-language-pathology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Audiology and Speech Language Pathology): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'audiology'), null)
  returning id
)
insert into me_q select 'N12', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'grade I', false, 1), ('B', 'grade IV', false, 2), ('C', 'grade II', false, 3), ('D', 'grade III', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Distortion product otoacoustic emissions in humans are usually measured at the frequency', null, 'Two primary tones f1 and f2 (f2/f1 about 1.2) produce the largest distortion product at 2f1 - f2.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'audiology-and-speech-language-pathology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Audiology and Speech Language Pathology): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'audiology'), null)
  returning id
)
insert into me_q select 'N13', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2f2 + f1', false, 1), ('B', 'f1 + f2', false, 2), ('C', '2f1 - f2', true, 3), ('D', 'f2 - f1', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a cochlear implant, signals from the external speech processor reach the internal receiver-stimulator by', null, 'The transmitting coil, held by a magnet, sends power and coded signals through the intact skin to the implanted receiver, which drives the electrode array.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'audiology-and-speech-language-pathology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Audiology and Speech Language Pathology): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'audiology'), null)
  returning id
)
insert into me_q select 'N14', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'radio-frequency (electromagnetic) transmission across the skin', true, 1), ('B', 'an acoustic tube into the ear canal', false, 2), ('C', 'bone conduction through the skull', false, 3), ('D', 'a wire passing through the tympanic membrane', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A ''false negative'' Rinne test (bone conduction heard louder than air conduction although the ear has no conductive loss) occurs in', null, 'The bone-conducted tone is heard by the other (good) cochlea, so BC seems better than AC in the dead ear; masking or Weber testing reveals it.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'audiology-and-speech-language-pathology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Audiology and Speech Language Pathology): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'audiology'), null)
  returning id
)
insert into me_q select 'N15', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'bilateral normal hearing', false, 1), ('B', 'severe or total unilateral sensorineural hearing loss', true, 2), ('C', 'mild presbycusis', false, 3), ('D', 'bilateral symmetrical noise-induced hearing loss', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The average fundamental frequency of an adult male speaking voice is about', null, 'Typical speaking F0 is about 100-130 Hz in men, about 200-230 Hz in women and higher in children.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'audiology-and-speech-language-pathology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Audiology and Speech Language Pathology): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'audiology'), null)
  returning id
)
insert into me_q select 'N16', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '120 Hz', true, 1), ('B', '220 Hz', false, 2), ('C', '60 Hz', false, 3), ('D', '300 Hz', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The only intrinsic laryngeal muscle that abducts (opens) the vocal folds is the', null, 'The posterior cricoarytenoid rotates the arytenoids outward; the lateral cricoarytenoid and interarytenoids adduct, the thyroarytenoid shortens and relaxes the folds.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'audiology-and-speech-language-pathology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Audiology and Speech Language Pathology): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'audiology'), null)
  returning id
)
insert into me_q select 'N17', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'interarytenoid', false, 1), ('B', 'posterior cricoarytenoid', true, 2), ('C', 'thyroarytenoid', false, 3), ('D', 'lateral cricoarytenoid', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N17';
insert into public.question_appearances (question_id, year, note) select q.id, 2019, 'Also asked in BCSE 2019 Main Examination, Technical Paper III, Audiology and Speech Language Pathology (2019 MCQ 3)' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'audiology') and q.ai_review->'source'->>'year' = '2022' and strpos(q.stem, 'area number responsible for motor speech function is') > 0 on conflict do nothing;
insert into public.question_appearances (question_id, year, note) select q.id, 2019, 'Also asked in BCSE 2019 Main Examination, Technical Paper III, Audiology and Speech Language Pathology (2019 MCQ 6)' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'audiology') and q.ai_review->'source'->>'year' = '2020' and strpos(q.stem, 'Sound energy is converted to electrical impulses at') > 0 on conflict do nothing;
insert into public.question_appearances (question_id, year, note) select q.id, 2019, 'Also asked in BCSE 2019 Main Examination, Technical Paper III, Audiology and Speech Language Pathology (2019 MCQ 7)' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'audiology') and q.ai_review->'source'->>'year' = '2020' and strpos(q.stem, 'Masking in pure tone audiometry test is done in order to') > 0 on conflict do nothing;
insert into public.question_appearances (question_id, year, note) select q.id, 2019, 'Also asked in BCSE 2019 Main Examination, Technical Paper III, Audiology and Speech Language Pathology (2019 MCQ 8)' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'audiology') and q.ai_review->'source'->>'year' = '2020' and strpos(q.stem, 'In otosclerosis, hearing loss audiogram shows bone conduction elevation at') > 0 on conflict do nothing;
insert into public.question_appearances (question_id, year, note) select q.id, 2019, 'Also asked in BCSE 2019 Main Examination, Technical Paper III, Audiology and Speech Language Pathology (2019 MCQ 12)' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'audiology') and q.ai_review->'source'->>'year' = '2020' and strpos(q.stem, 'Primary Auditory cortex is represented by Brodmann classification numbered') > 0 on conflict do nothing;
insert into public.question_appearances (question_id, year, note) select q.id, 2019, 'Also asked in BCSE 2019 Main Examination, Technical Paper III, Audiology and Speech Language Pathology (2019 MCQ 22)' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'audiology') and q.ai_review->'source'->>'year' = '2020' and strpos(q.stem, 'A child born with bilateral Atresia is brought to the Audiologist for consultation') > 0 on conflict do nothing;
insert into public.question_appearances (question_id, year, note) select q.id, 2019, 'Also asked in BCSE 2019 Main Examination, Technical Paper III, Audiology and Speech Language Pathology (2019 MCQ 23)' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'audiology') and q.ai_review->'source'->>'year' = '2020' and strpos(q.stem, 'The accuracy of hearing screening test in correctly identifying those individuals') > 0 on conflict do nothing;
insert into public.question_appearances (question_id, year, note) select q.id, 2019, 'Also asked in BCSE 2019 Main Examination, Technical Paper III, Audiology and Speech Language Pathology (2019 MCQ 24)' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'audiology') and q.ai_review->'source'->>'year' = '2020' and strpos(q.stem, 'Which of the following will you choose for amplification for a person with bilateral') > 0 on conflict do nothing;
insert into public.question_appearances (question_id, year, note) select q.id, 2019, 'Also asked in BCSE 2019 Main Examination, Technical Paper III, Audiology and Speech Language Pathology (2019 MCQ 25)' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'audiology') and q.ai_review->'source'->>'year' = '2020' and strpos(q.stem, 'Phenomenon known as paracusis of willis is') > 0 on conflict do nothing;
insert into public.question_appearances (question_id, year, note) select q.id, 2019, 'Also asked in BCSE 2019 Main Examination, Technical Paper III, Audiology and Speech Language Pathology (2019 MCQ 26)' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'audiology') and q.ai_review->'source'->>'year' = '2020' and strpos(q.stem, 'The colour of the normal vocal cords is') > 0 on conflict do nothing;
insert into public.question_appearances (question_id, year, note) select q.id, 2019, 'Also asked in BCSE 2019 Main Examination, Technical Paper III, Audiology and Speech Language Pathology (2019 MCQ 27)' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'audiology') and q.ai_review->'source'->>'year' = '2020' and strpos(q.stem, 'The cranial nerve concerned with vocal cord movement is') > 0 on conflict do nothing;
insert into public.question_appearances (question_id, year, note) select q.id, 2019, 'Also asked in BCSE 2019 Main Examination, Technical Paper III, Audiology and Speech Language Pathology (2019 short answer 2)' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'audiology') and q.ai_review->'source'->>'year' = '2021' and strpos(q.stem, 'How will you describe eustachian tube dysfunction? What test will you administer') > 0 on conflict do nothing;
insert into public.question_appearances (question_id, year, note) select q.id, 2019, 'Also asked in BCSE 2019 Main Examination, Technical Paper III, Audiology and Speech Language Pathology (2019 short answer 3)' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'audiology') and q.ai_review->'source'->>'year' = '2021' and strpos(q.stem, 'What is the main difference between vowel and consonants? Elaborate consonants') > 0 on conflict do nothing;
insert into public.question_appearances (question_id, year, note) select q.id, 2019, 'Also asked in BCSE 2019 Main Examination, Technical Paper III, Audiology and Speech Language Pathology (2019 short answer 4)' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'audiology') and q.ai_review->'source'->>'year' = '2021' and strpos(q.stem, 'Describe and explain middle ear conditions using the graph below.') > 0 on conflict do nothing;
insert into public.question_appearances (question_id, year, note) select q.id, 2019, 'Also asked in BCSE 2019 Main Examination, Technical Paper III, Audiology and Speech Language Pathology (2019 Case I question 1)' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'audiology') and q.ai_review->'source'->>'year' = '2021' and strpos(q.stem, 'A 28-year-old female singer has developed gradual increase of hoarseness in her voice') > 0 on conflict do nothing;
insert into public.question_appearances (question_id, year, note) select q.id, 2019, 'Also asked in BCSE 2019 Main Examination, Technical Paper III, Audiology and Speech Language Pathology (2019 Case I question 2)' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'audiology') and q.ai_review->'source'->>'year' = '2021' and strpos(q.stem, 'A 44-years-old man working at the road division has come with the complaint') > 0 on conflict do nothing;
insert into public.question_appearances (question_id, year, note) select q.id, 2019, 'Also asked in BCSE 2019 Main Examination, Technical Paper III, Audiology and Speech Language Pathology (2019 Case I question 3)' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'audiology') and q.ai_review->'source'->>'year' = '2021' and strpos(q.stem, 'A 10-year-old girl is referred to you for review of her hearing aid and related services.') > 0 on conflict do nothing;
insert into public.question_appearances (question_id, year, note) select q.id, 2019, 'Also asked in BCSE 2019 Main Examination, Technical Paper III, Audiology and Speech Language Pathology (2019 Case I question 4)' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'audiology') and q.ai_review->'source'->>'year' = '2021' and strpos(q.stem, 'A 36-month-old baby boy has been brought to you by her mother for consultation of') > 0 on conflict do nothing;
insert into public.question_appearances (question_id, year, note) select q.id, 2019, 'Also asked in BCSE 2019 Main Examination, Technical Paper III, Audiology and Speech Language Pathology (2019 Case I question 5)' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'audiology') and q.ai_review->'source'->>'year' = '2021' and strpos(q.stem, 'A 19-year-old male was escorted by police for the hearing assessment.') > 0 on conflict do nothing;
insert into public.question_appearances (question_id, year, note) select q.id, 2019, 'Also asked in BCSE 2019 Main Examination, Technical Paper III, Audiology and Speech Language Pathology (2019 Case I question 5)' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'audiology') and q.ai_review->'source'->>'year' = '2022' and strpos(q.stem, 'A 22-years-old male was escorted by police for the hearing assessment.') > 0 on conflict do nothing;
insert into public.question_appearances (question_id, year, note) select q.id, 2019, 'Also asked in BCSE 2019 Main Examination, Technical Paper III, Audiology and Speech Language Pathology (2019 Case II question 1)' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'audiology') and q.ai_review->'source'->>'year' = '2021' and strpos(q.stem, 'A 53-years-old laryngectomee has visited the ENT specialist after undergoing total') > 0 on conflict do nothing;
insert into public.question_appearances (question_id, year, note) select q.id, 2019, 'Also asked in BCSE 2019 Main Examination, Technical Paper III, Audiology and Speech Language Pathology (2019 Case II question 2)' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'audiology') and q.ai_review->'source'->>'year' = '2021' and strpos(q.stem, 'A student has been brought to you with a complaint of not speaking fluently') > 0 on conflict do nothing;
insert into public.question_appearances (question_id, year, note) select q.id, 2019, 'Also asked in BCSE 2019 Main Examination, Technical Paper III, Audiology and Speech Language Pathology (2019 Case II question 3)' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'audiology') and q.ai_review->'source'->>'year' = '2021' and strpos(q.stem, 'Neonatologist has referred 1-month-old baby boy for the hearing assessment to you') > 0 on conflict do nothing;
insert into public.question_appearances (question_id, year, note) select q.id, 2019, 'Also asked in BCSE 2019 Main Examination, Technical Paper III, Audiology and Speech Language Pathology (2019 Case II question 4)' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'audiology') and q.ai_review->'source'->>'year' = '2021' and strpos(q.stem, '11-years-old male child has been brought to you with the complaint of attentive listening issue.') > 0 on conflict do nothing;
insert into public.question_appearances (question_id, year, note) select q.id, 2019, 'Also asked in BCSE 2019 Main Examination, Technical Paper III, Audiology and Speech Language Pathology (2019 Case II question 5)' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'audiology') and q.ai_review->'source'->>'year' = '2020' and strpos(q.stem, 'A 9-year-old female student has been brought to the speech therapy with the complaint') > 0 on conflict do nothing;
commit;

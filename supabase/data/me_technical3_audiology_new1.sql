-- ME Paper III (Technical, Audiology and Speech Language Pathology): new questions, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'audiology-and-speech-language-pathology', 'Audiology and Speech Language Pathology' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'audiology') is null then raise exception 'unknown specialisation audiology'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The real-ear-to-coupler difference (RECD) is measured mainly to', null, 'RECD converts 2-cc coupler values to the child''s own real-ear values, because a small canal gives a much higher SPL than the coupler.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'audiology-and-speech-language-pathology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ASHA, Hearing Aids (Practice Portal / public pages) https://www.asha.org/public/hearing/hearing-aids/ (standard textbook fact; page not opened)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Audiology and Speech Language Pathology): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'audiology'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'fit hearing aids accurately in infants and young children with small ear canals', true, 1), ('B', 'calibrate a bone vibrator', false, 2), ('C', 'measure the stapedial reflex threshold', false, 3), ('D', 'find the speech recognition threshold', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a hearing aid with wide dynamic range compression, the input rises from 50 to 80 dB SPL and the output rises from 90 to 100 dB SPL. The compression ratio is', null, 'Compression ratio = change in input / change in output = 30 dB / 10 dB = 3:1.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'audiology-and-speech-language-pathology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Audiology and Speech Language Pathology): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'audiology'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '10:1', false, 1), ('B', '1:3', false, 2), ('C', '1:1', false, 3), ('D', '3:1', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A CROS (contralateral routing of signal) hearing aid is mainly fitted for a person with', null, 'CROS picks up sound on the poor side and sends it to the good ear, removing the head-shadow effect in single-sided deafness.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'audiology-and-speech-language-pathology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ASHA, Hearing Aids (Practice Portal / public pages) https://www.asha.org/public/hearing/hearing-aids/ (standard textbook fact; page not opened)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Audiology and Speech Language Pathology): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'audiology'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'bilateral normal hearing with tinnitus', false, 1), ('B', 'an unaidable (dead) ear on one side and normal hearing in the other ear', true, 2), ('C', 'bilateral profound loss in both ears', false, 3), ('D', 'bilateral mild conductive hearing loss', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In cochlear implant surgery, the electrode array is normally inserted into the', null, 'The array is placed through the round window or a cochleostomy into the scala tympani, close to the spiral ganglion cells.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'audiology-and-speech-language-pathology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: NIDCD, Cochlear Implants https://www.nidcd.nih.gov/health/cochlear-implants (standard textbook fact; page not opened)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Audiology and Speech Language Pathology): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'audiology'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'scala vestibuli', false, 1), ('B', 'internal auditory canal', false, 2), ('C', 'scala media', false, 3), ('D', 'scala tympani', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'An auditory brainstem implant (ABI) is the usual choice instead of a cochlear implant in', null, 'When the cochlear nerve is absent or destroyed, the ABI stimulates the cochlear nucleus in the brainstem directly.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'audiology-and-speech-language-pathology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: NIDCD, Cochlear Implants https://www.nidcd.nih.gov/health/cochlear-implants (standard textbook fact; page not opened)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Audiology and Speech Language Pathology): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'audiology'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'presbycusis with mild loss', false, 1), ('B', 'otitis media with effusion', false, 2), ('C', 'neurofibromatosis type 2 with bilateral vestibular schwannomas removed, or absent cochlear nerves', true, 3), ('D', 'unilateral mild noise-induced loss', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is an example of OBJECTIVE tinnitus?', null, 'Objective tinnitus is a real body sound (vascular or muscular) that an examiner can hear or record; the others are subjective.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'audiology-and-speech-language-pathology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Audiology and Speech Language Pathology): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'audiology'), null)
  returning id
)
insert into me_q select 'N6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Tinnitus in age-related hearing loss', false, 1), ('B', 'Pulsatile tinnitus from a glomus tympanicum tumour that the examiner can also hear', true, 2), ('C', 'High-pitched ringing after loud music', false, 3), ('D', 'Roaring tinnitus in Meniere''s disease', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Epley (canalith repositioning) manoeuvre is used to treat', null, 'Epley moves free otoconia out of the posterior canal into the utricle; it is the standard treatment of posterior-canal BPPV.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'audiology-and-speech-language-pathology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ASHA Practice Portal / VeDA, Vestibular testing and BPPV https://vestibular.org/article/diagnosis-treatment/types-of-vestibular-disorders/benign-paroxysmal-positional-vertigo-bppv/ (standard textbook fact; page not opened)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Audiology and Speech Language Pathology): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'audiology'), null)
  returning id
)
insert into me_q select 'N7', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'vestibular migraine', false, 1), ('B', 'bilateral vestibular hypofunction', false, 2), ('C', 'vestibular schwannoma', false, 3), ('D', 'benign paroxysmal positional vertigo of the posterior semicircular canal', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The cervical vestibular evoked myogenic potential (cVEMP), recorded from the sternocleidomastoid muscle, mainly tests the', null, 'cVEMP is a sacculo-collic reflex carried by the inferior vestibular nerve; the ocular VEMP reflects mainly the utricle.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'audiology-and-speech-language-pathology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ASHA Practice Portal / VeDA, Vestibular testing and BPPV https://vestibular.org/article/diagnosis-treatment/types-of-vestibular-disorders/benign-paroxysmal-positional-vertigo-bppv/ (standard textbook fact; page not opened)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Audiology and Speech Language Pathology): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'audiology'), null)
  returning id
)
insert into me_q select 'N8', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'cochlea and cochlear nerve', false, 1), ('B', 'lateral semicircular canal and superior vestibular nerve', false, 2), ('C', 'utricle and facial nerve', false, 3), ('D', 'saccule and inferior vestibular nerve', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'During bithermal caloric testing, warm water in the RIGHT ear of a normal person produces nystagmus whose fast phase beats towards the', null, 'COWS: Cold - Opposite, Warm - Same; warm irrigation beats towards the irrigated ear.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'audiology-and-speech-language-pathology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Audiology and Speech Language Pathology): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'audiology'), null)
  returning id
)
insert into me_q select 'N9', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'upward direction only', false, 1), ('B', 'right ear', true, 2), ('C', 'no direction (no nystagmus)', false, 3), ('D', 'left ear', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The minimum interaural attenuation usually assumed for bone-conduction testing is about', null, 'A bone vibrator sets the whole skull vibrating, so both cochleae are stimulated almost equally; interaural attenuation is taken as 0 dB.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'audiology-and-speech-language-pathology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Audiology and Speech Language Pathology): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'audiology'), null)
  returning id
)
insert into me_q select 'N10', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '40 dB', false, 1), ('B', '70 dB', false, 2), ('C', '0 dB', true, 3), ('D', '55 dB', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'For tympanometry in an infant younger than about 6 months, the recommended probe tone is', null, 'A 226 Hz probe can give normal-looking tracings in young infants with fluid; a 1000 Hz probe tone is recommended below about 6 months.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'audiology-and-speech-language-pathology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Joint Committee on Infant Hearing, Year 2019 Position Statement, Journal of Early Hearing Detection and Intervention 4(2) https://digitalcommons.usu.edu/jehdi/vol4/iss2/1/ (page not opened)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Audiology and Speech Language Pathology): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'audiology'), null)
  returning id
)
insert into me_q select 'N11', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '125 Hz', false, 1), ('B', '1000 Hz', true, 2), ('C', '226 Hz', false, 3), ('D', '4000 Hz', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Acoustic reflex decay of more than 50% within 10 seconds for a 500 or 1000 Hz tone presented 10 dB above the reflex threshold suggests', null, 'Rapid adaptation of the stapedial reflex is a classic sign of an auditory nerve lesion such as vestibular schwannoma.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'audiology-and-speech-language-pathology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Audiology and Speech Language Pathology): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'audiology'), null)
  returning id
)
insert into me_q select 'N12', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'otosclerosis', false, 1), ('B', 'a retrocochlear (eighth nerve) lesion', true, 2), ('C', 'a cochlear lesion with recruitment', false, 3), ('D', 'normal hearing', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Present otoacoustic emissions and/or cochlear microphonic with an absent or grossly abnormal ABR is the typical pattern of', null, 'In ANSD the outer hair cells work (OAE/CM present) but neural synchrony is poor, so the ABR is absent or abnormal.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'audiology-and-speech-language-pathology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ASHA Practice Portal, Auditory neuropathy spectrum disorder (part of Permanent Childhood Hearing Loss) https://www.asha.org/practice-portal/clinical-topics/permanent-childhood-hearing-loss/ (page not opened)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Audiology and Speech Language Pathology): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'audiology'), null)
  returning id
)
insert into me_q select 'N13', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'auditory neuropathy spectrum disorder', true, 1), ('B', 'otosclerosis', false, 2), ('C', 'otitis media with effusion', false, 3), ('D', 'noise-induced hearing loss', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Wave V of the auditory brainstem response is generated mainly at the', null, 'Wave I comes from the distal eighth nerve, wave III from the cochlear nucleus/lower pons, and wave V from the lateral lemniscus/inferior colliculus.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'audiology-and-speech-language-pathology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Audiology and Speech Language Pathology): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'audiology'), null)
  returning id
)
insert into me_q select 'N14', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'auditory cortex', false, 1), ('B', 'lateral lemniscus as it ends in the inferior colliculus', true, 2), ('C', 'distal part of the auditory nerve', false, 3), ('D', 'medial geniculate body', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'According to the JCIH 2019 statement, babies admitted to the NICU for more than 5 days should be screened with', null, 'NICU babies are at higher risk of auditory neuropathy, which OAE screening alone would miss.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'audiology-and-speech-language-pathology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Joint Committee on Infant Hearing, Year 2019 Position Statement, Journal of Early Hearing Detection and Intervention 4(2) https://digitalcommons.usu.edu/jehdi/vol4/iss2/1/ (page not opened)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Audiology and Speech Language Pathology): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'audiology'), null)
  returning id
)
insert into me_q select 'N15', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'OAE alone', false, 1), ('B', 'behavioural observation audiometry', false, 2), ('C', 'automated ABR, so that auditory neuropathy is not missed', true, 3), ('D', 'tuning fork tests', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Conditioned play audiometry is most suitable for children aged about', null, 'From about 2 to 2.5 years the child can learn to do a game action (drop a block) each time the sound is heard.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'audiology-and-speech-language-pathology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Audiology and Speech Language Pathology): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'audiology'), null)
  returning id
)
insert into me_q select 'N16', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '0 to 6 months', false, 1), ('B', '2 to 5 years', true, 2), ('C', '12 to 18 years', false, 3), ('D', '6 to 12 months', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'If the distance from a sound source is doubled in a free field, the sound pressure level falls by about', null, 'By the inverse square law, intensity falls to one quarter when the distance doubles: 10 log(1/4) = -6 dB.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'audiology-and-speech-language-pathology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Audiology and Speech Language Pathology): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'audiology'), null)
  returning id
)
insert into me_q select 'N17', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '6 dB', true, 1), ('B', '20 dB', false, 2), ('C', '10 dB', false, 3), ('D', '3 dB', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The reference sound pressure for 0 dB SPL is', null, '0 dB SPL is defined at 20 micropascals, about the faintest pressure a normal young ear detects at 1 kHz.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'audiology-and-speech-language-pathology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Audiology and Speech Language Pathology): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'audiology'), null)
  returning id
)
insert into me_q select 'N18', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '0.0002 micropascals', false, 1), ('B', '20 micropascals', true, 2), ('C', '1 pascal', false, 3), ('D', '20 pascals', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The tensor tympani muscle is supplied by the', null, 'Tensor tympani comes from the first pharyngeal arch and is supplied by V3; stapedius is supplied by the facial nerve.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'audiology-and-speech-language-pathology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Audiology and Speech Language Pathology): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'audiology'), null)
  returning id
)
insert into me_q select 'N19', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'vagus nerve (X)', false, 1), ('B', 'glossopharyngeal nerve (IX)', false, 2), ('C', 'mandibular division of the trigeminal nerve (V3)', true, 3), ('D', 'facial nerve (VII)', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The positive endocochlear potential of about +80 mV in the scala media is produced mainly by the', null, 'The stria vascularis pumps potassium into the endolymph and creates the endocochlear potential that drives hair cell transduction.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'audiology-and-speech-language-pathology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Audiology and Speech Language Pathology): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'audiology'), null)
  returning id
)
insert into me_q select 'N20', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'inner hair cells', false, 1), ('B', 'Reissner''s membrane', false, 2), ('C', 'stria vascularis', true, 3), ('D', 'spiral ganglion', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Typically developing children usually begin to combine two words (for example ''more milk'') at about', null, 'First words come at about 12 months; two-word combinations appear between about 18 and 24 months, when vocabulary reaches roughly 50 words.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'audiology-and-speech-language-pathology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Audiology and Speech Language Pathology): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'audiology'), null)
  returning id
)
insert into me_q select 'N21', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '5 to 6 years', false, 1), ('B', '6 to 9 months', false, 2), ('C', '3 to 4 years', false, 3), ('D', '18 to 24 months', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Mean length of utterance (MLU), used to measure early grammatical development (Brown''s stages), is usually counted in', null, 'MLU is the total number of morphemes divided by the number of utterances in a language sample (usually 50-100 utterances).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'audiology-and-speech-language-pathology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Audiology and Speech Language Pathology): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'audiology'), null)
  returning id
)
insert into me_q select 'N22', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'phonemes', false, 1), ('B', 'sentences', false, 2), ('C', 'syllables', false, 3), ('D', 'morphemes', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Lidcombe Program is a', null, 'In the Lidcombe Program parents give verbal contingencies for stutter-free and stuttered speech under an SLP''s guidance.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'audiology-and-speech-language-pathology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Australian Stuttering Research Centre, The Lidcombe Program https://www.uts.edu.au/asrc/resources/lidcombe-program (page not opened)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Audiology and Speech Language Pathology): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'audiology'), null)
  returning id
)
insert into me_q select 'N23', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'parent-delivered behavioural treatment for stuttering in preschool children', true, 1), ('B', 'hearing aid fitting formula', false, 2), ('C', 'voice therapy for vocal nodules', false, 3), ('D', 'aphasia therapy using melody', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A fluency disorder with a rapid and/or irregular speech rate, collapsed or omitted syllables and often little awareness of the problem is', null, 'Cluttering differs from stuttering by its fast, irregular rate and the speaker''s poor awareness; there is usually little fear of speaking.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'audiology-and-speech-language-pathology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Audiology and Speech Language Pathology): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'audiology'), null)
  returning id
)
insert into me_q select 'N24', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'cluttering', true, 1), ('B', 'spasmodic dysphonia', false, 2), ('C', 'palilalia', false, 3), ('D', 'stuttering', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Lee Silverman Voice Treatment (LSVT LOUD) was developed mainly for people with', null, 'LSVT LOUD trains high-effort loud voice to overcome the reduced loudness (hypophonia) of hypokinetic dysarthria in Parkinson''s disease.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'audiology-and-speech-language-pathology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: LSVT Global, LSVT LOUD https://www.lsvtglobal.com/LSVTLoud (page not opened)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Audiology and Speech Language Pathology): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'audiology'), null)
  returning id
)
insert into me_q select 'N25', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'laryngeal cancer after laryngectomy', false, 1), ('B', 'puberphonia', false, 2), ('C', 'Parkinson''s disease', true, 3), ('D', 'vocal nodules in teachers', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Gutzmann''s pressure test (pressing the thyroid cartilage backwards to lower the pitch) is used in', null, 'Backward pressure on the thyroid prominence slackens the vocal folds and produces a lower voice, which is used to diagnose and treat puberphonia.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'audiology-and-speech-language-pathology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Audiology and Speech Language Pathology): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'audiology'), null)
  returning id
)
insert into me_q select 'N26', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'functional aphonia only', false, 1), ('B', 'laryngomalacia', false, 2), ('C', 'puberphonia (mutational falsetto)', true, 3), ('D', 'vocal fold paralysis', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Hyponasal (denasal) speech, where /m/ sounds like /b/, is most often caused by', null, 'Hyponasality means too little nasal resonance, usually from an obstruction in the nasopharynx or nose; the other options cause hypernasality.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'audiology-and-speech-language-pathology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Audiology and Speech Language Pathology): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'audiology'), null)
  returning id
)
insert into me_q select 'N27', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'enlarged adenoids or nasal obstruction', true, 1), ('B', 'an oronasal fistula', false, 2), ('C', 'a repaired cleft palate with a short velum', false, 3), ('D', 'velopharyngeal incompetence after adenoidectomy', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Excess and equal stress, irregular articulatory breakdowns and a ''drunken'', scanning speech are typical of', null, 'In the Mayo (Darley, Aronson and Brown) classification, ataxic dysarthria reflects poor timing and coordination from cerebellar damage.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'audiology-and-speech-language-pathology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Audiology and Speech Language Pathology): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'audiology'), null)
  returning id
)
insert into me_q select 'N28', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'hypokinetic dysarthria from Parkinson''s disease', false, 1), ('B', 'flaccid dysarthria from a lower motor neuron lesion', false, 2), ('C', 'spastic dysarthria from a bilateral upper motor neuron lesion', false, 3), ('D', 'ataxic dysarthria from a cerebellar lesion', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A patient has non-fluent speech with poor initiation but can repeat long sentences well, and comprehension is good. The most likely type is', null, 'Transcortical motor aphasia resembles Broca''s aphasia but repetition is preserved, because the perisylvian repetition pathway is spared.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'audiology-and-speech-language-pathology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Audiology and Speech Language Pathology): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'audiology'), null)
  returning id
)
insert into me_q select 'N29', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'global aphasia', false, 1), ('B', 'Broca''s aphasia', false, 2), ('C', 'conduction aphasia', false, 3), ('D', 'transcortical motor aphasia', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'On the Rosenbek penetration-aspiration scale, a score of 8 means that material', null, 'PAS 1 = no entry into the airway; 8 = aspiration below the vocal folds with no effort to eject, i.e. silent aspiration.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'audiology-and-speech-language-pathology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Rosenbek JC et al. (1996), A penetration-aspiration scale, Dysphagia 11:93-98 https://doi.org/10.1007/BF00417897 (page not opened)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Audiology and Speech Language Pathology): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'audiology'), null)
  returning id
)
insert into me_q select 'N30', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'passes below the vocal folds and the patient makes no effort to eject it (silent aspiration)', true, 1), ('B', 'does not enter the airway', false, 2), ('C', 'passes below the vocal folds and is coughed out of the airway', false, 3), ('D', 'enters the airway but stays above the vocal folds and is ejected', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Mendelsohn manoeuvre in dysphagia therapy aims to', null, 'The patient holds the larynx at its highest point for a few seconds mid-swallow, which keeps the upper oesophageal sphincter open longer.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'audiology-and-speech-language-pathology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Audiology and Speech Language Pathology): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'audiology'), null)
  returning id
)
insert into me_q select 'N31', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'prolong laryngeal elevation and upper oesophageal sphincter opening', true, 1), ('B', 'close the airway before the swallow by holding the breath only', false, 2), ('C', 'turn the head to the weaker side', false, 3), ('D', 'increase saliva production', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N31';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In Phase I of the Picture Exchange Communication System (PECS), the child learns to', null, 'Phase I teaches the physical exchange with full prompting; distance, discrimination and sentence structure come in later phases.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'audiology-and-speech-language-pathology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Pyramid Educational Consultants, PECS phases https://pecsusa.com/pecs/ (page not opened)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Audiology and Speech Language Pathology): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'audiology'), null)
  returning id
)
insert into me_q select 'N32', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'answer ''What do you see?''', false, 1), ('B', 'use a speech-generating device', false, 2), ('C', 'hand a single picture to a partner in exchange for a desired item', true, 3), ('D', 'build sentences such as ''I want cookie''', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N32';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Ling Six Sound Test uses the sounds', null, 'The six sounds cover the speech frequency range from low (/m/, /u/) to high (/sh/, /s/) and are used for quick daily checks of hearing aids and implants.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'audiology-and-speech-language-pathology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Audiology and Speech Language Pathology): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'audiology'), null)
  returning id
)
insert into me_q select 'N33', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '/m/, /u/, /a/, /i/, /sh/, /s/', true, 1), ('B', '/f/, /v/, /th/, /z/, /l/, /r/', false, 2), ('C', '/a/, /e/, /i/, /o/, /u/, /y/', false, 3), ('D', '/p/, /t/, /k/, /b/, /d/, /g/', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N33';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on hearing aids.

a) Name the basic components of a hearing aid and state the function of each. (3 marks)', 'a) A hearing aid is a small electro-acoustic amplifier. The microphone picks up sound and turns it into an electrical signal. The amplifier, which in modern aids is a digital signal processor, increases the signal and shapes it to the person''s hearing loss: it sets gain at each frequency, applies compression so soft sounds are audible and loud sounds are not uncomfortable, and reduces noise and feedback. The receiver (a tiny loudspeaker) turns the processed signal back into sound and delivers it into the ear canal. A battery (disposable or rechargeable) powers the circuit, and volume or programme controls and a programming link let the user and audiologist adjust it. An earmould, dome or tube carries the sound into the canal and keeps it sealed to prevent feedback.', null, '[{"point": "Microphone (changes sound into an electrical signal); amplifier / digital signal processor (increases and shapes the signal: gain, frequency response, compression, noise reduction, feedback control); receiver or loudspeaker (changes the signal back into sound in the ear canal); battery (power); controls / programming interface; earmould or dome / tubing (delivers sound and seals the ear) (3 marks)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'audiology-and-speech-language-pathology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ASHA, Hearing Aids (Practice Portal / public pages) https://www.asha.org/public/hearing/hearing-aids/ (standard textbook fact; page not opened)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Audiology and Speech Language Pathology): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-audnew1-ns1', 1, null, null, (select id from public.specialisations where code = 'audiology'), null)
  returning id
)
insert into me_q select 'NS1a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on hearing aids.

b) List four styles of hearing aid and give one advantage or limitation of any two. (2 marks)', 'b) Styles: body-worn aids; behind-the-ear (BTE) aids; receiver-in-canal (RIC) aids; in-the-ear (ITE), in-the-canal (ITC) and completely-in-canal (CIC) aids; bone-conduction and bone-anchored devices; CROS and BiCROS systems. For example, a BTE aid is powerful, durable and easy to handle and suits children (only the earmould needs changing as the ear grows), while a CIC aid is almost invisible and uses the natural pinna effect but has little power, a small battery and needs good finger dexterity.', null, '[{"point": "Any four styles: body-worn, behind-the-ear (BTE), receiver-in-canal (RIC/RITE), in-the-ear (ITE), in-the-canal (ITC), completely-in-canal (CIC), bone-conduction / bone-anchored, CROS/BiCROS; one valid advantage or limitation for two of them, e.g. BTE powerful and robust for children, CIC cosmetic but small battery and needs good dexterity (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'audiology-and-speech-language-pathology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ASHA, Hearing Aids (Practice Portal / public pages) https://www.asha.org/public/hearing/hearing-aids/ (standard textbook fact; page not opened)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Audiology and Speech Language Pathology): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-audnew1-ns1', 2, null, null, (select id from public.specialisations where code = 'audiology'), null)
  returning id
)
insert into me_q select 'NS1b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on cochlear implants.

a) Explain briefly how a cochlear implant works. (3 marks)', 'a) A cochlear implant bypasses the damaged hair cells and stimulates the auditory nerve directly. The external microphone picks up sound, and the speech processor divides it into frequency bands and changes it into a digital code using a coding strategy. A transmitting coil, held over the implant by a magnet, sends this code and power through the skin by a radio-frequency link to the internal receiver-stimulator placed under the skin behind the ear. The receiver decodes the signal and sends electrical pulses to the electrode array lying in the scala tympani. Each electrode stimulates nearby spiral ganglion cells in tonotopic order (basal electrodes for high pitches, apical ones for low pitches), and the brain learns to interpret these signals as sound.', null, '[{"point": "External parts: microphone picks up sound, speech processor analyses it into frequency bands and codes it (coding strategy), transmitting coil sends the code and power across the skin by radio-frequency (inductive) link to the internal receiver-stimulator held by a magnet; internal part decodes the signal and sends electric pulses to the electrode array in the scala tympani; electrodes stimulate the spiral ganglion / auditory nerve fibres tonotopically (base = high, apex = low) and the brain perceives sound (3 marks)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'audiology-and-speech-language-pathology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: NIDCD, Cochlear Implants https://www.nidcd.nih.gov/health/cochlear-implants (standard textbook fact; page not opened)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Audiology and Speech Language Pathology): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-audnew1-ns2', 1, null, null, (select id from public.specialisations where code = 'audiology'), null)
  returning id
)
insert into me_q select 'NS2a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on cochlear implants.

b) State four candidacy criteria for a cochlear implant. (2 marks)', 'b) Candidacy: bilateral severe-to-profound sensorineural hearing loss; limited or no benefit from properly fitted hearing aids after a trial period (poor aided speech scores); a cochlea and cochlear nerve that can be implanted, confirmed by CT and MRI; general health fit for surgery; no active ear infection; realistic expectations, motivation and family support; and willingness to attend long-term auditory rehabilitation. Congenitally deaf children do best when implanted early, usually around 1 year of age.', null, '[{"point": "Any four: bilateral severe-to-profound sensorineural loss; little or no benefit from well-fitted hearing aids after a trial; cochlea and cochlear nerve present on CT/MRI; medically fit for surgery and anaesthesia; realistic expectations and family support; commitment to rehabilitation; early implantation in prelingual children (from about 9-12 months); no active middle ear infection (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'audiology-and-speech-language-pathology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: NIDCD, Cochlear Implants https://www.nidcd.nih.gov/health/cochlear-implants (standard textbook fact; page not opened)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Audiology and Speech Language Pathology): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-audnew1-ns2', 2, null, null, (select id from public.specialisations where code = 'audiology'), null)
  returning id
)
insert into me_q select 'NS2b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on the auditory brainstem response (ABR).

a) Describe the normal ABR waveform and the generators of waves I, III and V. (3 marks)', 'a) The ABR is an evoked potential recorded with scalp electrodes in the first 10 milliseconds after a click or tone burst. It shows five to seven peaks labelled with Roman numerals (Jewett waves). Wave I comes from the distal part of the auditory nerve, wave II from its proximal part, wave III from the cochlear nucleus and lower pons, wave IV from the superior olivary complex, and wave V from the lateral lemniscus where it ends in the inferior colliculus. In an adult at a high click level, wave V appears at about 5.5 to 6 ms and the I-V interpeak interval is about 4 ms. Wave V is the most robust peak and is followed down to threshold.', null, '[{"point": "A series of 5-7 vertex-positive peaks within about 10 ms after a click (Jewett waves); at high levels wave V latency about 5.5-6 ms; interpeak I-V about 4 ms (I-III and III-V about 2 ms each); wave I = distal auditory nerve, wave III = cochlear nucleus / lower pons (superior olivary region), wave V = lateral lemniscus ending at inferior colliculus; wave V is the largest and the last to disappear as level falls (3 marks)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'audiology-and-speech-language-pathology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Audiology and Speech Language Pathology): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-audnew1-ns3', 1, null, null, (select id from public.specialisations where code = 'audiology'), null)
  returning id
)
insert into me_q select 'NS3a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS3a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on the auditory brainstem response (ABR).

b) Write any two clinical uses of the ABR. (2 marks)', 'b) Uses: estimating hearing thresholds in newborns, young children and people who cannot respond reliably; automated ABR for newborn screening; detecting retrocochlear lesions such as vestibular schwannoma (longer interpeak latencies or a large interaural wave V difference); diagnosing auditory neuropathy spectrum disorder together with OAEs; monitoring the auditory nerve during surgery; and checking suspected non-organic hearing loss.', null, '[{"point": "Any two: estimating hearing thresholds in infants and difficult-to-test persons (threshold ABR, tone-burst ABR); newborn hearing screening (AABR); identifying retrocochlear lesions (prolonged I-V or III-V interpeak latency, interaural wave V difference above about 0.4 ms); diagnosing auditory neuropathy; intraoperative monitoring; suspected non-organic hearing loss (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'audiology-and-speech-language-pathology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Audiology and Speech Language Pathology): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-audnew1-ns3', 2, null, null, (select id from public.specialisations where code = 'audiology'), null)
  returning id
)
insert into me_q select 'NS3b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS3b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on otoacoustic emissions (OAEs).

a) What are otoacoustic emissions? Name their types. (2 marks)', 'a) Otoacoustic emissions are faint sounds produced by the cochlea itself. They come from the active, electromotile movement of the outer hair cells, which amplify soft sounds inside the cochlea. Part of this energy travels back through the middle ear and can be picked up by a sensitive microphone sealed in the ear canal. The types are spontaneous OAEs (present without any stimulus in some normal ears), transient-evoked OAEs (after a click), distortion-product OAEs (after two pure tones f1 and f2, measured at 2f1-f2), and stimulus-frequency OAEs.', null, '[{"point": "Low-level sounds produced by the active movement of the outer hair cells (cochlear amplifier) and recorded in the ear canal with a sensitive probe microphone (1 mark); types: spontaneous OAE, transient-evoked OAE (click), distortion-product OAE (two tones f1, f2, usually 2f1-f2), stimulus-frequency OAE (1 mark)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'audiology-and-speech-language-pathology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Joint Committee on Infant Hearing, Year 2019 Position Statement, Journal of Early Hearing Detection and Intervention 4(2) https://digitalcommons.usu.edu/jehdi/vol4/iss2/1/ (page not opened)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Audiology and Speech Language Pathology): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-audnew1-ns4', 1, null, null, (select id from public.specialisations where code = 'audiology'), null)
  returning id
)
insert into me_q select 'NS4a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS4a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on otoacoustic emissions (OAEs).

b) Why are OAEs useful for newborn hearing screening, and what are their limitations? (3 marks)', 'b) OAE screening is objective, quick (a few minutes), painless, needs no sedation and can be done at the bedside by trained screeners with portable equipment, giving a pass or refer result. Present OAEs show that the middle ear and outer hair cells are working and that hearing is probably better than about 30 to 40 dB HL. Limitations: vernix, debris or fluid in the ear canal and middle ear in the first days of life cause false referrals; OAEs are normal in auditory neuropathy and other neural losses, so these babies are missed (hence AABR for NICU babies); they do not tell the degree or type of loss; mild losses may pass; and the baby and room must be quiet.', null, '[{"point": "Useful: objective, quick, non-invasive, no sedation, cheap portable equipment, pass/fail by trained non-specialist; present OAEs suggest outer hair cell function and hearing better than about 30-40 dB HL (1.5 marks); limitations: affected by debris/vernix and middle ear fluid (false referrals in the first days), miss auditory neuropathy / retrocochlear loss, do not give the degree of loss, need a quiet baby and room, mild losses may pass (1.5 marks)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'audiology-and-speech-language-pathology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Joint Committee on Infant Hearing, Year 2019 Position Statement, Journal of Early Hearing Detection and Intervention 4(2) https://digitalcommons.usu.edu/jehdi/vol4/iss2/1/ (page not opened)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Audiology and Speech Language Pathology): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-audnew1-ns4', 2, null, null, (select id from public.specialisations where code = 'audiology'), null)
  returning id
)
insert into me_q select 'NS4b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS4b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on the vestibular system.

a) What is the vestibulo-ocular reflex (VOR)? Explain its purpose. (2 marks)', 'a) The vestibulo-ocular reflex is a fast reflex that turns the eyes in the opposite direction to a head movement by the same amount. Head movement is sensed by the semicircular canals (rotation) and otolith organs (linear movement); the signal travels by the vestibular nerve to the vestibular nuclei and then to the nuclei of cranial nerves III, IV and VI that control the eye muscles. Its purpose is gaze stabilisation: it keeps the image on the fovea so that we can see clearly while walking, running or turning the head. When it fails, people have oscillopsia (the world seems to jump).', null, '[{"point": "A reflex that moves the eyes in the direction opposite to head movement, at equal speed, through the pathway semicircular canals / otoliths - vestibular nerve - vestibular nuclei - oculomotor nuclei (III, IV, VI) (1 mark); purpose: keeps the image steady on the fovea (gaze stability) during head movement so vision is clear while walking or turning (1 mark)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'audiology-and-speech-language-pathology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ASHA Practice Portal / VeDA, Vestibular testing and BPPV https://vestibular.org/article/diagnosis-treatment/types-of-vestibular-disorders/benign-paroxysmal-positional-vertigo-bppv/ (standard textbook fact; page not opened)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Audiology and Speech Language Pathology): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-audnew1-ns5', 1, null, null, (select id from public.specialisations where code = 'audiology'), null)
  returning id
)
insert into me_q select 'NS5a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS5a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS5a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS5a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on the vestibular system.

b) Describe the Dix-Hallpike test and its positive finding. (3 marks)', 'b) Dix-Hallpike test: the patient sits upright on the couch with the head turned 45 degrees towards the side being tested. The examiner holds the head and quickly lowers the patient onto the back so that the head hangs about 20 to 30 degrees below the level of the couch, keeping the head turned. The eyes are watched for 30 to 60 seconds, preferably with Frenzel or video goggles, then the patient is brought back to sitting, and the other side is tested. A positive test for posterior-canal BPPV shows, after a latency of a few seconds, vertigo with upbeating torsional nystagmus with the upper pole of the eye beating towards the lower (affected) ear; it lasts less than a minute, reverses direction on sitting up and becomes weaker when repeated (fatigue).', null, '[{"point": "Patient sits on the couch, head turned 45 degrees to the side being tested; examiner quickly lays the patient back so the head hangs about 20-30 degrees below the horizontal, holds 30-60 seconds while watching the eyes (Frenzel goggles helpful); repeat for the other side (1.5 marks); positive (posterior-canal BPPV): after a short latency (a few seconds) vertigo with upbeating torsional nystagmus towards the lower ear, lasting less than about a minute, reversing on sitting up and fatiguing on repetition (1.5 marks)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'audiology-and-speech-language-pathology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ASHA Practice Portal / VeDA, Vestibular testing and BPPV https://vestibular.org/article/diagnosis-treatment/types-of-vestibular-disorders/benign-paroxysmal-positional-vertigo-bppv/ (standard textbook fact; page not opened)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Audiology and Speech Language Pathology): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-audnew1-ns5', 2, null, null, (select id from public.specialisations where code = 'audiology'), null)
  returning id
)
insert into me_q select 'NS5b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS5b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS5b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS5b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Explain the components of language (form, content and use) with an example of each. (5 marks)', 'Language is a rule-governed code used to share ideas. Bloom and Lahey described it as form, content and use, and these are usually divided into five components.
Form covers how language is put together. Phonology is the system of speech sounds and the rules for combining them; for example, in English the sound /ŋ/ (as in ''sing'') never begins a word. Morphology is the system of word structure: the smallest units of meaning are morphemes, either free (cat) or bound (the plural -s in ''cats'', the past tense -ed in ''played''). Syntax is the set of rules for ordering words into phrases and sentences; changing the order in ''The dog bit the boy'' changes who did what.
Content is semantics: the meaning of words and sentences, the size of vocabulary and how words relate to one another (synonyms, opposites, categories, words with several meanings such as ''cold'').
Use is pragmatics: the social rules of communication, such as greeting, requesting, taking turns, staying on the topic, repairing a breakdown and changing the style for the listener (speaking politely to a teacher but casually to a friend). Children with autism often have most difficulty with pragmatics, while children with developmental language disorder often struggle with morphology and syntax.', null, '[{"point": "Form: phonology - the sound system and rules for combining sounds (e.g. /ŋ/ cannot start an English word) (1 mark)", "marks": 1}, {"point": "Form: morphology - rules of word structure, free and bound morphemes (e.g. ''cats'' = cat + plural -s) (1 mark)", "marks": 1}, {"point": "Form: syntax - rules for word order and sentence structure (e.g. ''The dog bit the boy'' versus ''The boy bit the dog'') (1 mark)", "marks": 1}, {"point": "Content: semantics - meaning of words and sentences, vocabulary, word relations (e.g. ''cold'' as temperature or illness) (1 mark)", "marks": 1}, {"point": "Use: pragmatics - social use of language: turn-taking, topic maintenance, requests, adapting to the listener, eye contact (e.g. greeting a teacher politely) (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'audiology-and-speech-language-pathology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Audiology and Speech Language Pathology): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'audiology'), null)
  returning id
)
insert into me_q select 'NS6', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'NS6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'NS6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Differentiate between dysarthria and apraxia of speech under the following headings: definition, site of lesion, consistency of errors, effect on speech subsystems and automatic versus voluntary speech. (5 marks)', 'Definition: Dysarthria is a group of motor speech disorders caused by weakness, paralysis, slowness, incoordination or abnormal tone of the muscles used for speech. Apraxia of speech is a disorder of the motor planning and programming of speech movements; the muscles are not weak, but the brain cannot organise the sequence of movements correctly.
Site of lesion: Dysarthria can follow damage anywhere in the motor system: upper motor neurons (spastic), lower motor neurons and cranial nerves (flaccid), cerebellum (ataxic), basal ganglia (hypokinetic or hyperkinetic), or mixed. Acquired apraxia of speech usually follows a lesion of the left (dominant) frontal lobe, around Broca''s area, the premotor cortex or the insula, and often occurs with Broca''s aphasia.
Errors: In dysarthria the errors are mainly distortions and are consistent from one attempt to the next. In apraxia the errors are inconsistent, include substitutions, additions and distortions, and increase with the length and complexity of the word.
Subsystems: Dysarthria can affect respiration, phonation, resonance, articulation and prosody, giving for example a weak, breathy or nasal voice. Apraxia mainly affects articulation and prosody: the speaker gropes for positions, makes trial-and-error attempts and speaks slowly with equal stress.
Automatic versus voluntary speech: In dysarthria automatic and voluntary speech are equally impaired. In apraxia automatic, over-learned speech such as counting, days of the week or greetings is much better than purposeful speech, and the speaker is aware of the errors and tries to correct them.', null, '[{"point": "Definition: dysarthria = motor speech disorder from weakness, slowness, incoordination or abnormal tone of speech muscles; apraxia of speech = disorder of planning / programming the movements for speech without muscle weakness (1 mark)", "marks": 1}, {"point": "Site of lesion: dysarthria - central or peripheral nervous system anywhere along the motor pathway (UMN, LMN, cerebellum, basal ganglia, neuromuscular junction, muscle); apraxia - usually left (dominant) hemisphere, Broca''s area / premotor cortex / insula (1 mark)", "marks": 1}, {"point": "Errors: dysarthria - consistent, predictable distortions; apraxia - inconsistent errors (substitutions, distortions, additions), more errors on longer and more complex words (1 mark)", "marks": 1}, {"point": "Subsystems: dysarthria affects all subsystems (respiration, phonation, resonance, articulation, prosody); apraxia mainly articulation and prosody, with groping and trial-and-error movements (1 mark)", "marks": 1}, {"point": "Automatic versus voluntary: in dysarthria automatic and voluntary speech are equally affected; in apraxia automatic speech (counting, greetings, songs) is better than voluntary/purposeful speech; non-speech oral movements may be normal in apraxia but weak in dysarthria (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'audiology-and-speech-language-pathology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Audiology and Speech Language Pathology): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'audiology'), null)
  returning id
)
insert into me_q select 'NS7', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'NS7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'NS7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on augmentative and alternative communication (AAC).

a) Define AAC and differentiate aided from unaided AAC with two examples of each. (3 marks)', 'a) Augmentative and alternative communication means every method of communication other than spoken words that helps a person with little or no functional speech to express needs, wants and ideas. It is augmentative when it adds to the person''s limited speech and alternative when it replaces speech completely. Unaided AAC uses only the person''s own body, for example gestures, pointing, facial expressions, sign language and finger spelling. Aided AAC needs something outside the body: low-technology aids such as picture boards, communication books, PECS cards and alphabet boards, and high-technology aids such as speech-generating devices, tablet communication apps and eye-gaze controlled computers. AAC does not stop speech from developing; research shows it often supports speech and language.', null, '[{"point": "AAC = all forms of communication other than oral speech used to supplement (augment) or replace (alternative) speech for people with complex communication needs (1 mark); unaided = uses only the person''s body, e.g. gestures, sign language, facial expression, finger spelling (1 mark); aided = needs an external tool, low-tech (picture/communication boards, PECS, alphabet board, communication book) or high-tech (speech-generating devices, tablet apps, eye-gaze systems) (1 mark)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'audiology-and-speech-language-pathology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ASHA Practice Portal, Augmentative and Alternative Communication https://www.asha.org/practice-portal/professional-issues/augmentative-and-alternative-communication/ (page not opened)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Audiology and Speech Language Pathology): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-audnew1-ns8', 1, null, null, (select id from public.specialisations where code = 'audiology'), null)
  returning id
)
insert into me_q select 'NS8a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS8a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS8a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS8a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on augmentative and alternative communication (AAC).

b) Name four groups of people who may benefit from AAC. (2 marks)', 'b) People who may benefit include children with autism spectrum disorder, cerebral palsy, severe intellectual disability or childhood apraxia of speech; adults with aphasia or severe dysarthria after stroke or brain injury; people with progressive conditions such as motor neurone disease, Parkinson''s disease or multiple sclerosis; and patients who temporarily cannot speak, for example after laryngectomy, with a tracheostomy or on a ventilator in intensive care.', null, '[{"point": "Any four: autism spectrum disorder; cerebral palsy; severe intellectual disability / Down syndrome; childhood apraxia of speech; aphasia after stroke; severe dysarthria; motor neurone disease (ALS) / Parkinson''s / multiple sclerosis; traumatic brain injury; after laryngectomy or tracheostomy / ventilated patients in ICU (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'audiology-and-speech-language-pathology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ASHA Practice Portal, Augmentative and Alternative Communication https://www.asha.org/practice-portal/professional-issues/augmentative-and-alternative-communication/ (page not opened)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Audiology and Speech Language Pathology): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-audnew1-ns8', 2, null, null, (select id from public.specialisations where code = 'audiology'), null)
  returning id
)
insert into me_q select 'NS8b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS8b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS8b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS8b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on aural rehabilitation.

a) What is aural (audiological) rehabilitation? List its main components. (2 marks)', 'a) Aural rehabilitation is the set of services that helps a person with hearing loss, and the family, to overcome the communication, social, emotional and educational or work effects of the loss and to make the best use of residual hearing. Its components are: assessment and fitting of hearing aids, cochlear implants and assistive listening devices (FM or remote microphone systems); auditory training; speechreading and use of visual cues; teaching communication strategies to the person and family (good lighting, facing the speaker, reducing noise, repair strategies); counselling about the hearing loss and realistic expectations; and speech and language therapy and educational support for children.', null, '[{"point": "Services that reduce the communication and psychosocial effects of hearing loss and help the person and family use residual hearing (1 mark); components (any): diagnosis and fitting of amplification / cochlear implant / assistive listening devices, auditory training, speechreading (lip-reading), communication strategies and counselling, speech and language therapy, family and school/workplace support (1 mark)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'audiology-and-speech-language-pathology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Audiology and Speech Language Pathology): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-audnew1-ns9', 1, null, null, (select id from public.specialisations where code = 'audiology'), null)
  returning id
)
insert into me_q select 'NS9a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS9a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS9a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS9a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on aural rehabilitation.

b) Explain Erber''s four levels of auditory training with an example of each. (3 marks)', 'b) Erber described four levels of auditory skill, from simple to complex. Detection is knowing whether a sound is there or not, for example raising a hand each time the therapist says a Ling sound. Discrimination is telling whether two sounds are the same or different, for example hearing that ''bat'' and ''pat'' are different, or that one drum beat is long and another short. Identification is recognising a sound or word by naming, repeating or pointing to it, for example pointing to the picture of a cup when the word ''cup'' is said from a set of pictures. Comprehension is understanding the meaning of speech, for example answering ''What colour is your bag?'' or following a spoken instruction without lip-reading. Training moves from closed sets with visual support to open sets in noise.', null, '[{"point": "Detection - aware whether sound is present or absent (e.g. responds/raises hand when a drum or Ling sound is presented); discrimination - tells whether two sounds are same or different (e.g. ''ba'' versus ''pa'', long versus short); identification - recognises and names or points to the sound/word (e.g. points to picture of ''cup'' from a set); comprehension - understands meaning (e.g. answers ''What is your name?'' or follows an instruction without visual cues) (0.75 mark each = 3 marks)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'audiology-and-speech-language-pathology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Audiology and Speech Language Pathology): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-audnew1-ns9', 2, null, null, (select id from public.specialisations where code = 'audiology'), null)
  returning id
)
insert into me_q select 'NS9b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS9b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS9b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS9b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on the decibel.

a) Why is the decibel used to measure sound? Write the formula for sound pressure level. (2 marks)', 'a) The ear can hear an enormous range of sound pressures: the loudest bearable sound has a pressure about ten million times greater than the faintest audible one. Writing these numbers directly is awkward, and our sense of loudness changes roughly with the ratio rather than the difference of intensities. The decibel is a logarithmic ratio unit that compresses this range into a convenient scale of about 0 to 140 dB. Sound pressure level is SPL = 20 log10 (P / Pref) dB, where Pref is 20 micropascals; for intensity the formula is 10 log10 (I / Iref) with Iref = 10^-12 W/m2.', null, '[{"point": "The ear''s range of pressures is huge (about 1 to 10 million times from threshold to pain) and loudness grows roughly logarithmically, so a logarithmic ratio scale (decibel) compresses this into about 0-140 dB (1 mark); SPL (dB) = 20 log10 (P / P ref), P ref = 20 micropascals (intensity level = 10 log10 I / I ref, I ref = 10^-12 W/m2) (1 mark)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'audiology-and-speech-language-pathology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Audiology and Speech Language Pathology): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-audnew1-ns10', 1, null, null, (select id from public.specialisations where code = 'audiology'), null)
  returning id
)
insert into me_q select 'NS10a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS10a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS10a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS10a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on the decibel.

b) Differentiate dB SPL, dB HL and dB SL with an example of each. (3 marks)', 'b) dB SPL is the physical sound pressure level relative to 20 micropascals; it is used in acoustics, noise measurement and hearing aid testing (normal conversation is about 60 to 65 dB SPL). dB HL (hearing level) is relative to the average threshold of young normal-hearing adults at each frequency; because the ear is less sensitive at low and very high frequencies, the SPL equal to 0 dB HL differs from frequency to frequency, but on the audiogram normal hearing is a straight line near 0 dB HL. A threshold of 40 dB HL at 1000 Hz means a mild loss. dB SL (sensation level) is the level above a particular person''s own threshold for that sound: a 70 dB HL tone given to someone whose threshold is 30 dB HL is at 40 dB SL; word recognition is often tested at about 40 dB SL above the speech recognition threshold.', null, '[{"point": "dB SPL - physical level relative to 20 micropascals, used in acoustics and hearing aid measurement (e.g. conversation about 60-65 dB SPL) (1 mark); dB HL - relative to average normal hearing threshold at each frequency (audiometric zero), used on the audiogram, so 0 dB HL is normal at every frequency even though the SPL differs (e.g. threshold 40 dB HL at 1 kHz) (1 mark); dB SL - level above a particular person''s own threshold (e.g. a tone at 70 dB HL to a person with a threshold of 30 dB HL is 40 dB SL; speech tests given at 40 dB SL above SRT) (1 mark)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'audiology-and-speech-language-pathology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Audiology and Speech Language Pathology): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-audnew1-ns10', 2, null, null, (select id from public.specialisations where code = 'audiology'), null)
  returning id
)
insert into me_q select 'NS10b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS10b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS10b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS10b';
commit;

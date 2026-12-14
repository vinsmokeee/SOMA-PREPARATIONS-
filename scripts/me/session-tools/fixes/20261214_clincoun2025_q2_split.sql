-- Clinical Counselling BCSE 2025 Section B Q2 was loaded as ONE 5-mark question whose text held both parts (a) and (b)
-- but whose answer covered only (b). Real paper: (a) screening tools 5 marks + (b) psychoeducation plan 5 marks = 10.
-- Fix (14 Dec 2026): the existing published row becomes part (b) (its answer and marking guide already are part b);
-- part (a) is added as position 1, awaiting review and flagged, so the question enters mocks only once the founder publishes (a).
begin;
update public.questions
set stem = 'Section B, question 2. b) Design a psychoeducation session plan for the general public on anxiety that clearly explains the differences between normal anxiety and anxiety disorder. Include objectives, key messages and teaching methods. (5 marks)',
    passage_position = 2
where id = 'ab0875b7-d353-434d-b182-f2519a205dae' and marks = 5 and passage_position = 1;
insert into public.questions (stage, question_type, stem, marks, paper_id, subject_id, topic_id, specialisation_id, status, origin,
  passage_group, passage_position, difficulty, estimated_seconds, key_points, model_answer, ai_review, flagged, flag_note)
select stage, question_type,
  'Section B, question 2. a) As a clinical counsellor working in a district, you plan to screen people in your community. List the most appropriate screening tools for: (i) depression; (ii) anxiety disorder; (iii) postpartum depression; (iv) autism; (v) attention deficit hyperactivity disorder. (5 marks)',
  5, paper_id, subject_id, topic_id, specialisation_id, 'awaiting_review', origin, passage_group, 1, difficulty, estimated_seconds,
  '[{"marks": 1, "point": "(i) Depression: PHQ-9 (or PHQ-2 first, Beck Depression Inventory)"},
    {"marks": 1, "point": "(ii) Anxiety disorder: GAD-7 (or GAD-2, Beck Anxiety Inventory)"},
    {"marks": 1, "point": "(iii) Postpartum depression: Edinburgh Postnatal Depression Scale (EPDS)"},
    {"marks": 1, "point": "(iv) Autism: M-CHAT-R/F (toddlers 16-30 months)"},
    {"marks": 1, "point": "(v) ADHD: Vanderbilt ADHD Rating Scale (children; Conners also accepted) / ASRS for adults"}]'::jsonb,
  'a) Screening tools (one mark each): (i) depression - Patient Health Questionnaire-9 (PHQ-9), often after a two-item PHQ-2; (ii) anxiety disorder - Generalized Anxiety Disorder-7 (GAD-7), or GAD-2 as a first step; (iii) postpartum depression - Edinburgh Postnatal Depression Scale (EPDS), a 10-item self-report scale used in pregnancy and after birth; (iv) autism - Modified Checklist for Autism in Toddlers, Revised with Follow-Up (M-CHAT-R/F), for children aged 16-30 months; (v) attention deficit hyperactivity disorder - Vanderbilt ADHD Diagnostic Rating Scale for parents and teachers (Conners rating scales also accepted), and the Adult ADHD Self-Report Scale (ASRS) for adults. A positive screen is followed by a full clinical assessment, not a diagnosis by itself.',
  jsonb_set(ai_review, '{issues}', '["Part (a) re-added 14 Dec 2026: the original load merged parts (a) and (b) into one 5-mark question. Answer written by Claude from standard screening tools (PHQ-9, GAD-7, EPDS, M-CHAT-R/F, Vanderbilt/ASRS; e.g. https://www.phqscreeners.com and https://mchatscreen.com); the Clinical Counselling expert should check."]'::jsonb),
  true, 'Part (a) re-added after a load error; please check the answer, then publish so the 10-mark question can be used in mocks.'
from public.questions where id = 'ab0875b7-d353-434d-b182-f2519a205dae';
insert into public.question_appearances (question_id, year)
select id, 2025 from public.questions where passage_group = 'me-technical-3-counsel2025-b2' and passage_position = 1 on conflict do nothing;
select json_agg(r order by r.passage_position) from (select passage_position, status, marks, flagged, left(stem, 60) s from public.questions where passage_group = 'me-technical-3-counsel2025-b2') r;
commit;

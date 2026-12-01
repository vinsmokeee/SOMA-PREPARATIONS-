-- Speed over time (founder, 1 Dec 2026: "make sure it doesn't get slow over time"). These foreign-key columns have no
-- index, which is harmless at today's table sizes but means a full-table scan on every lookup/delete-check once
-- students are many (e.g. attempt_answers grows by hundreds of rows per student). Only tables that grow with students
-- (or with the plan items/attempts they create) get one. Adding an index changes no data, no query result and no screen.
-- Notably daily_plan_items(attempt_id): submitting an attempt updates the matching plan item.
create index if not exists attempt_answers_exam_question_idx on public.attempt_answers (exam_question_id);
create index if not exists attempt_answers_selected_option_idx on public.attempt_answers (selected_option_id) where selected_option_id is not null;
create index if not exists exam_questions_question_idx on public.exam_questions (question_id);
create index if not exists revision_queue_question_idx on public.revision_queue (question_id);
create index if not exists login_events_device_idx on public.login_events (device_id) where device_id is not null;
create index if not exists user_sessions_device_idx on public.user_sessions (device_id) where device_id is not null;
create index if not exists daily_plan_items_attempt_idx on public.daily_plan_items (attempt_id) where attempt_id is not null;
create index if not exists daily_plan_items_linked_exam_idx on public.daily_plan_items (linked_exam_id) where linked_exam_id is not null;
create index if not exists profiles_specialisation_idx on public.profiles (specialisation_id) where specialisation_id is not null;
create index if not exists profiles_entry_category_idx on public.profiles (entry_category_id) where entry_category_id is not null;
create index if not exists profiles_subject_group_idx on public.profiles (subject_group_id) where subject_group_id is not null;
create index if not exists evaluations_ai_job_idx on public.evaluations (ai_job_id) where ai_job_id is not null;
create index if not exists answer_pages_user_idx on public.answer_pages (user_id);
create index if not exists entitlements_package_idx on public.entitlements (package_id);
create index if not exists entitlements_order_idx on public.entitlements (order_id) where order_id is not null;

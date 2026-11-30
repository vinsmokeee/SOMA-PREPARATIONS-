-- Speed (performance audit, 1 Dec 2026): security rules called has_permission()/is_staff()/auth.uid() once PER ROW.
-- Wrapping each call in (select ...) lets Postgres work it out once per query (the documented Supabase fix).
-- The rules themselves are unchanged: same functions, same arguments, same AND/OR logic.
-- Measured before: a staff draft count took 314.8 ms with the rule vs 12.7 ms without it.
alter policy "achievements_own" on public.achievements using (((user_id = (select auth.uid())) OR (select public.is_staff())));
alter policy "ai_allowance_uses_own" on public.ai_allowance_uses using (((user_id = (select auth.uid())) OR (select public.has_permission('evaluations.assign'::text))));
alter policy "ai_jobs_rw" on public.ai_jobs using ((select public.has_permission('ai.run'::text))) with check ((select public.has_permission('ai.run'::text)));
alter policy "answer_pages_read" on public.answer_pages using (((user_id = (select auth.uid())) OR (select public.has_permission('evaluations.assign'::text))));
alter policy "app_settings_select_public" on public.app_settings using ((is_public OR (select public.has_permission('settings.manage'::text))));
alter policy "app_settings_write" on public.app_settings using ((select public.has_permission('settings.manage'::text))) with check ((select public.has_permission('settings.manage'::text)));
alter policy "attempt_answers_own" on public.attempt_answers using (((EXISTS ( SELECT 1
   FROM exam_attempts a
  WHERE ((a.id = attempt_answers.attempt_id) AND (a.user_id = (select auth.uid()))))) OR (select public.has_permission('evaluations.assign'::text)) OR is_evaluator_for(id)));
alter policy "audit_logs_select" on public.audit_logs using ((select public.has_permission('audit.read'::text)));
alter policy "ca_articles_staff" on public.ca_articles using ((select public.has_permission('ca.manage'::text))) with check ((select public.has_permission('ca.manage'::text)));
alter policy "ca_categories_read" on public.ca_categories using ((is_active OR (select public.has_permission('ca.manage'::text))));
alter policy "ca_categories_write" on public.ca_categories using ((select public.has_permission('ca.manage'::text))) with check ((select public.has_permission('ca.manage'::text)));
alter policy "ca_daily_staff" on public.ca_daily using ((select public.has_permission('ca.manage'::text))) with check ((select public.has_permission('ca.manage'::text)));
alter policy "ca_items_public" on public.ca_items using ((((status = 'published'::content_status) AND ((published_at > (now() - '7 days'::interval)) OR (select public.has_any_package()))) OR (select public.has_permission('ca.manage'::text))));
alter policy "ca_items_write" on public.ca_items using ((select public.has_permission('ca.manage'::text))) with check ((select public.has_permission('ca.manage'::text)));
alter policy "ca_runs_staff" on public.ca_runs using ((select public.has_permission('ca.manage'::text)));
alter policy "ca_sources_read" on public.ca_sources using ((select public.has_permission('ca.manage'::text)));
alter policy "ca_sources_write" on public.ca_sources using ((select public.has_permission('ca.manage'::text))) with check ((select public.has_permission('ca.manage'::text)));
alter policy "contact_insert" on public.contact_messages with check (((status = 'new'::text) AND (handled_by IS NULL) AND ((user_id IS NULL) OR (user_id = (select auth.uid())))));
alter policy "contact_staff" on public.contact_messages using ((select public.has_permission('support.manage'::text)));
alter policy "contact_staff_update" on public.contact_messages using ((select public.has_permission('support.manage'::text))) with check ((select public.has_permission('support.manage'::text)));
alter policy "content_reviews_insert" on public.content_reviews with check (((select public.is_staff()) AND (reviewer_id = (select auth.uid()))));
alter policy "content_reviews_read" on public.content_reviews using ((select public.is_staff()));
alter policy "coupon_redemptions_read" on public.coupon_redemptions using (((user_id = (select auth.uid())) OR (select public.has_permission('packages.manage'::text))));
alter policy "coupons_staff" on public.coupons using ((select public.has_permission('packages.manage'::text))) with check ((select public.has_permission('packages.manage'::text)));
alter policy "daily_plan_items_own" on public.daily_plan_items using ((EXISTS ( SELECT 1
   FROM daily_plans p
  WHERE ((p.id = daily_plan_items.plan_id) AND ((p.user_id = (select auth.uid())) OR (select public.is_staff()))))));
alter policy "daily_plans_own" on public.daily_plans using (((user_id = (select auth.uid())) OR (select public.is_staff())));
alter policy "entitlements_read" on public.entitlements using (((user_id = (select auth.uid())) OR (select public.has_permission('payments.verify'::text)) OR (select public.has_permission('users.manage'::text))));
alter policy "evaluation_reports_insert" on public.evaluation_reports with check (((user_id = (select auth.uid())) AND (status = 'open'::text) AND (resolution IS NULL) AND (resolved_by IS NULL) AND (EXISTS ( SELECT 1
   FROM evaluations ev
  WHERE ((ev.id = evaluation_reports.evaluation_id) AND (ev.status = 'completed'::text) AND owns_answer(ev.answer_id))))));
alter policy "evaluation_reports_read" on public.evaluation_reports using (((user_id = (select auth.uid())) OR (select public.has_permission('evaluations.assign'::text))));
alter policy "evaluation_reports_staff" on public.evaluation_reports using ((select public.has_permission('evaluations.assign'::text))) with check ((select public.has_permission('evaluations.assign'::text)));
alter policy "evaluations_assign" on public.evaluations with check ((select public.has_permission('evaluations.assign'::text)));
alter policy "evaluations_read" on public.evaluations using (((evaluator_id = (select auth.uid())) OR (select public.has_permission('evaluations.assign'::text)) OR ((status = 'completed'::text) AND owns_answer(answer_id))));
alter policy "evaluations_update" on public.evaluations using ((((evaluator_id = (select auth.uid())) AND (select public.has_permission('evaluations.perform'::text))) OR (select public.has_permission('evaluations.assign'::text)))) with check ((((evaluator_id = (select auth.uid())) AND (select public.has_permission('evaluations.perform'::text))) OR (select public.has_permission('evaluations.assign'::text))));
alter policy "exam_attempts_own" on public.exam_attempts using (((user_id = (select auth.uid())) OR (select public.has_permission('reports.view'::text)) OR (select public.has_permission('evaluations.assign'::text))));
alter policy "exam_categories_read" on public.exam_categories using ((is_active OR (select public.is_staff())));
alter policy "exam_categories_write" on public.exam_categories using ((select public.has_permission('exam_config.manage'::text))) with check ((select public.has_permission('exam_config.manage'::text)));
alter policy "exam_cycles_write" on public.exam_cycles using ((select public.has_permission('exam_config.manage'::text))) with check ((select public.has_permission('exam_config.manage'::text)));
alter policy "exam_frameworks_write" on public.exam_frameworks using ((select public.has_permission('exam_config.manage'::text))) with check ((select public.has_permission('exam_config.manage'::text)));
alter policy "exam_paper_categories_write" on public.exam_paper_categories using ((select public.has_permission('exam_config.manage'::text))) with check ((select public.has_permission('exam_config.manage'::text)));
alter policy "exam_papers_write" on public.exam_papers using ((select public.has_permission('exam_config.manage'::text))) with check ((select public.has_permission('exam_config.manage'::text)));
alter policy "exam_questions_staff" on public.exam_questions using ((select public.has_permission('exams.manage'::text))) with check ((select public.has_permission('exams.manage'::text)));
alter policy "exams_public" on public.exams using ((((status = 'published'::content_status) AND (owner_id IS NULL)) OR (owner_id = (select auth.uid())) OR (select public.has_permission('exams.manage'::text))));
alter policy "exams_write" on public.exams using ((select public.has_permission('exams.manage'::text))) with check ((select public.has_permission('exams.manage'::text)));
alter policy "historical_papers_public" on public.historical_papers using (((status = 'published'::content_status) OR (select public.has_permission('papers.manage'::text))));
alter policy "historical_papers_write" on public.historical_papers using ((select public.has_permission('papers.manage'::text))) with check ((select public.has_permission('papers.manage'::text)));
alter policy "import_candidates_rw" on public.import_candidates using (((select public.has_permission('imports.run'::text)) OR (select public.has_permission('papers.manage'::text)))) with check (((select public.has_permission('imports.run'::text)) OR (select public.has_permission('papers.manage'::text))));
alter policy "import_jobs_rw" on public.import_jobs using ((select public.has_permission('imports.run'::text))) with check ((select public.has_permission('imports.run'::text)));
alter policy "login_events_read" on public.login_events using (((user_id = (select auth.uid())) OR (select public.has_permission('users.manage'::text))));
alter policy "me_components_write" on public.me_components using ((select public.has_permission('exam_config.manage'::text))) with check ((select public.has_permission('exam_config.manage'::text)));
alter policy "notifications_mark_read" on public.notifications using ((user_id = (select auth.uid()))) with check ((user_id = (select auth.uid())));
alter policy "notifications_own" on public.notifications using ((user_id = (select auth.uid())));
alter policy "orders_read" on public.orders using (((user_id = (select auth.uid())) OR (select public.has_permission('orders.manage'::text))));
alter policy "orders_staff_write" on public.orders using ((select public.has_permission('orders.manage'::text))) with check ((select public.has_permission('orders.manage'::text)));
alter policy "package_items_public" on public.package_items using (((EXISTS ( SELECT 1
   FROM packages p
  WHERE ((p.id = package_items.package_id) AND (p.status = ANY (ARRAY['available'::package_status, 'coming_soon'::package_status]))))) OR (select public.has_permission('packages.manage'::text))));
alter policy "package_items_write" on public.package_items using ((select public.has_permission('packages.manage'::text))) with check ((select public.has_permission('packages.manage'::text)));
alter policy "packages_public" on public.packages using (((status = ANY (ARRAY['available'::package_status, 'coming_soon'::package_status])) OR (select public.has_permission('packages.manage'::text))));
alter policy "packages_write" on public.packages using ((select public.has_permission('packages.manage'::text))) with check ((select public.has_permission('packages.manage'::text)));
alter policy "blueprints managed" on public.paper_blueprint_sections using ((select public.has_permission('exams.manage'::text))) with check ((select public.has_permission('exams.manage'::text)));
alter policy "group settings managed" on public.paper_group_settings using ((select public.has_permission('exams.manage'::text))) with check ((select public.has_permission('exams.manage'::text)));
alter policy "paper_sections_write" on public.paper_sections using ((select public.has_permission('exam_config.manage'::text))) with check ((select public.has_permission('exam_config.manage'::text)));
alter policy "payment_events_staff" on public.payment_events using ((select public.has_permission('payments.verify'::text)));
alter policy "payment_transactions_read" on public.payment_transactions using (((select public.has_permission('payments.verify'::text)) OR (select public.has_permission('orders.manage'::text)) OR (EXISTS ( SELECT 1
   FROM orders o
  WHERE ((o.id = payment_transactions.order_id) AND (o.user_id = (select auth.uid())))))));
alter policy "payments_read" on public.payments using (((select public.has_permission('payments.verify'::text)) OR (EXISTS ( SELECT 1
   FROM orders o
  WHERE ((o.id = payments.order_id) AND (o.user_id = (select auth.uid())))))));
alter policy "payments_verify" on public.payments using ((select public.has_permission('payments.verify'::text))) with check ((select public.has_permission('payments.verify'::text)));
alter policy "pe_cutoff_history_write" on public.pe_cutoff_history using ((select public.has_permission('exam_config.manage'::text))) with check ((select public.has_permission('exam_config.manage'::text)));
alter policy "permissions_select" on public.permissions using ((select public.is_staff()));
alter policy "profiles_select" on public.profiles using (((id = (select auth.uid())) OR (select public.has_permission('users.manage'::text))));
alter policy "profiles_update_admin" on public.profiles using ((select public.has_permission('users.manage'::text))) with check ((select public.has_permission('users.manage'::text)));
alter policy "profiles_update_own" on public.profiles using ((id = (select auth.uid()))) with check ((id = (select auth.uid())));
alter policy "question_appearances_write" on public.question_appearances using ((select public.has_permission('questions.create'::text))) with check ((select public.has_permission('questions.create'::text)));
alter policy "question_options_staff" on public.question_options using (((select public.has_permission('questions.create'::text)) OR (select public.has_permission('questions.review'::text)) OR (select public.has_permission('exams.manage'::text)))) with check (((select public.has_permission('questions.create'::text)) OR (select public.has_permission('questions.review'::text))));
alter policy "question_references_staff" on public.question_references using (((select public.has_permission('questions.create'::text)) OR (select public.has_permission('questions.review'::text)))) with check (((select public.has_permission('questions.create'::text)) OR (select public.has_permission('questions.review'::text))));
alter policy "questions_delete" on public.questions using (((select public.has_permission('questions.review'::text)) AND (status = ANY (ARRAY['draft'::content_status, 'ai_generated'::content_status, 'rejected'::content_status]))));
alter policy "questions_insert" on public.questions with check ((select public.has_permission('questions.create'::text)));
alter policy "questions_staff_read" on public.questions using (((select public.has_permission('questions.create'::text)) OR (select public.has_permission('questions.review'::text)) OR (select public.has_permission('exams.manage'::text))));
alter policy "questions_update" on public.questions using (((select public.has_permission('questions.create'::text)) OR (select public.has_permission('questions.review'::text)))) with check (((select public.has_permission('questions.create'::text)) OR (select public.has_permission('questions.review'::text))));
alter policy "refunds_read" on public.refunds using (((select public.has_permission('payments.verify'::text)) OR (EXISTS ( SELECT 1
   FROM orders o
  WHERE ((o.id = refunds.order_id) AND (o.user_id = (select auth.uid())))))));
alter policy "revision_queue_own" on public.revision_queue using (((user_id = (select auth.uid())) OR (select public.is_staff())));
alter policy "role_permissions_select" on public.role_permissions using ((select public.is_staff()));
alter policy "role_permissions_write" on public.role_permissions using ((select public.is_super_admin())) with check ((select public.is_super_admin()));
alter policy "rubric_criteria_staff" on public.rubric_criteria using (((select public.has_permission('questions.create'::text)) OR (select public.has_permission('questions.review'::text)) OR (select public.has_permission('evaluations.perform'::text)))) with check (((select public.has_permission('questions.create'::text)) OR (select public.has_permission('questions.review'::text))));
alter policy "security_flags_staff" on public.security_flags using ((select public.has_permission('users.manage'::text))) with check ((select public.has_permission('users.manage'::text)));
alter policy "source_document_versions_staff_read" on public.source_document_versions using (((select public.has_permission('papers.manage'::text)) OR (select public.has_permission('imports.run'::text))));
alter policy "source_document_versions_write" on public.source_document_versions with check ((select public.has_permission('imports.run'::text)));
alter policy "source_documents_staff_read" on public.source_documents using (((select public.has_permission('papers.manage'::text)) OR (select public.has_permission('imports.run'::text)) OR (select public.has_permission('exam_config.manage'::text))));
alter policy "source_documents_write" on public.source_documents using (((select public.has_permission('imports.run'::text)) OR (select public.has_permission('papers.manage'::text)))) with check (((select public.has_permission('imports.run'::text)) OR (select public.has_permission('papers.manage'::text))));
alter policy "specialisations_read" on public.specialisations using ((is_active OR (select public.is_staff())));
alter policy "specialisations_write" on public.specialisations using ((select public.has_permission('exam_config.manage'::text))) with check ((select public.has_permission('exam_config.manage'::text)));
alter policy "study_resources_public" on public.study_resources using ((((status = 'published'::content_status) AND is_free) OR (select public.has_permission('resources.manage'::text))));
alter policy "study_resources_write" on public.study_resources using ((select public.has_permission('resources.manage'::text))) with check ((select public.has_permission('resources.manage'::text)));
alter policy "subject_groups_read" on public.subject_groups using ((is_active OR (select public.is_staff())));
alter policy "subject_groups_write" on public.subject_groups using ((select public.has_permission('exam_config.manage'::text))) with check ((select public.has_permission('exam_config.manage'::text)));
alter policy "subjects_read" on public.subjects using ((is_active OR (select public.is_staff())));
alter policy "subjects_write" on public.subjects using (((select public.has_permission('syllabus.manage'::text)) OR (select public.has_permission('exam_config.manage'::text)))) with check (((select public.has_permission('syllabus.manage'::text)) OR (select public.has_permission('exam_config.manage'::text))));
alter policy "subscription_events_read" on public.subscription_events using (((user_id = (select auth.uid())) OR (select public.has_permission('payments.verify'::text)) OR (select public.has_permission('users.manage'::text))));
alter policy "topics_read" on public.topics using ((is_active OR (select public.is_staff())));
alter policy "topics_write" on public.topics using (((select public.has_permission('syllabus.manage'::text)) OR (select public.has_permission('exam_config.manage'::text)))) with check (((select public.has_permission('syllabus.manage'::text)) OR (select public.has_permission('exam_config.manage'::text))));
alter policy "training_enrolments_own" on public.training_enrolments using (((user_id = (select auth.uid())) OR (select public.is_staff())));
alter policy "training_stats_own" on public.training_stats using (((user_id = (select auth.uid())) OR (select public.is_staff())));
alter policy "usage_permissions_rw" on public.usage_permissions using ((select public.has_permission('papers.manage'::text))) with check ((select public.has_permission('papers.manage'::text)));
alter policy "user_devices_read" on public.user_devices using (((user_id = (select auth.uid())) OR (select public.has_permission('users.manage'::text))));
alter policy "user_roles_delete" on public.user_roles using (((select public.has_permission('roles.manage'::text)) AND ((role <> 'super_admin'::app_role) OR (select public.is_super_admin())) AND (user_id <> (select auth.uid()))));
alter policy "user_roles_insert" on public.user_roles with check (((select public.has_permission('roles.manage'::text)) AND ((role <> 'super_admin'::app_role) OR (select public.is_super_admin()))));
alter policy "user_roles_select" on public.user_roles using (((user_id = (select auth.uid())) OR (select public.has_permission('roles.manage'::text))));
alter policy "user_sessions_read" on public.user_sessions using (((user_id = (select auth.uid())) OR (select public.has_permission('users.manage'::text))));

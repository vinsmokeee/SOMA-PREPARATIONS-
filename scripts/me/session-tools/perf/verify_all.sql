begin;
create temp table t_cmp (v text, uid uuid, po_pe jsonb, po_me jsonb, prog jsonb, qcount bigint, batches jsonb, ms numeric) on commit drop;
grant all on t_cmp to authenticated;
do $$
declare r record; t0 timestamptz;
begin
  for r in select id from public.profiles loop
    perform set_config('request.jwt.claims', json_build_object('sub', r.id, 'role', 'authenticated')::text, true);
    perform set_config('role', 'authenticated', true);
    t0 := clock_timestamp();
    insert into t_cmp select 'old', r.id, public.practice_options('PE'), public.practice_options('ME'), public.my_me_progress(),
      (select count(*) from public.questions), (select coalesce(jsonb_agg(b order by b.batch), '[]') from public.question_batches_waiting() b),
      extract(epoch from clock_timestamp()-t0)*1000;
    perform set_config('role', 'postgres', true);
  end loop;
end $$;
-- Speed (performance audit, 1 Dec 2026): entry_fits() ran once per question and re-read the student's profile each
-- time (SECURITY DEFINER + SET search_path on every call too). Over the 16,908 questions that cost ~2.1 s per page
-- part and grew with every batch. Now the entry and each paper's verdict are looked up once per request (transaction-
-- local memo) - same rules, same answers: checked on the live data for every profile, 0 differing rows; 2,087 ms ->
-- 137 ms for all questions.
-- The memo is cleared whenever a profile's entry changes in the same transaction (trigger below).
create or replace function public.entry_fits(_stage public.exam_stage, _paper uuid, _category uuid, _spec uuid, _group uuid)
returns boolean
language plpgsql
stable
as $$
declare
  _uid uuid := auth.uid();
  _memo text[];
  _c uuid; _s uuid; _g uuid;
  _pk text; _pv text; _scope text;
begin
  if _uid is null or _stage = 'PE' then
    return true;
  end if;
  if _paper is null and _category is null and _spec is null and _group is null then
    return false;  -- unclassified ME content is never shown to students
  end if;
  _memo := string_to_array(nullif(current_setting('soma.entry_memo', true), ''), '|');
  if _memo is null or _memo[1] is distinct from _uid::text then
    select p.entry_category_id, p.specialisation_id, coalesce(p.subject_group_id, sp.subject_group_id) into _c, _s, _g
    from public.profiles p left join public.specialisations sp on sp.id = p.specialisation_id
    where p.id = _uid;
    perform set_config('soma.entry_memo', concat_ws('|', _uid::text, coalesce(_c::text, ''), coalesce(_s::text, ''), coalesce(_g::text, '')), true);
    perform set_config('soma.paper_memo', '', true);
  else
    _c := nullif(_memo[2], '')::uuid; _s := nullif(_memo[3], '')::uuid; _g := nullif(_memo[4], '')::uuid;
  end if;
  if _category is not null and _category is distinct from _c then return false; end if;
  if _spec is not null and _spec is distinct from _s then return false; end if;
  if _group is not null and _group is distinct from _g then return false; end if;
  if _paper is not null then
    _pk := _paper::text;
    _pv := substring(coalesce(current_setting('soma.paper_memo', true), '') from _pk || '=([01])');
    if _pv is null then
      select bank_scope into _scope from public.exam_papers where id = _paper;
      _pv := case
        when _c is null or not exists (select 1 from public.exam_paper_categories where paper_id = _paper and category_id = _c) then '0'
        when _scope = 'specialisation' and _s is null then '0'
        when _scope = 'subject_group' and _s is null and _g is null then '0'
        else '1' end;
      perform set_config('soma.paper_memo', coalesce(current_setting('soma.paper_memo', true), '') || _pk || '=' || _pv || ';', true);
    end if;
    if _pv = '0' then return false; end if;
  end if;
  return true;
end;
$$;
revoke all on function public.entry_fits(public.exam_stage, uuid, uuid, uuid, uuid) from public, anon, authenticated;

create or replace function public.clear_entry_memo()
returns trigger
language plpgsql
set search_path = ''
as $$
begin
  perform set_config('soma.entry_memo', '', true);
  perform set_config('soma.paper_memo', '', true);
  return null;
end;
$$;
revoke all on function public.clear_entry_memo() from public, anon, authenticated;

drop trigger if exists profiles_clear_entry_memo on public.profiles;
create trigger profiles_clear_entry_memo
  after update of entry_category_id, specialisation_id, subject_group_id on public.profiles
  for each statement execute function public.clear_entry_memo();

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

-- Speed (performance audit, 1 Dec 2026): practice_options() re-ran the practice pool (every published MCQ checked
-- against the student's entry) once for the total, once for mistakes, once for the subject counts and again for every
-- subject's topic list. ME took ~0.9 s. Now the pool is built once per call and reused; the result is the same JSON.
create or replace function public.practice_options(_stage public.exam_stage)
returns jsonb
language plpgsql
stable
security definer
set search_path = ''
as $$
declare _out jsonb;
begin
  if auth.uid() is null then
    raise exception 'NOT_SIGNED_IN' using errcode = '42501';
  end if;
  with pool as materialized (
    select p.id from public.practice_pool(_stage) p(id)
  ), qs as materialized (
    select q.id, q.subject_id, q.topic_id from public.questions q join pool on pool.id = q.id
  )
  select jsonb_build_object(
    'full_access', public.has_stage_access(_stage) or public.has_permission('exams.manage'),
    'total', (select count(*) from pool),
    'mistakes', (select count(*) from public.my_latest_answers() la
                 where la.is_correct is false and la.question_id in (select id from pool)),
    'subjects', coalesce((
      select jsonb_agg(jsonb_build_object(
        'id', s.id, 'name', s.name, 'available', s.n,
        'topics', coalesce((
          select jsonb_agg(jsonb_build_object('id', t.id, 'name', t.name, 'available', t.n) order by t.sort_order, t.name)
          from (
            select tp.id, tp.name, tp.sort_order, count(*) as n
            from public.topics tp join qs on qs.topic_id = tp.id
            where tp.subject_id = s.id
            group by tp.id, tp.name, tp.sort_order
          ) t), '[]'::jsonb)
      ) order by s.sort_order)
      from (
        select sb.id, sb.name, sb.sort_order, count(*) as n
        from public.subjects sb join qs on qs.subject_id = sb.id
        where sb.stage = _stage
        group by sb.id, sb.name, sb.sort_order
      ) s), '[]'::jsonb)
  ) into _out;
  return _out;
end;
$$;
revoke execute on function public.practice_options(public.exam_stage) from public, anon;
grant execute on function public.practice_options(public.exam_stage) to authenticated;

-- Speed (performance audit, 1 Dec 2026): the admin review page and "Publish batch" scanned the ai_review data of every
-- question to find waiting batches (252 ms, growing with the bank). One added index (nothing restructured or removed)
-- makes the batch list ~10 ms and a single batch lookup ~1 ms (measured on the live data).
create index if not exists questions_review_batch_idx on public.questions (status, (ai_review ->> 'batch'), created_at);

-- Same result: on the live data no question has a 'batch' key whose value is null (checked 1 Dec 2026).
create or replace function public.question_batches_waiting()
returns table (batch text, waiting bigint, first_added timestamptz)
language sql
stable
set search_path = ''
as $$
  select q.ai_review ->> 'batch', count(*), min(q.created_at)
  from public.questions q
  where q.status = 'awaiting_review' and q.ai_review ->> 'batch' is not null
  group by 1 order by 3;
$$;
revoke all on function public.question_batches_waiting() from public, anon;
grant execute on function public.question_batches_waiting() to authenticated;

-- Speed (performance audit, 1 Dec 2026): opening ONE ME paper computed progress, question-type counts, sections and
-- mock readiness for all three papers. my_me_progress() now takes an optional paper id; called without it, it returns
-- all papers exactly as before (ME home, Analytics, Notebook).
drop function if exists public.my_me_progress();
create function public.my_me_progress(_paper uuid default null)
returns jsonb
language sql
stable
security definer
set search_path = ''
as $$
  with me as (
    select entry_category_id as cat from public.profiles where id = auth.uid()
  ), papers as (
    select p.id, p.paper_number, p.title, p.weightage_percent,
           coalesce(g.duration_minutes, p.duration_minutes) as duration_minutes, coalesce(g.max_marks, p.max_marks) as max_marks,
           coalesce(g.reading_minutes, p.reading_minutes) as reading_minutes
    from public.exam_papers p
    left join public.paper_group_settings g on g.paper_id = p.id and g.subject_group_id = public.my_subject_group()
    join public.exam_paper_categories pc on pc.paper_id = p.id
    join me on me.cat = pc.category_id
    where p.stage = 'ME' and (_paper is null or p.id = _paper)
  ), marked as (  -- the latest completed evaluation of each of the caller's ME answers
    select distinct on (aa.id) q.paper_id, q.question_type, t.name as topic, a.id as attempt_id,
           ev.score, ev.max_score, ev.score / ev.max_score * 100 as pct, ev.completed_at
    from public.attempt_answers aa
    join public.exam_attempts a on a.id = aa.attempt_id and a.user_id = auth.uid()
    join public.exam_questions eq on eq.id = aa.exam_question_id
    join public.questions q on q.id = eq.question_id and q.stage = 'ME' and (_paper is null or q.paper_id = _paper)
      and public.entry_fits(q.stage, q.paper_id, q.category_id, q.specialisation_id, q.subject_group_id)  -- current subject only
    left join public.topics t on t.id = q.topic_id
    join public.evaluations ev on ev.answer_id = aa.id and ev.status = 'completed' and ev.max_score > 0 and ev.score is not null
      and coalesce(ev.scored, true)  -- feedback-only evaluations have no mark
    order by aa.id, ev.completed_at desc
  )
  select coalesce(jsonb_agg(jsonb_build_object(
    'id', p.id, 'number', p.paper_number, 'title', p.title, 'weight', p.weightage_percent,
    'duration_minutes', p.duration_minutes, 'max_marks', p.max_marks, 'reading_minutes', p.reading_minutes,
    'marked', (select count(*) from marked m where m.paper_id = p.id),
    'recent', (select round(avg(r.pct)) from (select m.pct from marked m where m.paper_id = p.id order by m.completed_at desc limit 10) r),
    'types', (select coalesce(jsonb_agg(jsonb_build_object('type', x.question_type, 'count', x.n) order by x.question_type), '[]'::jsonb) from (
        select q.question_type, count(*) as n from public.questions q
        where q.paper_id = p.id and q.status = 'published' and q.stage = 'ME' and q.question_type <> 'mcq'
          and q.origin is distinct from 'current_affairs'
          and public.entry_fits(q.stage, q.paper_id, q.category_id, q.specialisation_id, q.subject_group_id)
        group by q.question_type) x),
    'by_type', (select coalesce(jsonb_agg(jsonb_build_object('label', y.question_type, 'pct', y.pct, 'n', y.n)), '[]'::jsonb) from (
        select m.question_type, round(avg(m.pct)) as pct, count(*) as n from marked m where m.paper_id = p.id group by m.question_type) y),
    'by_topic', (select coalesce(jsonb_agg(jsonb_build_object('label', z.topic, 'pct', z.pct, 'n', z.n)), '[]'::jsonb) from (
        select m.topic, round(avg(m.pct)) as pct, count(*) as n from marked m where m.paper_id = p.id and m.topic is not null group by m.topic) z),
    'mocks', (select coalesce(jsonb_agg(jsonb_build_object('at', k.submitted_at, 'pct', k.pct) order by k.submitted_at), '[]'::jsonb) from (
        -- written marks (latest evaluations) plus the automatically marked multiple-choice questions
        select a.submitted_at,
               round((coalesce(sum(m.score), 0) + coalesce(max(a.score), 0))
                     / nullif(coalesce(nullif(max(e.total_marks), 0), max(a.max_score)), 0) * 100) as pct
        from public.exam_attempts a
        join public.exams e on e.id = a.exam_id and e.kind = 'mock' and e.stage = 'ME' and e.paper_id = p.id
        left join marked m on m.attempt_id = a.id
        where a.user_id = auth.uid() and a.status in ('submitted', 'auto_submitted')
          and public.exam_fits_me(e.id)  -- mocks of the current subject only
        group by a.id, a.submitted_at
        having count(m.attempt_id) > 0 or coalesce(max(a.score), 0) > 0) k),
    'mock_ready', public.paper_mock_ready(p.id),
    'pattern', (select coalesce(jsonb_agg(jsonb_build_object('title', b.title, 'type', b.question_type, 'count', b.question_count,
        'marks_each', b.marks_each, 'answer_any', b.answer_any) order by b.sort_order, b.created_at), '[]'::jsonb)
        from public.paper_sections_for_me(p.id) b)
  ) order by p.paper_number), '[]'::jsonb)
  from papers p
  where auth.uid() is not null;
$$;
revoke all on function public.my_me_progress(uuid) from public, anon;
grant execute on function public.my_me_progress(uuid) to authenticated, service_role;

do $$
declare r record; t0 timestamptz;
begin
  for r in select id from public.profiles loop
    perform set_config('request.jwt.claims', json_build_object('sub', r.id, 'role', 'authenticated')::text, true);
    perform set_config('role', 'authenticated', true);
    t0 := clock_timestamp();
    insert into t_cmp select 'new', r.id, public.practice_options('PE'), public.practice_options('ME'), public.my_me_progress(),
      (select count(*) from public.questions), (select coalesce(jsonb_agg(b order by b.batch), '[]') from public.question_batches_waiting() b),
      extract(epoch from clock_timestamp()-t0)*1000;
    perform set_config('role', 'postgres', true);
  end loop;
end $$;
select (select count(*) from t_cmp o join t_cmp n on n.uid=o.uid and n.v='new' where o.v='old') profiles,
 (select count(*) from t_cmp o join t_cmp n on n.uid=o.uid and n.v='new' where o.v='old' and (o.po_pe is distinct from n.po_pe or o.po_me is distinct from n.po_me or o.prog is distinct from n.prog or o.qcount <> n.qcount or o.batches is distinct from n.batches)) differing,
 (select round(sum(ms)) from t_cmp where v='old') old_total_ms, (select round(sum(ms)) from t_cmp where v='new') new_total_ms,
 (select round(max(ms)) from t_cmp where v='old') old_max_ms, (select round(max(ms)) from t_cmp where v='new') new_max_ms;
rollback;

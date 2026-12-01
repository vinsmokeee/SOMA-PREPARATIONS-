-- Undo 20261231002800 (only if ever needed): back to computing every time. No student data is touched.
begin;
drop function if exists public.my_me_progress(uuid);
drop function if exists public.practice_options(public.exam_stage);
drop function if exists public.cached_summary(text, text);
alter function public.my_me_progress_fresh(uuid) rename to my_me_progress;
alter function public.practice_options_fresh(public.exam_stage) rename to practice_options;
grant execute on function public.my_me_progress(uuid) to authenticated, service_role;
grant execute on function public.practice_options(public.exam_stage) to authenticated, service_role;
do $$ declare t text; begin
  foreach t in array array['questions','exam_papers','exam_paper_categories','paper_blueprint_sections','paper_group_settings','subjects','topics','specialisations','subject_groups'] loop
    execute format('drop trigger if exists %I on public.%I', t || '_bump_content_ver', t); end loop;
  foreach t in array array['exam_attempts','attempt_answers','evaluations','entitlements','profiles'] loop
    execute format('drop trigger if exists %I on public.%I', t || '_bump_user_ver', t); end loop;
end $$;
drop table if exists public.student_summaries, public.summary_user_versions, public.summary_versions;
notify pgrst, 'reload schema';
commit;

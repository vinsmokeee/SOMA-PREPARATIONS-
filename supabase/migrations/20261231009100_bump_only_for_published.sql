-- Students' cached summaries are thrown away when question content changes (founder, 21 Dec 2026: "it has become slow").
-- Until now ANY change to ANY question did that, including every editor click on a draft and every bulk load of drafts,
-- so students kept paying for fresh (0.6-6 s) summaries. Students only ever see PUBLISHED questions, and every summary
-- function reads only published ones (checked: my_me_progress_fresh, practice_options_fresh, practice_pool, paper_mock_ready,
-- pick_me_groups use status = 'published'), so the version now moves only when a published question is added, changed,
-- removed, published or unpublished. Other tables keep their old triggers. TRUNCATE still always bumps.
-- Known small edge: changing the topic/paper of a question that is NOT published but that a student answered long ago
-- shows in that student's cached summary only after their next answer (previously at once).
-- Bulk scripts that "disable trigger questions_bump_content_ver" keep working (that name is the UPDATE trigger).
-- Undo: drop the four triggers below and re-create the old one:
--   create trigger questions_bump_content_ver after insert or update or delete or truncate on public.questions for each statement execute function public.bump_content_ver();
create or replace function public.bump_content_ver_ins()
returns trigger language plpgsql security definer set search_path = '' as $$
begin
  if exists (select 1 from nt where status = 'published') then
    update public.summary_versions set content_ver = content_ver + 1 where id;
  end if;
  return null;
end $$;

create or replace function public.bump_content_ver_upd()
returns trigger language plpgsql security definer set search_path = '' as $$
begin
  if exists (select 1 from nt where status = 'published') or exists (select 1 from ot where status = 'published') then
    update public.summary_versions set content_ver = content_ver + 1 where id;
  end if;
  return null;
end $$;

create or replace function public.bump_content_ver_del()
returns trigger language plpgsql security definer set search_path = '' as $$
begin
  if exists (select 1 from ot where status = 'published') then
    update public.summary_versions set content_ver = content_ver + 1 where id;
  end if;
  return null;
end $$;
revoke all on function public.bump_content_ver_ins(), public.bump_content_ver_upd(), public.bump_content_ver_del() from public, anon, authenticated;

drop trigger if exists questions_bump_content_ver on public.questions;
create trigger questions_bump_content_ver
  after update on public.questions referencing old table as ot new table as nt
  for each statement execute function public.bump_content_ver_upd();
create trigger questions_bump_content_ver_ins
  after insert on public.questions referencing new table as nt
  for each statement execute function public.bump_content_ver_ins();
create trigger questions_bump_content_ver_del
  after delete on public.questions referencing old table as ot
  for each statement execute function public.bump_content_ver_del();
create trigger questions_bump_content_ver_trunc
  after truncate on public.questions
  for each statement execute function public.bump_content_ver();

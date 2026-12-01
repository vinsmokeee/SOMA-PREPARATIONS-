-- Student summaries (20261231002800): bump a student's version only on changes that can change their progress or
-- practice menu. Both count ONLY submitted work (submitted / auto-submitted attempts, completed evaluations), so
-- answers saved inside a running mock no longer reset the summaries (load test, 1 Dec 2026: every saved answer reset
-- them, leaving them useless during exams, and two saves in the same account could deadlock on the version row).
--   attempt_answers: only when the attempt is already submitted (late changes, e.g. marking corrections).
--   exam_attempts:   insert/delete of a non-running attempt, or a change of status or score.
--   evaluations:     any insert/delete, or a change of status, score or max score.
--   profiles:        a change of entry (category, subject, Paper II group) or pathway.
--   entitlements:    any change.
create or replace function public.bump_user_ver_row()
returns trigger language plpgsql security definer set search_path = '' as $$
declare _r record; _uid uuid;
begin
  _r := case when tg_op = 'DELETE' then old else new end;
  if tg_table_name in ('exam_attempts', 'entitlements') then
    _uid := _r.user_id;
  elsif tg_table_name = 'profiles' then
    _uid := _r.id;
  elsif tg_table_name = 'attempt_answers' then
    select a.user_id into _uid from public.exam_attempts a where a.id = _r.attempt_id and a.status <> 'in_progress';
  elsif tg_table_name = 'evaluations' then
    select a.user_id into _uid from public.attempt_answers aa join public.exam_attempts a on a.id = aa.attempt_id
    where aa.id = _r.answer_id;
  end if;
  if _uid is not null and exists (select 1 from auth.users where id = _uid) then
    perform public.bump_user_ver(_uid);
  end if;
  return null;
end $$;
revoke all on function public.bump_user_ver_row() from public, anon, authenticated;

drop trigger if exists exam_attempts_bump_user_ver on public.exam_attempts;
create trigger exam_attempts_bump_user_ver after insert on public.exam_attempts
  for each row when (new.status <> 'in_progress') execute function public.bump_user_ver_row();
create trigger exam_attempts_bump_user_ver_del after delete on public.exam_attempts
  for each row when (old.status <> 'in_progress') execute function public.bump_user_ver_row();
create trigger exam_attempts_bump_user_ver_upd after update of status, score, max_score on public.exam_attempts
  for each row when (old.status is distinct from new.status or old.score is distinct from new.score or old.max_score is distinct from new.max_score)
  execute function public.bump_user_ver_row();

drop trigger if exists evaluations_bump_user_ver on public.evaluations;
create trigger evaluations_bump_user_ver after insert or delete on public.evaluations
  for each row execute function public.bump_user_ver_row();
create trigger evaluations_bump_user_ver_upd after update on public.evaluations
  for each row when (old.status is distinct from new.status or old.score is distinct from new.score
                     or old.max_score is distinct from new.max_score or old.scored is distinct from new.scored)
  execute function public.bump_user_ver_row();

drop trigger if exists profiles_bump_user_ver on public.profiles;
create trigger profiles_bump_user_ver after update of entry_category_id, specialisation_id, subject_group_id, pathway on public.profiles
  for each row execute function public.bump_user_ver_row();

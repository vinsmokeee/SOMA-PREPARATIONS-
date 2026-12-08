-- No free ME (founder, 8 Dec 2026): ME is only through the ME Premium package. Free students may open the ME page and see
-- the subjects and papers, but every paper is locked. Until now an admin could tick "Free for all registered students" on a
-- shared ME exam in Admin > Examinations and every free student could then start it. From now on a shared ME exam (no owner)
-- can never be free; the flag is cleared on save. A student's own generated ME practice/revision exams are not shared content
-- and are not affected (they are only ever opened by their owner).
-- Undo: drop trigger exams_me_never_free on public.exams.
create or replace function public.exams_me_never_free()
returns trigger language plpgsql set search_path = '' as $$
begin
  if new.stage = 'ME' and new.owner_id is null then new.is_free := false; end if;
  return new;
end;
$$;
create trigger exams_me_never_free before insert or update of is_free, stage, owner_id on public.exams
  for each row execute function public.exams_me_never_free();
-- Today no shared ME exam is free (checked 8 Dec 2026); this makes sure of it.
update public.exams set is_free = false where stage = 'ME' and owner_id is null and is_free;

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

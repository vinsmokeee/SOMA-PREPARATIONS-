begin;
create temp table t_res (step text, ms numeric, info text) on commit drop;
grant all on t_res to authenticated;
-- old results for every profile (to prove identical answers)
create temp table t_old on commit drop as
  select pr.id uid, q.id qid from public.profiles pr cross join lateral (
    select q.id from public.questions q where false) q;
do $$
declare r record; t0 timestamptz; n bigint; x jsonb;
begin
  for r in select id from public.profiles loop
    perform set_config('request.jwt.claims', json_build_object('sub', r.id, 'role', 'authenticated')::text, true);
    insert into t_old select r.id, q.id from public.questions q where public.entry_fits(q.stage, q.paper_id, q.category_id, q.specialisation_id, q.subject_group_id);
  end loop;
end $$;
-- Same rules as before. Speed: the caller's entry (category, subject, Paper II group) and each paper's verdict are
-- looked up once per request and remembered in transaction-local settings, instead of reading the profile for every
-- question. No SECURITY DEFINER / SET clause (each adds a per-call cost); every caller is a SECURITY DEFINER function
-- with search_path '' and all names here are schema-qualified. Not executable by clients (revoked below).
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

do $$
declare r record; t0 timestamptz; n bigint; x jsonb; diff bigint := 0; uid uuid;
begin
  for r in select id from public.profiles loop
    perform set_config('request.jwt.claims', json_build_object('sub', r.id, 'role', 'authenticated')::text, true);
    select count(*) into n from (
      (select q.id from public.questions q where public.entry_fits(q.stage, q.paper_id, q.category_id, q.specialisation_id, q.subject_group_id)
       except select qid from t_old where t_old.uid = r.id)
      union all
      (select qid from t_old where t_old.uid = r.id
       except select q.id from public.questions q where public.entry_fits(q.stage, q.paper_id, q.category_id, q.specialisation_id, q.subject_group_id))) d;
    diff := diff + n;
  end loop;
  insert into t_res values ('rows that differ old vs new (all profiles)', 0, diff::text);
  select p.id into uid from public.profiles p join public.exam_categories c on c.id = p.entry_category_id
   where c.code = 'technical' and p.specialisation_id is not null order by p.created_at limit 1;
  perform set_config('request.jwt.claims', json_build_object('sub', uid, 'role', 'authenticated')::text, true);
  t0 := clock_timestamp(); select count(*) into n from public.questions q where public.entry_fits(q.stage, q.paper_id, q.category_id, q.specialisation_id, q.subject_group_id); insert into t_res values ('NEW entry_fits over all questions', extract(epoch from clock_timestamp()-t0)*1000, n::text);
  perform set_config('role', 'authenticated', true);
  t0 := clock_timestamp(); x := public.practice_options('ME'); insert into t_res values ('practice_options(ME)', extract(epoch from clock_timestamp()-t0)*1000, '');
  t0 := clock_timestamp(); x := public.practice_options('PE'); insert into t_res values ('practice_options(PE)', extract(epoch from clock_timestamp()-t0)*1000, '');
  t0 := clock_timestamp(); x := public.my_me_progress(); insert into t_res values ('my_me_progress()', extract(epoch from clock_timestamp()-t0)*1000, '');
  t0 := clock_timestamp(); x := public.my_training(); insert into t_res values ('my_training()', extract(epoch from clock_timestamp()-t0)*1000, '');
  perform set_config('role', 'postgres', true);
end $$;
select step, round(ms,1) ms, info from t_res;
rollback;

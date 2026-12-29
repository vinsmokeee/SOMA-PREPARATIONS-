begin;
create temp table mk (i serial, cat text, entry text, paper text, outcome text, n int, marks numeric, total numeric, need_n int, ms int) on commit drop;
grant all on mk to authenticated; grant usage on sequence mk_i_seq to authenticated;
do $$
declare u uuid; e record; p record; att uuid; ex uuid; t0 timestamptz; res text; n int; m numeric; tot numeric; need int;
begin
  select pr.id into u from public.profiles pr where exists (select 1 from public.entitlements en join public.packages pk on pk.id=en.package_id where en.user_id=pr.id and pk.includes_me and en.revoked_at is null and en.ends_at>now())
    and not exists (select 1 from public.user_roles ur where ur.user_id=pr.id and ur.role::text<>'student') order by pr.created_at limit 1;
  if u is null then raise exception 'no ME student'; end if;
  for e in
    select * from (
      select c.code cat, c.id cid, s.name entry, s.id sid, null::uuid gid, s.sort_order so from public.specialisations s join public.exam_categories c on c.id=s.category_id where s.is_active and c.is_active and c.is_offered
      union all
      select c.code, c.id, coalesce(g.name,'(no group)'), null, g.id, 0 from public.exam_categories c
        left join lateral (select distinct sg.id, sg.name from public.paper_blueprint_sections b join public.exam_paper_categories pc on pc.paper_id=b.paper_id and pc.category_id=c.id join public.subject_groups sg on sg.id=b.subject_group_id) g on true
        where c.is_active and c.is_offered and not exists (select 1 from public.specialisations s where s.category_id=c.id and s.is_active)
    ) x order by cat, so, entry offset __OFF__ limit __LIM__
  loop
    perform set_config('request.jwt.claims','',true);
    begin
    update public.profiles set entry_category_id=e.cid, specialisation_id=e.sid, subject_group_id=e.gid, pathway='ME' where id=u;
    update public.profiles set entry_confirmed_at = now() where id=u;
    exception when others then insert into mk(cat,entry,paper,outcome) values (e.cat,e.entry,'-','ENTRY: '||sqlerrm); continue; end;
    for p in select ep.id, ep.code from public.exam_papers ep join public.exam_paper_categories pc on pc.paper_id=ep.id and pc.category_id=e.cid where ep.stage='ME' order by ep.code loop
      perform set_config('request.jwt.claims', json_build_object('sub',u,'role','authenticated')::text, true);
      perform set_config('soma.entry_memo','',true); perform set_config('soma.paper_memo','',true);
      perform set_config('role','authenticated',true);
      t0 := clock_timestamp(); att := null; n := null; m := null; tot := null;
      begin att := public.start_paper_mock(p.id); res := 'started'; exception when others then res := sqlerrm; end;
      perform set_config('role','postgres',true);
      select coalesce(sum(coalesce(answer_any, question_count)),0) into need from public.paper_sections_for_me(p.id);
      if att is not null then
        select a.exam_id into ex from public.exam_attempts a where a.id=att;
        select count(*), sum(eq.marks), (select total_marks from public.exams where id=ex) into n, m, tot from public.exam_questions eq where eq.exam_id=ex;
        if exists (select 1 from public.exam_questions eq join public.questions q on q.id=eq.question_id where eq.exam_id=ex and q.status<>'published') then res := 'USES UNPUBLISHED'; end if;
        if exists (select 1 from public.exam_questions eq join public.questions q on q.id=eq.question_id where eq.exam_id=ex and (q.paper_id<>p.id or (q.specialisation_id is not null and q.specialisation_id is distinct from e.sid))) then res := 'WRONG SUBJECT QUESTION'; end if;
        update public.exams set created_at = now() - interval '3 days' where id=ex;
      end if;
      insert into mk(cat,entry,paper,outcome,n,marks,total,need_n,ms) values (e.cat,e.entry,p.code,res,n,m,tot,need,extract(epoch from clock_timestamp()-t0)*1000);
    end loop;
  end loop;
end $$;
select cat,entry,paper,outcome,n,marks,total,need_n,ms from mk order by i;
rollback;

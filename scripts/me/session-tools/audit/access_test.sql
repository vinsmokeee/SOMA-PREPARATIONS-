begin;
create temp table pt (i serial, who text, kind text, name text, outcome text) on commit drop;
grant all on pt to anon, authenticated; grant usage on sequence pt_i_seq to anon, authenticated;
do $$
declare s uuid; o uuid; oatt uuid; oans uuid; pkg uuid; r record; n bigint; res text; who text; args text;
begin
  -- s: a plain student with no staff role and no package; o: another account that has attempts
  select p.id into s from public.profiles p where not exists (select 1 from public.user_roles ur where ur.user_id=p.id and ur.role::text<>'student')
     and not exists (select 1 from public.entitlements e where e.user_id=p.id) order by p.created_at desc limit 1;
  select a.user_id, a.id into o, oatt from public.exam_attempts a where a.user_id <> s order by a.started_at desc limit 1;
  select aa.id into oans from public.attempt_answers aa join public.exam_attempts a on a.id=aa.attempt_id where a.user_id<>s limit 1;
  select id into pkg from public.packages limit 1;
  insert into pt(who,kind,name,outcome) values ('setup','info','student found', (s is not null)::text), ('setup','info','other attempt found',(oatt is not null)::text), ('setup','info','other answer found',(oans is not null)::text);
  foreach who in array array['anon','student'] loop
    if who='anon' then perform set_config('request.jwt.claims','{"role":"anon"}',true); perform set_config('role','anon',true);
    else perform set_config('request.jwt.claims', json_build_object('sub',s,'role','authenticated','aal','aal1')::text, true); perform set_config('role','authenticated',true); end if;
    -- 1. rows visible in every table
    for r in select c.relname from pg_class c join pg_namespace n on n.oid=c.relnamespace where n.nspname='public' and c.relkind='r' order by 1 loop
      begin execute format('select count(*) from public.%I', r.relname) into n; res := n::text; exception when others then res := 'DENIED'; end;
      if res not in ('0','DENIED') then insert into pt(who,kind,name,outcome) values (who,'read',r.relname,res); end if;
    end loop;
    -- 2. writes that must not work
    for r in select * from (values
      ('raise own role', format('insert into public.user_roles(user_id, role) values (%L, ''super_admin'')', s)),
      ('give self a package', format('insert into public.entitlements(user_id, package_id) values (%L, %L)', s, pkg)),
      ('edit other profiles', format('update public.profiles set full_name = full_name where id <> %L', s)),
      ('edit questions', 'update public.questions set marks = marks'),
      ('edit options', 'update public.question_options set is_correct = is_correct'),
      ('delete questions', 'delete from public.questions'),
      ('delete audit log', 'delete from public.audit_logs'),
      ('edit packages price', 'update public.packages set status = status'),
      ('edit other attempts', format('update public.exam_attempts set score = 100 where user_id <> %L', s)),
      ('edit own attempt score', format('update public.exam_attempts set score = 100 where user_id = %L', s)),
      ('edit other answers', 'update public.attempt_answers set selected_option_id = selected_option_id'),
      ('approve orders', 'update public.orders set status = status'),
      ('edit app settings', 'update public.app_settings set value = value'),
      ('edit evaluations', 'update public.evaluations set status = status'),
      ('edit exam cycles', 'update public.exam_cycles set name = name'),
      ('add notification to others', format('insert into public.notifications(user_id, title) values (%L, ''x'')', o))
    ) v(label, q) loop
      begin execute r.q; get diagnostics n = row_count; res := case when n=0 then 'no rows changed' else 'CHANGED '||n||' ROWS' end;
      exception when others then res := 'refused: '||left(sqlerrm,60); end;
      insert into pt(who,kind,name,outcome) values (who,'write',r.label,res);
    end loop;
    -- 3. other people's exam and answers through functions
    for r in select * from (values
      ('get_attempt_paper of another', format('select public.get_attempt_paper(%L)::text', oatt)),
      ('get_attempt_result of another', format('select public.get_attempt_result(%L)::text', oatt)),
      ('submit_attempt of another', format('select public.submit_attempt(%L)::text', oatt)),
      ('answer_read_info of another', format('select public.answer_read_info(%L)::text', oans)),
      ('arrange_answer_pages of another', format('select public.arrange_answer_pages(%L, ''{}'')::text', oans)),
      ('answer_upload_allowed of another', format('select public.answer_upload_allowed(%L)::text', oans))
    ) v(label, q) loop
      begin execute r.q into res; res := 'RETURNED: '||left(coalesce(res,'null'),70); exception when others then res := 'refused: '||left(sqlerrm,60); end;
      insert into pt(who,kind,name,outcome) values (who,'cross',r.label,res);
    end loop;
    -- 4. every function this role may call, with empty input
    for r in select p.oid, p.proname, p.proretset, p.prorettype = 'void'::regtype isvoid,
        (select string_agg('null::'||format_type(t,null), ', ' order by ord) from unnest(p.proargtypes) with ordinality u(t,ord)) a
      from pg_proc p join pg_namespace n on n.oid=p.pronamespace
      where n.nspname='public' and p.prokind='f' and p.prorettype<>'trigger'::regtype and has_function_privilege(current_user, p.oid, 'execute')
        and p.proname ~ '^(admin_|ai_|abuse_|editor_|publish|approve|grant|verify|reject|import|staff_|question_batch|assign|set_|delete_|remove_|archive|unpublish|save_question|bulk|refresh_|keep_warm|run_|backup|monitor|retention|ca_run|ca_admin|order_|payment)'
      order by p.proname loop
      begin
        if r.isvoid then execute format('select public.%I(%s)', r.proname, coalesce(r.a,'')); res := 'RAN (no output)';
        else execute format('select left((select jsonb_agg(x) from public.%I(%s) x)::text, 90)', r.proname, coalesce(r.a,'')) into res; res := 'RETURNED: '||coalesce(res,'null'); end if;
      exception when others then res := 'refused: '||left(sqlerrm,50); end;
      insert into pt(who,kind,name,outcome) values (who,'fn',r.proname,res);
    end loop;
    perform set_config('role','postgres',true);
  end loop;
end $$;
select who, kind, name, outcome from pt order by i;
rollback;

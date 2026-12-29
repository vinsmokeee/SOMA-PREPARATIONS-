begin;
create temp table jr (i serial, step text, info text) on commit drop;
grant all on jr to authenticated; grant usage on sequence jr_i_seq to authenticated;
do $$
declare u uuid; ex uuid; att uuid; pp jsonb; rr jsonb; q jsonb; s jsonb; t0 timestamptz; eq uuid; opt uuid; k int := 0; txt text;
begin
  select pr.id into u from public.profiles pr where exists (select 1 from public.entitlements en join public.packages pk on pk.id=en.package_id where en.user_id=pr.id and pk.includes_pe and en.revoked_at is null and en.ends_at>now())
    and not exists (select 1 from public.user_roles ur where ur.user_id=pr.id and ur.role::text<>'student') order by pr.created_at limit 1;
  perform set_config('request.jwt.claims', json_build_object('sub',u,'role','authenticated')::text, true);
  perform set_config('role','authenticated',true);
  t0 := clock_timestamp();
  begin att := public.create_mock_test('PE'); select exam_id into ex from public.exam_attempts where id=att; insert into jr(step,info) values ('PE mock built', round(extract(epoch from clock_timestamp()-t0)*1000)||' ms');
  exception when others then insert into jr(step,info) values ('PE mock built','FAILED '||sqlerrm); end;
  if ex is not null then
    
    t0 := clock_timestamp(); pp := public.get_attempt_paper(att); txt := pp::text;
    insert into jr(step,info) values ('paper opened', round(extract(epoch from clock_timestamp()-t0)*1000)||' ms; keys '||(select string_agg(key,',') from jsonb_object_keys(pp) key)||'; size '||length(txt));
    insert into jr(step,info) values ('paper hides answers', 'is_correct:'||(txt ~ 'is_correct')||' explanation:'||(txt ~ '"explanation"')||' model_answer:'||(txt ~ 'model_answer'));
    for eq, opt in select x.id, (select o.id from public.question_options o where o.question_id=x.question_id order by o.position limit 1) from public.exam_questions x where x.exam_id=ex order by x.position limit 5 loop
      t0 := clock_timestamp(); s := public.save_answer(att, eq, opt, false, null, false, 5, null); k := k+1;
      if k=1 then insert into jr(step,info) values ('answer saved', round(extract(epoch from clock_timestamp()-t0)*1000)||' ms '||left(s::text,80)); end if;
    end loop;
    begin rr := public.get_attempt_result(att); insert into jr(step,info) values ('result before submit','LEAK: returned'); exception when others then insert into jr(step,info) values ('result before submit','refused: '||sqlerrm); end;
    t0 := clock_timestamp(); s := public.submit_attempt(att); insert into jr(step,info) values ('submitted', round(extract(epoch from clock_timestamp()-t0)*1000)||' ms '||left(s::text,160));
    t0 := clock_timestamp(); rr := public.get_attempt_result(att); insert into jr(step,info) values ('result opened', round(extract(epoch from clock_timestamp()-t0)*1000)||' ms; keys '||(select string_agg(key,',') from jsonb_object_keys(rr) key)||'; has explanations:'||(rr::text ~ 'explanation'));
    begin s := public.save_answer(att, eq, opt, false, null, false, 5, null); insert into jr(step,info) values ('save after submit','ALLOWED (bad)'); exception when others then insert into jr(step,info) values ('save after submit','refused: '||sqlerrm); end;
    t0 := clock_timestamp(); s := public.my_notebook('PE'); insert into jr(step,info) values ('notebook', round(extract(epoch from clock_timestamp()-t0)*1000)||' ms');
    t0 := clock_timestamp(); s := public.my_performance('PE'); insert into jr(step,info) values ('scores', round(extract(epoch from clock_timestamp()-t0)*1000)||' ms');
  end if;
  perform set_config('role','postgres',true);
  insert into jr(step,info) select 'questions in mock by section', string_agg(sec||':'||n, ', ') from (select section sec, count(*) n from public.exam_questions where exam_id=ex group by 1) z;
  insert into jr(step,info) select 'score stored', score::text||' / '||(select total_marks from public.exams where id=ex)||' status '||status from public.exam_attempts where id=att;
end $$;
select step, info from jr order by i;
rollback;

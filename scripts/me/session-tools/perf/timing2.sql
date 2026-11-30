begin;
create temp table t_res (step text, ms numeric, info text) on commit drop;
grant all on t_res to authenticated;
do $$
declare uid uuid; t0 timestamptz; x jsonb; p3 uuid; r uuid;
begin
  select p.id into uid from public.profiles p join public.exam_categories c on c.id = p.entry_category_id
   where c.code = 'technical' and p.specialisation_id is not null order by p.created_at limit 1;
  select id into p3 from public.exam_papers where code = 'me-technical-3';
  perform set_config('request.jwt.claims', json_build_object('sub', uid, 'role', 'authenticated')::text, true);
  perform set_config('role', 'authenticated', true);
  t0 := clock_timestamp(); x := public.my_me_progress(p3); insert into t_res values ('my_me_progress(one paper)', extract(epoch from clock_timestamp()-t0)*1000, '');
  t0 := clock_timestamp(); x := public.my_me_progress(); insert into t_res values ('my_me_progress(all)', extract(epoch from clock_timestamp()-t0)*1000, '');
  begin
    t0 := clock_timestamp(); r := public.start_paper_mock(p3); insert into t_res values ('start_paper_mock(Paper III)', extract(epoch from clock_timestamp()-t0)*1000, '');
  exception when others then insert into t_res values ('start_paper_mock(Paper III)', extract(epoch from clock_timestamp()-t0)*1000, sqlerrm); end;
  begin
    t0 := clock_timestamp(); r := public.create_mock_test('PE'); insert into t_res values ('create_mock_test(PE)', extract(epoch from clock_timestamp()-t0)*1000, '');
  exception when others then insert into t_res values ('create_mock_test(PE)', extract(epoch from clock_timestamp()-t0)*1000, sqlerrm); end;
  perform set_config('role', 'postgres', true);
end $$;
select step, round(ms,1) ms, info from t_res;
rollback;

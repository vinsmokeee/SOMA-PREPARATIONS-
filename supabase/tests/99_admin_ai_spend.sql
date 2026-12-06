begin;
select tests.create_user('ais-boss@test.bt') as b \gset
select tests.create_user('ais-stu@test.bt', 'Student') as s \gset
insert into public.user_roles (user_id, role) values (:'b', 'super_admin');
insert into public.ai_jobs (kind, provider, model, status, input, input_tokens, output_tokens, requested_by)
  values ('answer_feedback', 'anthropic', 'claude-opus-5-5', 'succeeded', '{}'::jsonb, 3000, 1500, :'s');
set local role authenticated;
select tests.login(:'s');
select tests.assert_fails($$select public.admin_ai_spend(4)$$, 'students cannot read AI spend');
select tests.assert_fails($$select public.admin_online_now()$$, 'students cannot read online now');
select tests.login(:'b');
select tests.assert((select (public.admin_ai_spend(4) -> 'students' -> 0 ->> 'tout')::int = 1500), 'AI spend lists the student with the output tokens');
select tests.assert((select jsonb_typeof(public.admin_ai_spend(4) -> 'exams') = 'array'), 'AI spend has an examinations list');
select tests.assert((select (public.admin_online_now() ->> 'online_15m')::int >= 0), 'online now returns a count');
rollback;

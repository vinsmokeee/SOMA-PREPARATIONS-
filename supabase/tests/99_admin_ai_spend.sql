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
-- funds ledger
select tests.login(:'s');
select tests.assert_fails($$insert into public.ai_funds (kind, amount_usd) values ('added', 100)$$, 'students cannot record funds');
select tests.assert_fails($$select public.admin_ai_funds()$$, 'students cannot read the funds');
select tests.login(:'b');
select tests.assert((public.admin_ai_funds() ->> 'has_baseline')::boolean = false, 'no baseline before any entry');
insert into public.ai_funds (kind, amount_usd, note) values ('added', 1000, 'first top-up');
select tests.assert((public.admin_ai_funds() ->> 'baseline_amount')::numeric = 0 and (public.admin_ai_funds() ->> 'added_since')::numeric = 1000, 'the first top-up is the baseline and counts as added');
select tests.assert_fails($$insert into public.ai_funds (kind, amount_usd) values ('added', 0)$$, 'an added amount must be above zero');
select tests.assert_fails($$update public.ai_funds set amount_usd = 1$$, 'the ledger cannot be edited');
select tests.assert_fails($$delete from public.ai_funds$$, 'the ledger cannot be deleted from');
insert into public.ai_funds (kind, amount_usd) values ('balance', 950);
select tests.assert((public.admin_ai_funds() ->> 'baseline_amount')::numeric = 950 and (public.admin_ai_funds() ->> 'added_since')::numeric = 0, 'a balance entry becomes the new starting point');
insert into public.ai_funds (kind, amount_usd) values ('added', 500);
select tests.assert((public.admin_ai_funds() ->> 'added_since')::numeric = 500, 'money added after the balance entry counts');
rollback;

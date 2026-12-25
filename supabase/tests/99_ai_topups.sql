-- AI marking top-ups (founder, 25 Dec 2026).
begin;
update public.app_settings set value = value || '{"gateway_provider": "testbank"}'::jsonb where key = 'payments.config';
select tests.create_user('tu-me@test.bt', 'Me') as s \gset
select tests.create_user('tu-free@test.bt', 'Free') as f \gset
select tests.create_user('tu-pe@test.bt', 'Pe') as p \gset
select tests.create_user('tu-boss@test.bt') as b \gset
insert into public.user_roles (user_id, role) values (:'b', 'super_admin');
select id as me from public.packages where slug = 'me-premium' \gset
select id as pe from public.packages where slug = 'pe-premium' \gset
select id as t25 from public.packages where slug = 'ai-marking-25' \gset
select id as t100 from public.packages where slug = 'ai-marking-100' \gset
select tests.assert((select array_agg(ai_evaluations || ':' || price::int order by sort_order) from public.packages where kind = 'ai_topup') = array['25:299', '50:499', '100:799'], 'three packs at the founder''s prices');
select tests.assert((select bool_and(status = 'coming_soon') from public.packages where kind = 'ai_topup'), 'packs start as coming soon');

-- The ME package gives 2 markings in this test.
update public.packages set ai_evaluations = 2 where id = :'me';
insert into public.entitlements (user_id, package_id, starts_at) values (:'s', :'me', now() - interval '1 day'), (:'p', :'pe', now() - interval '1 day');
insert into public.subjects (stage, slug, name, paper_id) values ('ME', 'tu-governance', 'Governance', '00000000-0000-4000-8000-000000000412');

-- Who sees them
set local role anon;
select tests.assert(not exists (select 1 from public.packages where kind = 'ai_topup') and exists (select 1 from public.packages where slug = 'pe-premium'), 'visitors never see top-ups, still see the packages');
set local role authenticated;
select tests.login(:'f');
select tests.assert(public.my_ai_topup() is null and not exists (select 1 from public.packages where kind = 'ai_topup'), 'free student sees nothing');
select tests.login(:'p');
select tests.assert(public.my_ai_topup() is null and not exists (select 1 from public.packages where kind = 'ai_topup'), 'PE-only student sees nothing');
select tests.login(:'s');
select tests.assert(jsonb_array_length(public.my_ai_topup() -> 'packs') = 3 and (public.my_ai_topup() ->> 'remaining')::int = 2, 'ME student sees 3 packs and what is left');
select tests.assert_fails(format($$select public.create_order(%L)$$, :'t25'), 'coming soon: cannot be bought by students');
reset role;
update public.packages set status = 'available' where kind = 'ai_topup';
set local role authenticated;
select tests.login(:'f');
select tests.assert_fails(format($$select public.create_order(%L)$$, :'t25'), 'free student cannot buy');
select tests.assert_fails(format($$select public.quote_order(%L)$$, :'t25'), 'free student gets no price');

-- Four written answers, only two markings: two are left waiting
select tests.login(:'b');
create temp table qs (i int, id uuid); grant all on qs to authenticated;
insert into qs select i, public.save_question(null, jsonb_build_object('stage','ME','question_type','essay','stem','Explain point number ' || i || ' about decentralisation and local government in detail.',
  'model_answer','A model answer of sufficient length for the test.','marks','10','is_free_sample',true,
  'subject_id',(select id from public.subjects where slug='tu-governance'),'paper_id','00000000-0000-4000-8000-000000000412'),
  '[]'::jsonb, '[{"label":"Content","description":"d","max_marks":10}]'::jsonb) from generate_series(1, 4) i;
select public.review_question(id, 'submit'), public.review_question(id, 'verify'), public.review_question(id, 'publish') from qs;
reset role;
update public.profiles set entry_category_id = (select id from public.exam_categories where code = 'administrative'), entry_confirmed_at = now() where id = :'s';
set local role authenticated;
select tests.login(:'s');
create temp table att (i int, a uuid); grant all on att to authenticated;
insert into att select i, public.create_written_practice(id, 30) from qs;
select public.save_answer(a, (public.get_attempt_paper(a) -> 'questions' -> 0 ->> 'exam_question_id')::uuid, null, false, 'A typed answer about local government, its powers and its duties.') from att;
select public.submit_attempt(a) from att;
create temp table r (i int, j jsonb); grant all on r to authenticated;
insert into r select i, public.start_attempt_marking(a) from att order by i;
select tests.assert((select count(*) from r where (j ->> 'no_allowance')::boolean) = 2, 'two answers could not be marked');
select tests.assert((public.my_ai_topup() ->> 'waiting')::int = 2 and (public.my_ai_topup() ->> 'remaining')::int = 0, 'the box says 2 answers are waiting');

-- Automatic payment: the bank confirms, markings are added once, the waiting answers are queued
select public.create_order(:'t25') as o \gset
select tests.assert((select amount = 299 and ai_evaluations = 25 from public.orders where id = :'o'), 'order remembers price and markings');
select (public.start_gateway_payment(:'o', 'testbank') ->> 'transaction_id') as tx \gset
select tests.assert((public.my_ai_topup() ->> 'remaining')::int = 0, 'nothing added before the bank confirms');
select tests.assert_fails($$insert into public.ai_topups (user_id, order_id, evaluations) select user_id, id, 999 from public.orders limit 1$$, 'students cannot add markings themselves');
reset role;
select set_config('request.jwt.claims', '', true);
update public.packages set ai_evaluations = 30 where id = :'t25';   -- a later change does not alter the order
select tests.assert_fails(format($$select public.confirm_payment(%L, 'B-1', 100)$$, :'tx'), 'too little money adds nothing');
select public.confirm_payment(:'tx', 'B-1', 299);
select public.confirm_payment(:'tx', 'B-1', 299);
select tests.assert((select count(*) = 1 and sum(evaluations) = 25 from public.ai_topups where user_id = :'s'), 'confirmed twice, added once, 25 as ordered');
select tests.assert((select count(*) from public.evaluations where requested_by = :'s' and status = 'queued') = 4, 'the two waiting answers were queued by themselves');
select tests.assert((select count(*) from public.entitlements where user_id = :'s') = 1, 'no access is made by a top-up');
select tests.assert(exists (select 1 from public.notifications where user_id = :'s' and kind = 'ai_topup' and body like '%2 answers%'), 'the student is told');
set local role authenticated;
select tests.login(:'s');
select tests.assert((public.my_ai_topup() ->> 'remaining')::int = 23 and (public.my_ai_topup() ->> 'limit')::int = 27 and (public.my_ai_topup() ->> 'waiting')::int = 0, '2 + 25, 4 used, 23 left');

-- A second pack adds up; a full refund takes only that one back
select public.create_order(:'t100') as o2 \gset
select (public.start_gateway_payment(:'o2', 'testbank') ->> 'transaction_id') as tx2 \gset
reset role;
select set_config('request.jwt.claims', '', true);
select public.confirm_payment(:'tx2', 'B-2', 799);
select tests.assert((public.evaluation_allowance_of(:'s') ->> 'remaining')::int = 123, 'packs add up');
set local role authenticated;
select tests.login(:'b');
select public.request_refund(:'o2', 799, 'Test refund') as rf \gset
select public.complete_refund(:'rf', true, null);
select tests.assert_fails(format($$select public.admin_grant_subscription(%L, %L, 30, 'complimentary', 'mistake')$$, :'f', :'t25'), 'a top-up cannot be granted as access');
reset role;
select set_config('request.jwt.claims', '', true);
select tests.assert((public.evaluation_allowance_of(:'s') ->> 'remaining')::int = 23, 'refunded pack is taken back');
select tests.assert((select status from public.entitlements where user_id = :'s') = 'active', 'the refund does not touch ME access');

-- Markings end with the ME access they were bought in
update public.entitlements set starts_at = now() - interval '10 days', ends_at = now() - interval '1 second' where user_id = :'s';
select tests.assert((public.evaluation_allowance_of(:'s') ->> 'topup')::int = 0, 'top-ups end when ME Premium ends');
set local role authenticated;
select tests.login(:'s');
select tests.assert(public.my_ai_topup() is null, 'and the box disappears');
select tests.assert(exists (select 1 from public.packages where id = :'t25') and not exists (select 1 from public.packages where slug = 'ai-marking-50'), 'old orders still show their name');
reset role;

-- A payment that cannot be settled tells the founder once
select public.flag_payment_problem(:'tx2', 'Check it'), public.flag_payment_problem(:'tx2', 'Check it');
select tests.assert((select count(*) from public.notifications where user_id = :'b' and kind = 'payment_problem') = 1, 'the founder is told once');
rollback;

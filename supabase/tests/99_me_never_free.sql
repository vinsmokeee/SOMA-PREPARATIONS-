-- No free ME: a shared ME exam can never be free, so free students cannot start it; ME Premium students can.
begin;
select tests.create_user('mf-boss@test.bt') as b \gset
select tests.create_user('mf-free@test.bt', 'Free') as f \gset
select tests.create_user('mf-prem@test.bt', 'Premium') as p \gset
insert into public.user_roles (user_id, role) values (:'b', 'super_admin');
insert into public.entitlements (user_id, package_id) values (:'p', (select id from public.packages where slug = 'me-premium'));
set local role authenticated;
select tests.login(:'b');
create temp table qq (n int, id uuid);
grant all on qq to authenticated;
insert into qq select n, public.save_question(null,
  jsonb_build_object('stage','PE','question_type','mcq','stem','Never free test question ' || n,'explanation','Because','is_free_sample', true,'subject_id',(select id from public.subjects where slug = 'data-interpretation')),
  '[{"body":"Right","is_correct":true},{"body":"Wrong","is_correct":false}]'::jsonb) from generate_series(1, 2) n;
select public.review_question(id, 'submit'), public.review_question(id, 'verify'), public.review_question(id, 'publish') from qq;
-- An admin tries to publish a shared ME exam as free.
insert into public.exams (slug, title, stage, kind, duration_minutes, is_free, status) values ('me-never-free-test', 'ME exam marked free by mistake', 'ME', 'practice', 30, true, 'draft') returning id as me_exam \gset
select tests.assert(not (select is_free from public.exams where id = :'me_exam'), 'a shared ME exam cannot be saved as free');
insert into public.exam_questions (exam_id, question_id, position) select :'me_exam', id, n from qq;
update public.exams set status = 'published', is_free = true where id = :'me_exam';
select tests.assert(not (select is_free from public.exams where id = :'me_exam'), 'and cannot be switched to free later');
-- PE is unchanged: a shared PE exam can still be free.
insert into public.exams (slug, title, stage, kind, duration_minutes, is_free, status) values ('pe-free-still-ok', 'PE free exam', 'PE', 'practice', 30, true, 'draft') returning id as pe_exam \gset
select tests.assert((select is_free from public.exams where id = :'pe_exam'), 'PE free exams still work');

select tests.login(:'f');
select tests.assert_fails(format($$select public.start_attempt(%L)$$, :'me_exam'), 'a free student cannot start an ME exam');
select tests.login(:'p');
select tests.assert(public.has_stage_access('ME'), 'an ME Premium student has ME access (starting also needs a confirmed subject)');
rollback;

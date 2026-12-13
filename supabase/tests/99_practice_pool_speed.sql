begin;
-- Phase 7 speed (7 Dec 2026): practice_pool() now checks the student's entry in one pass instead of calling
-- entry_fits() per question. This test builds questions with every mix of paper / category / specialisation /
-- subject group and checks that, for many kinds of students, the new pool is EXACTLY the old row-by-row result.
select tests.create_user('pp-med@test.bt') as med \gset
select tests.create_user('pp-agri@test.bt') as agri \gset
select tests.create_user('pp-tech@test.bt') as tech_nospec \gset
select tests.create_user('pp-dz@test.bt') as dz \gset
select tests.create_user('pp-none@test.bt') as noentry \gset
select tests.create_user('pp-bed@test.bt') as bed \gset
select tests.create_user('pp-medgrp@test.bt') as medgrp \gset
select tests.create_user('pp-free@test.bt') as free \gset
select tests.create_user('pp-staff@test.bt') as staff \gset
select tests.create_user('pp-boss@test.bt') as boss \gset
insert into public.user_roles (user_id, role) values (:'boss', 'super_admin'), (:'staff', 'super_admin');
insert into public.entitlements (user_id, package_id)
select u, (select id from public.packages where slug = 'me-premium')
from unnest(array[:'med', :'agri', :'tech_nospec', :'dz', :'noentry', :'bed', :'medgrp']::uuid[]) u;
select id as c_tech from public.exam_categories where code = 'technical' \gset
select id as c_dz from public.exam_categories where code = 'dzongkha' \gset
select id as s_med from public.specialisations where name = 'MBBS / Medicine' \gset
select id as s_agri from public.specialisations where name = 'Agriculture' \gset
select id as g1 from public.subject_groups order by sort_order, code limit 1 \gset
select id as g2 from public.subject_groups order by sort_order, code offset 1 limit 1 \gset
update public.profiles set entry_category_id = :'c_tech', specialisation_id = :'s_med' where id in (:'med', :'free', :'staff');
update public.profiles set entry_category_id = :'c_tech', specialisation_id = :'s_agri' where id = :'agri';
update public.profiles set entry_category_id = :'c_tech' where id = :'tech_nospec';
update public.profiles set entry_category_id = :'c_dz' where id = :'dz';
update public.profiles set entry_category_id = :'c_tech', subject_group_id = :'g1' where id = :'bed';
update public.profiles set entry_category_id = :'c_tech', specialisation_id = :'s_med', subject_group_id = :'g2' where id = :'medgrp';

-- Every mix the database allows (the allocation check refuses impossible ones): 12 ME papers + no paper,
-- x category (none/technical/dzongkha) x specialisation (none/med/agri) x group (none/g1/g2).
create temp table pp_mix (p uuid, c uuid, s uuid, g uuid);
insert into pp_mix
select p, c, s, g
from (select id from public.exam_papers where stage = 'ME' union all select null) pp(p),
     (values (null::uuid), (:'c_tech'::uuid), (:'c_dz'::uuid)) cc(c),
     (values (null::uuid), (:'s_med'::uuid), (:'s_agri'::uuid)) ss(s),
     (values (null::uuid), (:'g1'::uuid), (:'g2'::uuid)) gg(g);
do $$
declare r record; i int := 0; _boss uuid := (select id from auth.users where email = 'pp-boss@test.bt');
begin
  for r in select * from pp_mix loop
    i := i + 1;
    begin
      insert into public.questions (stage, question_type, stem, explanation, paper_id, category_id, specialisation_id, subject_group_id,
                                    status, verified_by, verified_at, origin, is_free_sample)
      values ('ME', 'mcq', 'PP mix ' || i, 'x', r.p, r.c, r.s, r.g, 'verified', _boss, now(), 'original', i % 7 = 0);
    exception when others then null;  -- a mix the allocation rules do not allow
    end;
  end loop;
end $$;
insert into public.question_options (question_id, label, body, is_correct, position)
select q.id, l, b, c, p from public.questions q, (values ('A', 'Right', true, 1), ('B', 'Wrong', false, 2), ('C', 'Wrong', false, 3), ('D', 'Wrong', false, 4)) o(l, b, c, p) where q.stem like 'PP mix %';
do $$
declare _id uuid;
begin
  for _id in select id from public.questions where stem like 'PP mix %' loop
    begin
      update public.questions set status = 'published' where id = _id;
    exception when others then null;  -- a mix the allocation rules do not allow stays unpublished
    end;
  end loop;
end $$;

-- The old rule, row by row, exactly as practice_pool was before this change.
create function pg_temp.old_pool(_stage public.exam_stage) returns setof uuid language sql stable as $$
  select q.id from public.questions q
  where q.status = 'published' and q.question_type = 'mcq' and q.stage = _stage
    and (q.is_free_sample or public.has_stage_access(_stage) or public.has_permission('exams.manage'))
    and public.entry_fits(q.stage, q.paper_id, q.category_id, q.specialisation_id, q.subject_group_id);
$$;
create function pg_temp.same(_uid uuid, _stage public.exam_stage) returns boolean language plpgsql as $$
declare _a uuid[]; _b uuid[];
begin
  perform tests.login(_uid);
  perform set_config('soma.entry_memo', '', false);
  perform set_config('soma.paper_memo', '', false);
  _a := array(select x from public.practice_pool(_stage) x order by 1);
  perform set_config('soma.entry_memo', '', false);
  perform set_config('soma.paper_memo', '', false);
  _b := array(select x from pg_temp.old_pool(_stage) x order by 1);
  return _a = _b;
end $$;

select tests.assert((select count(*) from public.questions where stem like 'PP mix %' and status = 'published') >= 100, 'at least 100 allowed mixes published');
select tests.assert(pg_temp.same(:'med', 'ME'), 'Medical student: same pool');
select tests.assert(pg_temp.same(:'agri', 'ME'), 'Agriculture student: same pool');
select tests.assert(pg_temp.same(:'tech_nospec', 'ME'), 'Technical student without a subject: same pool');
select tests.assert(pg_temp.same(:'dz', 'ME'), 'Dzongkha student: same pool');
select tests.assert(pg_temp.same(:'noentry', 'ME'), 'student without an entry: same pool');
select tests.assert(pg_temp.same(:'bed', 'ME'), 'student with a subject group only: same pool');
select tests.assert(pg_temp.same(:'medgrp', 'ME'), 'student with subject and own group: same pool');
select tests.assert(pg_temp.same(:'free', 'ME'), 'free student (free samples only): same pool');
select tests.assert(pg_temp.same(:'staff', 'ME'), 'staff without a package: same pool');
select tests.assert(pg_temp.same(null, 'ME'), 'not signed in: same pool');
select tests.assert(pg_temp.same(:'med', 'PE'), 'PE pool: same');
select tests.assert(pg_temp.same(:'dz', 'PE'), 'PE pool (Dzongkha student): same');
-- And the pools are not trivially empty or full: Medical sees some, never Agriculture-only questions.
select tests.login(:'med');
select tests.assert((select count(*) from public.practice_pool('ME') x join public.questions q on q.id = x where q.stem like 'PP mix %') between 1 and (select count(*) - 1 from public.questions where stem like 'PP mix %'), 'Medical pool is a real subset');
select tests.assert(not exists (select 1 from public.practice_pool('ME') x join public.questions q on q.id = x where q.specialisation_id = :'s_agri'), 'Medical pool has no Agriculture questions');

-- Admin question bank counts (question_status_counts): same numbers as counting every row, as the caller sees them.
select tests.login(:'boss');
set local role authenticated;
select tests.assert((select sum(n) from public.question_status_counts()) = (select count(*) from public.questions), 'staff: status counts add up to every question');
select tests.assert((select n from public.question_status_counts() where status = 'published') = (select count(*) from public.questions where status = 'published'), 'staff: published count is exact');
select tests.login(:'med');
select tests.assert(coalesce((select sum(n) from public.question_status_counts()), 0) = 0, 'student: counts nothing (cannot read questions)');
reset role;
rollback;

begin;
-- Subject desks: a Paper III question is on its subject desk, a Paper II question on its group desk, and an editor of that desk sees it.
select tests.create_user('sd-boss@test.bt') as b \gset
select tests.create_user('sd-ed@test.bt') as e \gset
insert into public.user_roles (user_id, role) values (:'b', 'super_admin');
select s.id as sp, s.code as spc from public.specialisations s where s.is_active and s.code not in ('microbiology', 'biotechnology', 'drungtsho') order by s.code limit 1 \gset
select id as p3 from public.exam_papers where code = 'me-technical-3' \gset
select tests.assert(exists (select 1 from public.editor_desks where code = 'sp-' || :'spc' and kind = 'subject'), 'every subject has a desk');
insert into public.questions (stage, question_type, stem, marks, paper_id, specialisation_id, status, origin)
values ('ME', 'short_answer', 'sd subject question', 5, :'p3', :'sp', 'awaiting_review', 'original');
select tests.assert((select desks @> array['sp-' || :'spc'] from public.questions where stem = 'sd subject question'), 'a Paper III question is on its subject desk');
insert into public.editor_assignments (user_id, desk) values (:'e', 'sp-' || :'spc');
set local role authenticated;
select tests.login(:'e');
select tests.assert((select (public.desk_counts('sp-' || :'spc')->>'all')::int >= 1), 'the subject editor sees the subject desk');
select tests.assert((select (public.desk_counts('english')->>'all')::int = 0), 'but not another desk');
reset role;
rollback;

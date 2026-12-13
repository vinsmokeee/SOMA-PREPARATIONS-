begin;
-- ME publish guard: a multiple-choice question needs exactly 4 options and marks above 0 to become published.
select tests.create_user('pfm-v@test.bt') as v \gset
select id as p from public.exam_papers where code = 'me-general-1' \gset
insert into public.questions (id, stage, question_type, stem, marks, paper_id, status, origin, verified_by, verified_at, explanation)
values ('00000000-0000-4000-8000-00000000f001', 'ME', 'mcq', 'pfm three options', 1, :'p', 'verified', 'original', :'v', now(), 'x'),
       ('00000000-0000-4000-8000-00000000f002', 'ME', 'mcq', 'pfm four options', 1, :'p', 'verified', 'original', :'v', now(), 'x');
insert into public.question_options (question_id, label, body, is_correct, position)
select '00000000-0000-4000-8000-00000000f001', c, 'opt ' || c, c = 'A', ord from unnest(array['A','B','C']) with ordinality as t(c, ord);
insert into public.question_options (question_id, label, body, is_correct, position)
select '00000000-0000-4000-8000-00000000f002', c, 'opt ' || c, c = 'A', ord from unnest(array['A','B','C','D']) with ordinality as t(c, ord);
select tests.assert_fails($$update public.questions set status = 'published' where id = '00000000-0000-4000-8000-00000000f001'$$, 'an ME MCQ with 3 options cannot be published');
update public.questions set status = 'published' where id = '00000000-0000-4000-8000-00000000f002';
select tests.assert((select status = 'published' from public.questions where id = '00000000-0000-4000-8000-00000000f002'), 'an ME MCQ with 4 options can be published');
rollback;

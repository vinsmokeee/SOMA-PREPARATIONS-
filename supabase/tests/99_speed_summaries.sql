begin;
-- Cached student summaries only restart when a PUBLISHED question changes (editors' draft work must not slow students down).
select tests.create_user('sp-ed@test.bt', 'Speed') as o \gset
create temp table v0 as select content_ver from public.summary_versions where id;
-- 1. a draft question is added and edited: the version does not move
insert into public.questions (id, stage, question_type, stem, marks, status, origin, verified_by, verified_at)
values ('00000000-0000-4000-8000-0000000000d1', 'PE', 'essay', 'Speed test question.', 10, 'verified', 'original', :'o', now());
update public.questions set stem = 'Speed test question 2.' where id = '00000000-0000-4000-8000-0000000000d1';
select tests.assert((select content_ver from public.summary_versions where id) = (select content_ver from v0), 'draft insert and edit do not restart student summaries');
-- 2. publishing it moves the version
update public.questions set status = 'published' where id = '00000000-0000-4000-8000-0000000000d1';
select tests.assert((select content_ver from public.summary_versions where id) > (select content_ver from v0), 'publishing restarts student summaries');
-- 3. editing a published question moves it again
create temp table v1 as select content_ver from public.summary_versions where id;
update public.questions set stem = 'Speed test question 3.' where id = '00000000-0000-4000-8000-0000000000d1';
select tests.assert((select content_ver from public.summary_versions where id) > (select content_ver from v1), 'editing a published question restarts student summaries');
-- 4. unpublishing moves it
create temp table v2 as select content_ver from public.summary_versions where id;
update public.questions set status = 'verified' where id = '00000000-0000-4000-8000-0000000000d1';
select tests.assert((select content_ver from public.summary_versions where id) > (select content_ver from v2), 'unpublishing restarts student summaries');
-- 5. deleting an unpublished question does not
create temp table v3 as select content_ver from public.summary_versions where id;
delete from public.questions where id = '00000000-0000-4000-8000-0000000000d1';
select tests.assert((select content_ver from public.summary_versions where id) = (select content_ver from v3), 'deleting an unpublished question does not restart student summaries');
rollback;

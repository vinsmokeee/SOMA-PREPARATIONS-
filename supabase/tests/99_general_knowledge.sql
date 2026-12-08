-- General Knowledge notes: drafts are staff-only; students see published notes only, and only with ME Premium.
begin;
select tests.create_user('gk-boss@test.bt') as b \gset
select tests.create_user('gk-me@test.bt', 'Student') as m \gset
select tests.create_user('gk-free@test.bt', 'Student') as f \gset
insert into public.user_roles (user_id, role) values (:'b', 'super_admin');
update public.packages set includes_pe = false, includes_me = true where slug = 'me-premium';
select id as pk from public.packages where slug = 'me-premium' \gset
insert into public.entitlements (user_id, package_id, starts_at, ends_at, status) values (:'m', :'pk', now() - interval '1 day', now() + interval '30 days', 'active');

set local role authenticated;
select tests.login(:'b');
insert into public.gk_notes (scope, topic, fact, explanation) values
  ('Bhutan', 'geography', 'Thimphu is the capital of Bhutan.', 'It is also the largest city and the seat of government.'),
  ('World', 'science', 'Water boils at 100 degrees Celsius at sea level.', 'Lower air pressure at height lowers the boiling point.');
select tests.assert_fails($$insert into public.gk_notes (scope, topic, fact, explanation) values ('Bhutan', 'geography', 'thimphu is the capital of bhutan.', 'Duplicate fact in other letters.')$$, 'the same fact twice is refused');
select tests.assert_fails($$update public.gk_notes set status = 'published' where scope = 'Bhutan'$$, 'cannot publish without a verifier and a date');
update public.gk_notes set status = 'published', verified_by = :'b', published_at = now() where scope = 'Bhutan';
select tests.assert((select count(*) from public.gk_notes) = 2, 'staff see drafts and published');

select tests.login(:'m');
select tests.assert((select count(*) from public.gk_notes) = 0, 'a student cannot read the table');
select tests.assert_fails($$insert into public.gk_notes (scope, topic, fact, explanation) values ('World', 'science', 'A student cannot add a note.', 'This must be refused.')$$, 'a student cannot insert');
select tests.assert(not ((public.gk_notes_for_me() ->> 'locked')::boolean), 'ME Premium student is not locked');
select tests.assert(jsonb_array_length(public.gk_notes_for_me() -> 'notes') = 1, 'ME student gets only the published note, not the draft');

select tests.login(:'f');
select tests.assert((public.gk_notes_for_me() ->> 'locked')::boolean, 'student without ME Premium is locked');
select tests.assert(jsonb_array_length(public.gk_notes_for_me() -> 'notes') = 0, 'and gets no notes');

select tests.login(:'b');
select tests.assert(jsonb_array_length(public.gk_notes_for_me() -> 'notes') = 1, 'staff can test the student view');
rollback;

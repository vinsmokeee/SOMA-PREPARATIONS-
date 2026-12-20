begin;
-- Sign-up keeps a valid 11-digit Citizen ID on the profile, ignores an invalid one, and staff can search by it.
insert into auth.users (id, email, raw_user_meta_data) values
  ('00000000-0000-4000-8000-0000000000c1', 'cid-ok@test.bt', '{"full_name":"Cid Ok","citizen_id":"10102001234"}'),
  ('00000000-0000-4000-8000-0000000000c2', 'cid-bad@test.bt', '{"full_name":"Cid Bad","citizen_id":"123"}'),
  ('00000000-0000-4000-8000-0000000000c3', 'cid-none@test.bt', '{"full_name":"Cid None"}');
select tests.assert((select citizen_id from public.profiles where id = '00000000-0000-4000-8000-0000000000c1') = '10102001234', 'valid CID is stored');
select tests.assert((select citizen_id from public.profiles where id = '00000000-0000-4000-8000-0000000000c2') is null, 'invalid CID is ignored');
select tests.assert((select citizen_id from public.profiles where id = '00000000-0000-4000-8000-0000000000c3') is null, 'no CID stays empty');
select tests.assert_fails($$insert into public.profiles (id, citizen_id) values (gen_random_uuid(), 'abc')$$, 'a bad CID cannot be saved directly');
-- One number, one student: a second student cannot take it, but a number on the allowed list may repeat.
insert into public.citizen_id_allowed_repeats (citizen_id) values ('10333333333');
select tests.assert(public.citizen_id_taken('10102001234'), 'a used CID is reported as taken');
select tests.assert(not public.citizen_id_taken('10102001234', '00000000-0000-4000-8000-0000000000c1'), 'your own CID is not taken by you');
select tests.assert(not public.citizen_id_taken('10999999999'), 'a free CID is not taken');
select tests.assert_fails($$update public.profiles set citizen_id = '10102001234' where id = '00000000-0000-4000-8000-0000000000c3'$$, 'a second student cannot save a used CID');
insert into auth.users (id, email, raw_user_meta_data) values ('00000000-0000-4000-8000-0000000000c4', 'cid-dup@test.bt', '{"full_name":"Cid Dup","citizen_id":"10102001234"}');
select tests.assert((select citizen_id from public.profiles where id = '00000000-0000-4000-8000-0000000000c4') is null, 'sign-up with a used CID still works, without the number');
update public.profiles set citizen_id = '10333333333' where id = '00000000-0000-4000-8000-0000000000c2';
update public.profiles set citizen_id = '10333333333' where id = '00000000-0000-4000-8000-0000000000c3';
select tests.assert((select count(*) from public.profiles where citizen_id = '10333333333') = 2, 'a number on the allowed list may be on several accounts');
select tests.assert(not public.citizen_id_taken('10333333333'), 'an allowed-list number is never reported as taken');
select tests.create_user('cid-boss@test.bt') as b \gset
insert into public.user_roles (user_id, role) values (:'b', 'super_admin');
set local role authenticated;
select tests.login(:'b');
select tests.assert((select count(*) from public.admin_list_users('10102001234')) = 1, 'staff finds a student by CID');
select tests.assert((select count(*) from public.admin_list_users('1010200')) = 1, 'staff finds a student by the start of the CID');
select tests.assert((select citizen_id from public.admin_list_users('cid-ok@test.bt')) = '10102001234', 'the list shows the CID');
reset role;
rollback;

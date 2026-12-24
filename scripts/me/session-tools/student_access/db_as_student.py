"""Act as a real student on the LIVE database and try staff things. The DO block always ends in an exception, so every write is rolled back."""
import json,subprocess
def run(s):
    return json.loads(subprocess.run(['curl','-s','https://api.supabase.com/v1/projects/ihmyqurrogrodtodxfef/database/query','-H','Authorization: Bearer x','-H','Content-Type: application/json','-d','@-'],input=json.dumps({'query':s}),capture_output=True,text=True).stdout)
uid=run("select user_id u from user_roles group by user_id having bool_and(role::text='student') and user_id not in (select user_id from editor_assignments) order by max(granted_at) desc limit 1")[0]['u']
reads=['questions','question_options','question_edit_history','audit_logs','profiles','user_roles','orders','payments','entitlements','coupons','exam_attempts','attempt_answers','security_flags','user_devices','user_sessions','login_events','contact_messages','ai_jobs','ai_funds','app_settings','notifications','evaluations','rubric_criteria','import_candidates','historical_papers','exam_questions','usage_permissions','payment_events','role_permissions','editor_desks','ca_sources','ca_runs','citizen_id_allowed_repeats','source_documents']
writes={'make_self_admin':"insert into user_roles(user_id,role) values ('U','super_admin')",'change_own_role':"update user_roles set role='super_admin' where user_id='U'",'edit_question':"update questions set stem=stem",'delete_question':"delete from questions",'give_self_package':"insert into entitlements(user_id) values ('U')",'edit_price':"update packages set name=name",'edit_others_profile':"update profiles set full_name='x' where id<>'U'",'unrestrict_self':"update profiles set account_status=account_status where id='U'",'approve_order':"update orders set status=status",'edit_settings':"update app_settings set value=value",'add_editor_desk':"insert into editor_desks(code,name,kind) values ('zz','zz','group')",'edit_exam':"update exams set title=title",'read_auth_users':"perform 1 from auth.users limit 1",'edit_marks':"update attempt_answers set marks_awarded=100"}
writes.update({'lock_then_unlock_self':"update profiles set restricted_reason='x', is_active=not is_active where id='U'",
 'make_order_paid':"insert into orders(user_id,status) values ('U','paid')",
 'give_self_editor_job':"insert into editor_assignments(user_id,desk) values ('U','sp-chemistry')",
 'invite_self_editor':"insert into editor_invites(email,desk) values ('x@example.com','sp-chemistry')",
 'verify_a_question':"perform public.review_question((select id from exams limit 1),'approve',null)"})
for t in ['editor_assignments','editor_invites']: reads.append(t)
body="declare r jsonb:='{}'; n bigint; t text; begin\n"
for t in reads:
    mine = {'profiles':"id<>'U'",'user_roles':"user_id<>'U'",'orders':"user_id<>'U'",'entitlements':"user_id<>'U'",'exam_attempts':"user_id<>'U'",'user_devices':"user_id<>'U'",'user_sessions':"user_id<>'U'",'login_events':"user_id<>'U'",'notifications':"user_id<>'U'"}.get(t,'true')
    body+=f"begin execute $q$select count(*) from public.{t} where {mine.replace('U',uid)}$q$ into n; r:=r||jsonb_build_object('read {t}',n); exception when others then r:=r||jsonb_build_object('read {t}','refused'); end;\n"
for k,s in writes.items():
    s=s.replace('U',uid) if "'U'" in s else s
    body+=f"begin {s}; get diagnostics n = row_count; r:=r||jsonb_build_object('{k}',n); raise exception 'undo_one' using errcode='P0099'; exception when sqlstate 'P0099' then null; when others then r:=r||jsonb_build_object('{k}','refused: '||left(sqlerrm,70)); end;\n"
rpcs=run("""select p.proname n, pg_get_function_identity_arguments(p.oid) a from pg_proc p where p.pronamespace='public'::regnamespace and p.prorettype<>'trigger'::regtype and has_function_privilege('authenticated',p.oid,'execute') and p.pronargs=0 and p.proname ~* 'admin|editor|report|stats|users|audit|spend|desk|unit|queue|health|online|progress|dashboard|summary' order by 1""")
other="(select id from exam_attempts where user_id<>'%s' limit 1)"%uid
for name,call in {'other_students_result':f'public.get_attempt_result({other})','other_students_paper':f'public.get_attempt_paper({other})'}.items():
    body+=f"begin select left(coalesce(jsonb_agg(to_jsonb(x))::text,'[]'),90) into t from {call} x; r:=r||jsonb_build_object('{name}',t); exception when others then r:=r||jsonb_build_object('{name}','refused: '||left(sqlerrm,50)); end;\n"
for f in rpcs:
    body+=f"begin select left(coalesce(jsonb_agg(to_jsonb(x))::text,'[]'),90) into t from public.{f['n']}() x; r:=r||jsonb_build_object('call {f['n']}',t); exception when others then r:=r||jsonb_build_object('call {f['n']}','refused: '||left(sqlerrm,50)); end;\n"
body+="raise exception 'RESULT%', r::text; end"
sql="begin; set local role authenticated; select set_config('request.jwt.claims', '"+json.dumps({'sub':uid,'role':'authenticated','aal':'aal1'})+"', true); do $do$ "+body+" $do$; rollback;"
m=run(sql)['message']
if 'RESULT' not in m: print(m[:1500]); raise SystemExit(1)
r=json.loads(m[m.index('RESULT')+6:m.rindex('}')+1])
for k,v in r.items(): print(k.ljust(34),v)

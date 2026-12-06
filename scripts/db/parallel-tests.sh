#!/usr/bin/env bash
# Real concurrency checks (production readiness phase 3, 6 Dec 2026), run by test-db.sh after the SQL tests
# on the same throw-away database. Ten sessions fire the same request at the same moment; exactly one may
# charge or start AI work. (Single-session SQL tests cannot show this; these use separate connections.)
set -euo pipefail
cd "$(dirname "$0")/../.."
BASE_URL="${DB_TEST_URL:-postgresql://postgres:postgres@localhost:5432}"
URL="$BASE_URL/soma_test"
P=(psql -X -q -t -A -v ON_ERROR_STOP=1 "$URL")
N=10

# Setup (committed): one student with ONE evaluation left and ten submitted typed answers.
SUF="$$$RANDOM"   # unique names, so the script can run more than once on the same database
setup=$("${P[@]}" -v suf="$SUF" <<'SQL'
update public.app_settings set value = jsonb_set(value, '{free_total}', '1') where key = 'evaluation.config';
update public.app_settings set value = value || '{"paused": false, "max_concurrent": 6, "per_student_daily": 15}' where key = 'ai.limits';
select tests.create_user('par-stu-' || :'suf' || '@test.bt', 'Parallel') as s \gset
select tests.create_user('par-boss-' || :'suf' || '@test.bt') as b \gset
insert into public.user_roles (user_id, role) values (:'b', 'super_admin');
insert into public.subjects (stage, slug, name, paper_id) values ('ME', 'par-gov-' || :'suf', 'Governance', '00000000-0000-4000-8000-000000000412');
set role authenticated;
select tests.login(:'b');
select public.save_question(null, jsonb_build_object('stage','ME','question_type','essay','stem','Draw a labelled chart of the three branches of government and explain the importance of a constitutional monarchy (' || :'suf' || ').',
  'model_answer','A model answer of sufficient length for the test.','marks','10','is_free_sample',true,
  'subject_id',(select id from public.subjects where slug='par-gov-' || :'suf'),'paper_id','00000000-0000-4000-8000-000000000412'),
  '[]'::jsonb, '[{"label":"Content","description":"d","max_marks":10}]'::jsonb) as q \gset
select public.review_question(:'q', 'submit') \g /dev/null
select public.review_question(:'q', 'verify') \g /dev/null
select public.review_question(:'q', 'publish') \g /dev/null
select set_config('par.q', :'q', false) \g /dev/null
select tests.login(:'s') \g /dev/null
update public.profiles set entry_category_id = (select id from public.exam_categories where code = 'administrative') where id = auth.uid();
do $$
declare _att uuid; _eq uuid; i int;
begin
  for i in 1..10 loop
    _att := public.create_written_practice(current_setting('par.q')::uuid, 30);
    _eq := (public.get_attempt_paper(_att) -> 'questions' -> 0 ->> 'exam_question_id')::uuid;
    perform public.save_answer(_att, _eq, null, false, 'A typed answer about the constitution, the monarchy and the separation of powers.');
    perform public.submit_attempt(_att);
  end loop;
end $$;
reset role;
select :'s';
SQL
)
S=$(echo "$setup" | tail -1)
ANSWERS=($("${P[@]}" -c "select aa.id from public.attempt_answers aa join public.exam_attempts a on a.id = aa.attempt_id where a.user_id = '$S' order by aa.id"))
[ "${#ANSWERS[@]}" -eq $N ] || { echo "setup failed: ${#ANSWERS[@]} answers"; exit 1; }

as_student() { "${P[@]}" -c "select tests.login('$S')" -c "set role authenticated" -c "$1" 2>&1 || true; }
fail=0
check() { if [ "$1" = "$2" ]; then echo "✓ parallel: $3"; else echo "✗ parallel: $3 (expected $2, got $1)"; fail=1; fi; }

# 1. Ten different answers at once, one evaluation left: exactly one evaluation and one charge.
for a in "${ANSWERS[@]}"; do as_student "select public.request_answer_evaluation('$a')" > /dev/null & done; wait
check "$("${P[@]}" -c "select count(*) from public.evaluations where requested_by = '$S' and status <> 'failed'")" 1 "10 requests with 1 evaluation left create exactly 1"

# 2. The same answer ten times at once (double clicks, tabs): still one evaluation, all get the same id.
"${P[@]}" -c "update public.app_settings set value = jsonb_set(value, '{free_total}', '5') where key = 'evaluation.config'" > /dev/null
A=${ANSWERS[1]}
for i in $(seq $N); do as_student "select public.request_answer_evaluation('$A')" > "/tmp/par_same_$i" & done; wait
check "$("${P[@]}" -c "select count(*) from public.evaluations where answer_id = '$A'")" 1 "10 identical requests create 1 evaluation"
check "$(cat /tmp/par_same_* | grep -E '^[0-9a-f-]{36}$' | sort -u | wc -l | tr -d ' ')" 1 "all 10 callers get the same evaluation"
rm -f /tmp/par_same_*

# 3. Ten workers claim the same queued evaluation at once: exactly one runs it.
EV=$("${P[@]}" -c "select id from public.evaluations where answer_id = '$A'")
for i in $(seq $N); do "${P[@]}" -c "set role service_role" -c "select public.ai_claim_evaluation('$EV') ->> 'ok'" > "/tmp/par_claim_$i" 2>&1 & done; wait
check "$(cat /tmp/par_claim_* | grep -c '^true$')" 1 "10 workers claiming the same job: 1 runs it"
rm -f /tmp/par_claim_*

# 4. Concurrency limit holds under a burst: with 2 allowed at once, 10 claims of different jobs start only 2.
"${P[@]}" -c "update public.app_settings set value = value || '{\"max_concurrent\": 2, \"per_student_daily\": 100}' where key = 'ai.limits'" -c "update public.app_settings set value = jsonb_set(value, '{free_total}', '50') where key = 'evaluation.config'" > /dev/null
for a in "${ANSWERS[@]}"; do as_student "select public.request_answer_evaluation('$a')" > /dev/null; done
"${P[@]}" -c "update public.evaluations set status = 'completed', ai_job_id = (select id from public.ai_jobs limit 1) where id = '$EV'" > /dev/null 2>&1 || \
  "${P[@]}" -c "insert into public.ai_jobs (kind, provider, model, status, input) values ('answer_feedback','t','m','succeeded','{}')" -c "update public.evaluations set status = 'completed', ai_job_id = (select id from public.ai_jobs order by created_at desc limit 1) where id = '$EV'" > /dev/null
IDS=($("${P[@]}" -c "select id from public.evaluations where requested_by = '$S' and status = 'queued'"))
for e in "${IDS[@]}"; do "${P[@]}" -c "set role service_role" -c "select public.ai_claim_evaluation('$e') ->> 'ok'" > "/tmp/par_burst_$e" 2>&1 & done; wait
check "$(cat /tmp/par_burst_* | grep -c '^true$')" 2 "burst of ${#IDS[@]} claims with 2 allowed at once starts 2"
rm -f /tmp/par_burst_*
# 5. The limiter itself under a burst: 20 callers at once on one key with a limit of 5, in enforce mode: exactly 5 pass.
"${P[@]}" -c "update public.app_settings set value = '{\"mode\": \"enforce\"}' where key = 'abuse.config'" > /dev/null
RK="par-$SUF"
for i in $(seq 20); do "${P[@]}" -c "set role service_role" -c "select public.rate_limit_check('parallel', '$RK', 5, 60) ->> 'allowed'" > "/tmp/par_rl_$i" 2>&1 & done; wait
check "$(cat /tmp/par_rl_* | grep -c '^true$')" 5 "20 simultaneous attempts with a limit of 5: exactly 5 pass"
rm -f /tmp/par_rl_*
"${P[@]}" -c "update public.app_settings set value = '{\"mode\": \"log\"}' where key = 'abuse.config'" -c "delete from public.rate_limit_hits where key like 'rate_limit%' or hit_at > now() - interval '1 hour' and false" > /dev/null
# Leave nothing "running", so the script can be run again on the same database.
"${P[@]}" -c "update public.evaluations set status = 'failed' where requested_by = '$S' and status = 'in_progress'" > /dev/null
exit $fail

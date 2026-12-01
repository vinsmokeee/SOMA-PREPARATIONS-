#!/bin/bash
# usage: level.sh RUN WORKERS RATE SECS
S=/tmp/claude-0/-home-user-SOMA-PREPARATIONS-/0bd4e93e-965e-5d59-8f92-3f48621e7a2f/scratchpad
echo "select loadtest.launch('$1', $2, $3, $4);" > $S/perf/l_$1.sql
bash /home/user/SOMA-PREPARATIONS-/scripts/me/session-tools/q.sh $S/perf/l_$1.sql; echo
sleep $(( $4 + 15 ))
cat > $S/perf/r_$1.sql <<SQL
with c as (select * from loadtest.calls where run = '$1'),
pv as (select worker, count(*) filter (where call = 'touch_session') n from c group by 1)
select '$1' run, $3 target_rate,
 round((select sum(n) from pv) / (extract(epoch from max(started) - min(started)))::numeric, 1) achieved_rate,
 count(*) calls, count(*) filter (where not ok) errors,
 round(avg(ms)::numeric, 1) avg_call_ms, round(percentile_cont(0.95) within group (order by ms)::numeric, 1) p95_call_ms,
 round(max(ms)::numeric) max_call_ms,
 round(avg(lag_ms) filter (where call = 'touch_session')::numeric) avg_queue_ms,
 round((percentile_cont(0.95) within group (order by lag_ms) filter (where call = 'touch_session'))::numeric) p95_queue_ms,
 (select max(active) from loadtest.samples where run = '$1') max_active_conns, (select max(total) from loadtest.samples where run = '$1') max_total_conns,
 (select count(*) from c where page = 'STOP') safety_stops,
 (select json_object_agg(call, ms) from (select call, round(avg(ms)::numeric, 1) ms from c where ok group by 1) z) per_call_avg_ms,
 (select json_object_agg(e, n) from (select left(err, 50) e, count(*) n from c where not ok group by 1) z) errs
from c;
SQL
bash /home/user/SOMA-PREPARATIONS-/scripts/me/session-tools/q.sh $S/perf/r_$1.sql | tee $S/perf/out_$1.json; echo

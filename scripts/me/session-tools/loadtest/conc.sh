#!/bin/bash
# usage: conc.sh N  - N parallel 'select 1' calls through the Management API; prints status and time per call
N=$1
seq $N | xargs -P $N -I{} curl -s -o /dev/null -w "%{http_code} %{time_total}\n" -X POST https://api.supabase.com/v1/projects/ihmyqurrogrodtodxfef/database/query -H "Authorization: Bearer proxy-injected" -H "Content-Type: application/json" --data '{"query":"select 1"}'

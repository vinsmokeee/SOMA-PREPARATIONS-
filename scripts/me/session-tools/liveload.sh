#!/bin/bash
# usage: liveload.sh <module>... : load the already-built supabase/data/<module>.sql to the live database only
# (run localload.sh first so the SQL is built and tested locally)
set -e
cd /home/user/SOMA-PREPARATIONS-
S=/tmp/claude-0/-home-user-SOMA-PREPARATIONS-/0bd4e93e-965e-5d59-8f92-3f48621e7a2f/scratchpad
A=https://api.supabase.com/v1/projects/ihmyqurrogrodtodxfef
for M in "$@"; do
  python3 -c "import json,sys;print(json.dumps({'query':open(sys.argv[1]).read().replace(' on commit drop','')}))" supabase/data/$M.sql > $S/q.json
  echo "live $M: $(curl -sS -X POST $A/database/query -H 'Authorization: Bearer proxy-injected' -H 'Content-Type: application/json' --data @$S/q.json | head -c 600)"
done

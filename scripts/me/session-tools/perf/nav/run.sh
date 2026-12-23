#!/bin/bash
# Build and time page changes with the fake database. Usage: bash run.sh [nobuild]
cd "$(git rev-parse --show-toplevel)"; export NAV_DIR=${NAV_DIR:-/tmp} NEXT_PUBLIC_SUPABASE_URL=http://localhost:54399 NEXT_PUBLIC_SUPABASE_PUBLISHABLE_KEY=sb_publishable_local_test_only_key SOMA_PUBLIC_DATA=fixture
[ "$1" = nobuild ] || npx next build > $NAV_DIR/build.log 2>&1 || { tail -40 $NAV_DIR/build.log; exit 1; }
node scripts/me/session-tools/perf/nav/fake-supabase.mjs & A=$!
node node_modules/next/dist/bin/next start -p 3300 > $NAV_DIR/start.log 2>&1 & B=$!
sleep 5; node scripts/me/session-tools/perf/nav/measure.cjs; tail -5 $NAV_DIR/start.log
kill $A $B; true

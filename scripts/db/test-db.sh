#!/usr/bin/env bash
# Applies all migrations to a throw-away local PostgreSQL database and runs the
# SQL test suite in supabase/tests. Requires a local PostgreSQL (psql) server.
#   DB_TEST_URL=postgresql://postgres:postgres@localhost:5432 npm run test:db   (default)
set -euo pipefail
cd "$(dirname "$0")/../.."
BASE_URL="${DB_TEST_URL:-postgresql://postgres:postgres@localhost:5432}"
DB=soma_test
PSQL=(psql -X -q -v ON_ERROR_STOP=1)

psql_base() { "${PSQL[@]}" "$BASE_URL/postgres" "$@"; }
psql_db() { "${PSQL[@]}" "$BASE_URL/$DB" "$@"; }

psql_base -c "drop database if exists $DB with (force)" -c "create database $DB"
psql_db -f scripts/db/supabase-stub.sql
for f in supabase/migrations/*.sql; do
  echo "→ migrate $(basename "$f")"
  psql_db -f "$f"
done
if [ -f supabase/seed.sql ]; then echo "→ seed"; psql_db -f supabase/seed.sql; fi
fail=0
for t in supabase/tests/*.sql; do
  if psql_db -f "$t" > /dev/null; then echo "✓ $(basename "$t")"; else echo "✗ $(basename "$t")"; fail=1; fi
done
# Real concurrency checks (separate connections at the same moment).
if [ -x scripts/db/parallel-tests.sh ]; then scripts/db/parallel-tests.sh || fail=1; fi
# Backup -> restore drill on this database (phase 6): every table must come back identical.
if bash scripts/backup/selftest.sh "$BASE_URL" "$DB" > /tmp/soma-backup-selftest.log 2>&1 && grep -q "RESTORE DRILL PASSED" /tmp/soma-backup-selftest.log; then
  echo "✓ backup + restore drill ($(grep -h 'tables identical' /tmp/soma-backup-selftest.log | tr '\n' ' '))"
else
  echo "✗ backup + restore drill"; cat /tmp/soma-backup-selftest.log; fail=1
fi
exit $fail

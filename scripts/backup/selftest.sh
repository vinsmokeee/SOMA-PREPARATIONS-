#!/usr/bin/env bash
# Run by `npm run test:db`: backup -> restore drill on the freshly migrated test database, so a migration that
# breaks backups or restores is caught before it reaches the live site. No files, no network.
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
BASE="${1%/}"; SRC="$2"
W="$(mktemp -d)"; trap 'rm -rf "$W"' EXIT
export BACKUP_PASSPHRASE="selftest-$RANDOM-$RANDOM" BACKUP_SELFTEST=1
SUPABASE_DB_URL="$BASE/$SRC" OUT="$W/out" bash "$HERE/backup.sh" 2>/dev/null | tail -1
bash "$HERE/verify.sh" "$W"/out/*.gpg "$BASE/postgres" | grep -E "identical|PASSED|FAIL"

#!/usr/bin/env bash
# Restore drill (production phase 6): proves a backup file can be decrypted and restored completely.
#   verify.sh BACKUP.tar.gz.gpg POSTGRES_ADMIN_URL      (needs BACKUP_PASSPHRASE; a throw-away PostgreSQL server)
# A) public data: fresh database built from the repository's migrations, every public row loaded, then every table
#    compared with the backup's manifest (row count + checksum). A table that no longer fits the migrations fails.
# B) logins and file records: auth + storage schemas as they were live, loaded and compared the same way.
# C) files: every file's size and sha256 compared with the manifest.
# Prints only counts. Exit 1 on any difference.
set -euo pipefail
: "${BACKUP_PASSPHRASE:?}"
FILE="$1"; ADMIN="${2%/}"
HERE="$(cd "$(dirname "$0")" && pwd)"; REPO="$(cd "$HERE/../.." && pwd)"
WORK="$(mktemp -d)"; trap 'rm -rf "$WORK"' EXIT
P=(psql -X -q -v ON_ERROR_STOP=1)
export PGOPTIONS="-c client_min_messages=warning"

gpg --batch --quiet --pinentry-mode loopback --passphrase-fd 3 -d "$FILE" 3<<<"$BACKUP_PASSPHRASE" | tar -C "$WORK" -xzf -
D="$(ls -d "$WORK"/soma-backup-*)"
python3 -I "$HERE/split.py" "$D/data.sql" "$WORK/parts"

base="${ADMIN%/*}"; db1="$base/drill_public"; db2="$base/drill_auth"
"${P[@]}" "$ADMIN" -c "drop database if exists drill_public with (force)" -c "create database drill_public" \
  -c "drop database if exists drill_auth with (force)" -c "create database drill_auth"

echo "A) public data"
"${P[@]}" "$db1" -f "$REPO/scripts/db/supabase-stub.sql" > /dev/null
for f in "$REPO"/supabase/migrations/*.sql; do "${P[@]}" "$db1" -f "$f" > /dev/null 2>&1 || { echo "migration failed: $(basename "$f")"; exit 1; }; done
"${P[@]}" "$db1" -c "do \$\$ declare t text; begin for t in select format('%I.%I', schemaname, tablename) from pg_tables where schemaname = 'public' loop execute 'truncate ' || t || ' cascade'; end loop; end \$\$" > /dev/null
PGOPTIONS="-c client_min_messages=warning -c session_replication_role=replica" "${P[@]}" "$db1" -f "$WORK/parts/public.sql" > /dev/null
python3 -I "$HERE/compare.py" "$D/manifest.json" "$db1" public

echo "B) logins and file records"
psql -X -q "$db2" -c "create role anon nologin" -c "create role authenticated nologin" -c "create role service_role nologin" > /dev/null 2>&1 || true
psql -X -q "$db2" -f "$D/schema-auth-storage.sql" > /dev/null 2>&1 || true   # functions needing Supabase roles may fail; tables are what matter
for part in auth storage_buckets storage_objects; do
  [ -f "$WORK/parts/$part.sql" ] && PGOPTIONS="-c client_min_messages=warning -c session_replication_role=replica" "${P[@]}" "$db2" -f "$WORK/parts/$part.sql" > /dev/null
done
python3 -I "$HERE/compare.py" "$D/manifest.json" "$db2" auth,storage

echo "C) files"
python3 -I - "$D" <<'PY'
import hashlib, json, os, sys
d = sys.argv[1]; m = json.load(open(os.path.join(d, "manifest.json")))["files"]; bad = 0
for rel, info in m.items():
    p = os.path.join(d, "files", rel)
    if not os.path.exists(p) or hashlib.sha256(open(p, "rb").read()).hexdigest() != info["sha256"]: bad += 1
print(f"files: {len(m) - bad} identical, {bad} different")
sys.exit(1 if bad else 0)
PY
"${P[@]}" "$ADMIN" -c "drop database drill_public with (force)" -c "drop database drill_auth with (force)"
echo "RESTORE DRILL PASSED"

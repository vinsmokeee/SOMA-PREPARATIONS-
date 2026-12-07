#!/usr/bin/env bash
# Off-site backup of the whole site (production phase 6). Runs nightly as a GitHub Action in the private backup
# repository (template: scripts/backup/backup-workflow.yml). Makes ONE encrypted file with:
#   data.sql               every row of public, auth (logins) and storage (file records), data only
#   schema-public.sql      the public schema as it is live (to spot drift from the migrations)
#   schema-auth-storage.sql the auth and storage schemas (used by the restore drill)
#   cron-jobs.tsv          the scheduled jobs (re-created by hand after a restore; no secrets inside)
#   grants.sql             table/column permissions of anon, authenticated, service_role (re-applied by restore.sh)
#   files/<bucket>/<path>  every uploaded file (answer sheets, payment proofs, site assets)
#   manifest.json          row count + checksum per table and size + sha256 per file (checked by verify.sh)
# Needs: SUPABASE_DB_URL, SUPABASE_URL, SUPABASE_SECRET_KEY, BACKUP_PASSPHRASE. Optional OUT (default ./out).
# Never prints secrets or data, only counts.
set -euo pipefail
: "${SUPABASE_DB_URL:?}" "${BACKUP_PASSPHRASE:?}"
HERE="$(cd "$(dirname "$0")" && pwd)"
OUT="${OUT:-out}"; mkdir -p "$OUT"
STAMP="$(date -u +%Y-%m-%dT%H%MZ)"
WORK="$(mktemp -d)"; trap 'rm -rf "$WORK"' EXIT
D="$WORK/soma-backup-$STAMP"; mkdir -p "$D/files"

echo "1/4 database"
pg_dump "$SUPABASE_DB_URL" --data-only --no-owner --no-privileges \
  --schema=public --schema=auth --schema=storage \
  --exclude-table=auth.schema_migrations --exclude-table=storage.migrations \
  --exclude-table=public.rate_limit_hits -f "$D/data.sql"
pg_dump "$SUPABASE_DB_URL" --schema-only --no-owner --no-privileges --schema=public -f "$D/schema-public.sql"
pg_dump "$SUPABASE_DB_URL" --schema-only --no-owner --no-privileges --schema=auth --schema=storage -f "$D/schema-auth-storage.sql"
psql "$SUPABASE_DB_URL" -X -At -v ON_ERROR_STOP=1 -f "$HERE/grants.sql" > "$D/grants.sql"
psql "$SUPABASE_DB_URL" -X -At -F $'\t' -c "select jobname, schedule, command from cron.job order by jobid" > "$D/cron-jobs.tsv" 2>/dev/null || echo "(no cron schema)" > "$D/cron-jobs.tsv"

echo "2/4 files"
if [ -z "${SUPABASE_URL:-}" ] && [ "${BACKUP_SELFTEST:-}" = "1" ]; then
  echo "files skipped (self-test)"
else
: "${SUPABASE_URL:?}" "${SUPABASE_SECRET_KEY:?}"
psql "$SUPABASE_DB_URL" -X -At -F $'\t' -c "select bucket_id, name, coalesce(metadata->>'size','') from storage.objects order by 1, 2" > "$WORK/objects.tsv"
python3 -I "$HERE/storage_files.py" download "$WORK/objects.tsv" "$D/files"
fi

echo "3/4 manifest"
python3 -I "$HERE/manifest.py" "$D"

echo "4/4 encrypt"
tar -C "$WORK" -czf "$WORK/backup.tar.gz" "soma-backup-$STAMP"
gpg --batch --yes --quiet --pinentry-mode loopback --passphrase-fd 3 --symmetric --cipher-algo AES256 \
  -o "$OUT/soma-backup-$STAMP.tar.gz.gpg" "$WORK/backup.tar.gz" 3<<<"$BACKUP_PASSPHRASE"
python3 -I -c 'import json,sys; m=json.load(open(sys.argv[1])); print(len(m["tables"]), sum(t["rows"] for t in m["tables"].values()), len(m["files"]))' "$D/manifest.json" > "$OUT/counts.txt"
read -r NT NR NF < "$OUT/counts.txt"
echo "Backup $STAMP: $NT tables, $NR rows, $NF files, $(stat -c %s "$OUT/soma-backup-$STAMP.tar.gz.gpg") bytes (encrypted)" | tee "$OUT/summary.txt"

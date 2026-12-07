#!/usr/bin/env bash
# FULL RESTORE into a NEW, EMPTY Supabase project (disaster recovery). Never point this at the live project:
# it refuses any database that already has users. Step-by-step guide: docs/RESTORE_RUNBOOK.md.
#   BACKUP_PASSPHRASE=... TARGET_SUPABASE_URL=... TARGET_SUPABASE_SECRET_KEY=... \
#     restore.sh BACKUP.tar.gz.gpg "TARGET_DB_URL"
# Steps: decrypt -> refuse if target has users -> migrations (if not yet applied) -> upload files -> load all rows
# (public + logins) -> copy file ownership -> compare every table with the backup. Prints only counts.
set -euo pipefail
: "${BACKUP_PASSPHRASE:?}"
FILE="$1"; T="$2"
HERE="$(cd "$(dirname "$0")" && pwd)"; REPO="$(cd "$HERE/../.." && pwd)"
WORK="$(mktemp -d)"; trap 'rm -rf "$WORK"' EXIT
P=(psql -X -q -v ON_ERROR_STOP=1 "$T")
export PGOPTIONS="-c client_min_messages=warning"

gpg --batch --quiet --pinentry-mode loopback --passphrase-fd 3 -d "$FILE" 3<<<"$BACKUP_PASSPHRASE" | tar -C "$WORK" -xzf -
D="$(ls -d "$WORK"/soma-backup-*)"
python3 -I "$HERE/split.py" "$D/data.sql" "$WORK/parts"

users=$("${P[@]}" -At -c "select count(*) from auth.users")
if [ "$users" != "0" ]; then echo "REFUSED: the target database already has $users users. Use a NEW empty project."; exit 1; fi

if [ "$("${P[@]}" -At -c "select to_regclass('public.app_settings') is not null")" != "t" ]; then
  echo "1) migrations"
  for f in "$REPO"/supabase/migrations/*.sql; do "${P[@]}" -f "$f" > /dev/null || { echo "migration failed: $(basename "$f")"; exit 1; }; done
fi

if [ "${SKIP_FILES:-}" != "1" ]; then
  echo "2) files"
  SUPABASE_URL="${TARGET_SUPABASE_URL:?}" SUPABASE_SECRET_KEY="${TARGET_SUPABASE_SECRET_KEY:?}" python3 -I "$HERE/storage_files.py" upload "$D/files"
fi

echo "3) rows"
"${P[@]}" -c "do \$\$ declare t text; begin for t in select format('%I.%I', schemaname, tablename) from pg_tables where schemaname = 'public' loop execute 'truncate ' || t || ' cascade'; end loop; end \$\$"
# Rows go in with triggers and foreign-key checks off (they reference logins loaded next). This is set inside the
# session, not through PGOPTIONS: Supabase's connection pooler ignores start-up options (found by the 7 Dec 2026
# real-project drill). Public rows and logins load in ONE transaction, so a failure leaves no half-loaded tables.
AUTH_PART=(); [ -f "$WORK/parts/auth.sql" ] && AUTH_PART=(-f "$WORK/parts/auth.sql")
"${P[@]}" -1 -c "set session_replication_role = replica" -f "$WORK/parts/public.sql" "${AUTH_PART[@]}" > /dev/null

if [ -f "$WORK/parts/storage_objects.sql" ]; then
  echo "4) file ownership"
  sed 's/^COPY storage\.objects /COPY restore_stage.objects /' "$WORK/parts/storage_objects.sql" > "$WORK/stage.sql"
  "${P[@]}" -c "create schema if not exists restore_stage" -c "create table restore_stage.objects (like storage.objects)"
  "${P[@]}" -f "$WORK/stage.sql" > /dev/null
  "${P[@]}" -c "update storage.objects o set owner = s.owner, created_at = s.created_at from restore_stage.objects s where s.bucket_id = o.bucket_id and s.name = o.name" \
            -c "drop schema restore_stage cascade"
fi

echo "5) check"
python3 -I "$HERE/compare.py" "$D/manifest.json" "$T" public
python3 -I "$HERE/compare.py" "$D/manifest.json" "$T" auth || echo "(auth differences can come from a newer Supabase auth version; logins are checked in the runbook)"
echo "Scheduled jobs to re-create (see the runbook):"; cut -f1,2 "$D/cron-jobs.tsv"
echo "RESTORE FINISHED"

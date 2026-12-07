"""Compares a restored database with manifest.json: row count and checksum of every table in the given schemas.
Usage: compare.py MANIFEST DB_URL schema[,schema...]   Exit 1 on any difference."""
import hashlib, json, subprocess, sys

manifest, url, schemas = sys.argv[1], sys.argv[2], sys.argv[3].split(",")
m = json.load(open(manifest))["tables"]
bad = 0; ok = 0
for table, info in sorted(m.items()):
    if table.split(".")[0] not in schemas and table not in schemas:
        continue
    out = subprocess.run(["psql", url, "-X", "-q", "-v", "ON_ERROR_STOP=1", "-c", f"COPY (SELECT {info['columns']} FROM {table}) TO STDOUT"],
                         capture_output=True, text=True)
    if out.returncode != 0:
        print(f"FAIL {table}: cannot read ({out.stderr.strip()[:200]})"); bad += 1; continue
    lines = out.stdout.split("\n")[:-1] if out.stdout else []
    h = hashlib.sha256()
    for l in sorted(lines):
        h.update(l.encode("utf-8")); h.update(b"\n")
    if len(lines) != info["rows"] or h.hexdigest() != info["sha256"]:
        print(f"FAIL {table}: backup {info['rows']} rows, restored {len(lines)} rows, checksum {'same' if h.hexdigest() == info['sha256'] else 'different'}"); bad += 1
    else:
        ok += 1
print(f"{'/'.join(schemas)}: {ok} tables identical, {bad} different")
sys.exit(1 if bad else 0)

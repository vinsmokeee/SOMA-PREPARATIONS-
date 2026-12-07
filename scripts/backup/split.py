"""Splits data.sql (pg_dump --data-only) into one file per part so each can be restored on its own:
public.sql, auth.sql, storage_buckets.sql, storage_objects.sql (each keeps the dump's SET header)."""
import os, re, sys

def part_of(table):
    schema, _, name = table.partition(".")
    if schema == "public": return "public"
    if schema == "auth": return "auth"
    if table == "storage.buckets": return "storage_buckets"
    if table == "storage.objects": return "storage_objects"
    return None

src, outdir = sys.argv[1], sys.argv[2]
os.makedirs(outdir, exist_ok=True)
header, parts, cur = [], {}, None
copy = re.compile(r'^COPY ([^ ]+) \(')
setval = re.compile(r"^SELECT pg_catalog\.setval\('([^']+)'")
seen_body = False
for raw in open(src, encoding="utf-8"):
    if cur is not None:
        parts[cur].append(raw)
        if raw.rstrip("\n") == "\\.":
            cur = None
        continue
    m = copy.match(raw)
    if m:
        seen_body = True
        p = part_of(m.group(1))
        if p:
            cur = p; parts.setdefault(p, []).append(raw)
        else:
            cur = "_skip"; parts.setdefault("_skip", []).append(raw)
        continue
    s = setval.match(raw)
    if s:
        seq = s.group(1).replace('"', "")
        p = part_of(seq) or ("public" if seq.startswith("public.") else None)
        if p: parts.setdefault(p, []).append(raw)
        continue
    if not seen_body and (raw.startswith("SET ") or raw.startswith("SELECT pg_catalog.set_config")):
        # A newer pg_dump writes settings an older server does not know (e.g. transaction_timeout, PostgreSQL 17).
        if not raw.startswith("SET transaction_timeout"):
            header.append(raw)
for p, lines in parts.items():
    if p == "_skip": continue
    with open(os.path.join(outdir, p + ".sql"), "w", encoding="utf-8") as f:
        f.writelines(header); f.writelines(lines)
print("parts:", ", ".join(sorted(k for k in parts if k != "_skip")))

#!/usr/bin/env python3
"""Put answer options (A) (B) (C) (D) on their own lines in question stems (founder, 16 Dec 2026).
Reads the live rows with q.sh, changes ONLY line breaks (never words), writes an update script.
Usage: python3 fix_abcd_layout.py <rows.json from the select in the HANDOVER note> <out.sql>
Only stems; model answers / explanations that mention (A) (B) are left alone. Skips ids listed in SKIP (blanks, not options)."""
import json, re, sys
SKIP = {"3e01beaf-697b-4ce5-901c-60682064f1d2"}  # Heinrich's Law: (A) and (B) are blanks in a sentence

def fmt(t):
    out = []
    for line in t.split("\n"):
        if re.search(r"(^|[^A-Za-z])\(A\) \S.*[^A-Za-z]\(B\) \S", line):
            parts = re.split(r"[ \t]+(?=\([A-E]\) \S)", line)
            line = "\n".join(p.strip() for p in parts if p.strip())
        out.append(line)
    return "\n".join(out)

rows = [r for r in json.load(open(sys.argv[1]))[0]["json_agg"] if r["f"] == "stem" and r["id"] not in SKIP]
sql = ["begin;"]
n = 0
for r in rows:
    new = fmt(r["t"])
    if new == r["t"]:
        continue
    n += 1
    sql.append(f"update public.questions set stem = $n${new}$n$ where id = '{r['id']}' and stem = $o${r['t']}$o$;")
sql.append(f"select json_build_object('planned', {n});")
sql.append("commit;")
open(sys.argv[2], "w").write("\n".join(sql))
print(n, "stems")

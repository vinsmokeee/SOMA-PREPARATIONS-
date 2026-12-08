#!/usr/bin/env python3
"""Load General Knowledge notes (JSON files written by helpers) into public.gk_notes as DRAFTS.
Usage: python3 gk_load.py out.sql file1.json [file2.json ...]   then:  bash q.sh out.sql
Checks: required fields, lengths (fact 10-300, explanation 10-500), https source, scope/topic values, duplicates (within the
files and against the live table via ON CONFLICT DO NOTHING on lower(btrim(fact)))."""
import json, sys
TOPICS = {"history", "government", "geography", "world_affairs", "science"}

def q(s):
    return "'" + s.replace("'", "''") + "'"

def main(out, files):
    rows, seen, bad = [], set(), []
    for f in files:
        for i, n in enumerate(json.load(open(f, encoding="utf8"))):
            tag = f"{f.split('/')[-1]}#{i}"
            fact, expl = (n.get("fact") or "").strip(), (n.get("explanation") or "").strip()
            src = (n.get("source_url") or "").strip()
            probs = []
            if n.get("scope") not in ("Bhutan", "World"): probs.append("scope")
            if n.get("topic") not in TOPICS: probs.append("topic")
            if not 10 <= len(fact) <= 300: probs.append(f"fact length {len(fact)}")
            if not 10 <= len(expl) <= 500: probs.append(f"explanation length {len(expl)}")
            if not src.startswith("https://"): probs.append("source_url")
            if not (n.get("source_title") or "").strip(): probs.append("source_title")
            if n.get("confidence") not in ("high", "medium"): probs.append("confidence")
            if fact.lower() in seen: probs.append("duplicate")
            if probs: bad.append((tag, probs)); continue
            seen.add(fact.lower())
            review = json.dumps({"confidence": n["confidence"], "note": (n.get("note") or "").strip(), "written_by": "Claude (AI). Facts checked through web search results (source pages could not be opened); needs a person's check"})
            rows.append(f"({q(n['scope'])},{q(n['topic'])},{q(fact)},{q(expl)},{q(n['source_title'].strip())},{q(src)},'draft',{q(review)}::jsonb)")
    sql = ("insert into public.gk_notes (scope, topic, fact, explanation, source_title, source_url, status, ai_review) values\n" + ",\n".join(rows) +
           "\non conflict do nothing;\nselect count(*) as total_notes from public.gk_notes;\n") if rows else "select 'nothing to load';\n"
    open(out, "w", encoding="utf8").write(sql)
    print(f"{len(rows)} ready, {len(bad)} refused")
    for t, p in bad: print("  refused", t, p)

if __name__ == "__main__":
    main(sys.argv[1], sys.argv[2:])

#!/usr/bin/env python3
"""Load Traditional Medicine MCQ keys found by Claude in the founder's eight textbooks (17 Dec 2026).

Reads out_*.json files (id, ans 1-4|null, exp, conf, src, flaw, notes). Later files win for the same id
(pass picture outputs after the text-batch outputs). For ans != null: mark that option correct ONLY if the question
still has no correct option and is not published; set the explanation; add a note; keep it flagged for the Drungtsho.
For ans == null: only a note (what was found), the key stays blank. Writes SQL; run with q.sh.
usage: load_mcq_keys.py -o out.sql out_a.json [out_b.json ...]
"""
import json, sys, datetime, os
# env FLAGSRC: short source name for flag_note (e.g. "the Four Tantras").
# env SRCNAME overrides the source wording (e.g. the Last Tantra commentaries book, second pass)
SRCNAME = os.environ.get("SRCNAME", "the founder's Traditional Medicine textbooks")
SRCNAME8 = os.environ.get("SRCNAME", "the founder's eight Traditional Medicine textbooks")
TODAY = datetime.date.today().strftime("%-d %b %Y")
a = sys.argv[1:]
out = a[a.index("-o") + 1]
files = [x for i, x in enumerate(a) if x.endswith(".json") and a[i - 1] != "-o"]
items = {}
for f in files:
    for o in json.load(open(f)):
        items[o["id"]] = o
q = lambda s, t: f"${t}${s}${t}$"
sql = ["begin;", "create temp table _c (n int);"]
keyed = blank = 0
for i, o in items.items():
    src = "; ".join(o.get("src") or [])
    if o.get("ans") in (1, 2, 3, 4) and o.get("conf") in ("high", "medium"):
        keyed += 1
        note = (f"Key set by Claude ({TODAY}) from {SRCNAME}: option {o['ans']}. "
                f"Confidence {o.get('conf','low')}. Sources: {src}. The Drungtsho must check it before publishing."
                + (f" Doubt: {o['flaw']}" if o.get("flaw") else "") + (f" Notes: {o['notes']}" if o.get("notes") else ""))
        fn = f"Drungtsho must check the key (Claude, from {os.environ.get('FLAGSRC', 'textbooks')}, confidence {o.get('conf','low')})."
        sql.append(
            f"with g as (select id from public.questions where id='{i}' and status<>'published' and not exists "
            f"(select 1 from public.question_options where question_id='{i}' and is_correct)), "
            f"u as (update public.question_options set is_correct = true where question_id in (select id from g) and position = {o['ans']} returning 1), "
            f"v as (update public.questions set explanation = {q(o.get('exp',''),'e')}, flagged = true, flag_note = {q(fn,'f')}, "
            f"ai_review = coalesce(ai_review,'{{}}'::jsonb) || jsonb_build_object('issues', coalesce(ai_review->'issues','[]'::jsonb) || to_jsonb(array[{q(note,'n')}])) "
            f"where id in (select id from g) and exists (select 1 from u) returning 1) insert into _c select count(*) from v;")
    else:
        blank += 1
        note = (f"Checked by Claude ({TODAY}) in {SRCNAME8}: the key could not be settled, left blank for the Drungtsho. "
                + (f"Problem: {o['flaw']}. " if o.get("flaw") else "") + (f"Found: {o['notes']}" if o.get("notes") else "") + (f" Sources: {src}" if src else ""))
        sql.append(f"update public.questions set ai_review = coalesce(ai_review,'{{}}'::jsonb) || jsonb_build_object('issues', coalesce(ai_review->'issues','[]'::jsonb) || to_jsonb(array[{q(note,'n')}])) where id='{i}' and status<>'published';")
sql += ["select json_build_object('keys_set', (select coalesce(sum(n),0) from _c));", "commit;"]
open(out, "w").write("\n".join(sql))
print(f"keys proposed: {keyed}, left blank: {blank}, sql: {out}")

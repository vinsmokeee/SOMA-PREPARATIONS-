#!/usr/bin/env python3
"""Load Traditional Medicine Paper II model answers written by Claude from the founder's eight textbooks (17 Dec 2026).

Reads <dir>/batch_NN.json (id, old answer, ...) and <dir>/out_NN.json (answer, kp, src, conf, notes), checks each,
and writes one SQL file. Update applies only if the stored answer is still the old one (editors' edits are never
overwritten) and the question is not published. Every answer is flagged for a Drungtsho. Run the SQL with q.sh.
usage: load_answers.py <dir> <N> [<N> ...]
"""
import json, re, sys, datetime

TODAY = datetime.date.today().strftime("%-d %b %Y")


def tib_share(t):
    L = [c for c in t if not c.isspace() and c not in "།༎་-–—.,:;()[]'\"/0123456789༼༽"]
    return sum(1 for c in L if "ༀ" <= c <= "࿿") / len(L) if L else 0


def check(item, o):
    p = []
    a = (o.get("answer") or "").strip()
    if not a:
        return ["empty answer"]
    marks = float(item["marks"])
    w = len(a.replace(" ", "").split("་"))  # Tibetan syllables (spacing differs between writers)
    # LENGTH_OK=id1,id2: the question itself sets a short word limit (checked by hand)
    ok_ids = set(filter(None, __import__("os").environ.get("LENGTH_OK", "").split(",")))
    if w < marks * 8 and item["id"] not in ok_ids:
        p.append(f"too short ({w} syllables, marks {marks:g})")
    if tib_share(a) < 0.95:
        p.append("not enough Tibetan script")
    if re.search(r"[A-Za-z]{3,}", a):
        p.append("contains Latin letters")
    kp = o.get("kp") or []
    if not kp or abs(sum(float(k.get("marks", 0)) for k in kp) - marks) > 0.01:
        p.append("marking guide marks do not add up")
    if not o.get("src"):
        p.append("no source recorded")
    return p


def main():
    d, ns = sys.argv[1], [int(x) for x in sys.argv[2:]]
    sql, ok, rep = ["begin;", "create temp table _c (n int);"], 0, []
    for n in ns:
        batch = json.load(open(f"{d}/wr_{n:02d}.json"))
        try:
            outs = {o["id"]: o for o in json.load(open(f"{d}/out_wr_{n:02d}.json"))}
        except Exception as e:
            rep.append(f"batch {n:02d}: unreadable ({e})"); continue
        for it in batch:
            o = outs.get(it["id"])
            probs = check(it, o) if o else ["no answer"]
            if probs:
                rep.append(f"{it['id']}: SKIPPED - " + "; ".join(probs)); continue
            if o["answer"].strip() == it["old"].strip():
                rep.append(f"{it['id']}: unchanged, skipped"); continue
            src = "; ".join(o["src"])
            head = ("Answer rechecked and revised by Claude" if __import__("os").environ.get("REDO") == "1" else "Full model answer written by Claude")
            note = (f"{head} ({TODAY}) from the founder's source books (private reference "
                    f"repo, tradmed/): {src}. Confidence {o.get('conf','low')}. The Drungtsho must check it before publishing.")
            if (o.get("notes") or "").strip():
                note += " Writer's notes: " + o["notes"].strip()
            fn = f"Drungtsho must check (Claude answer from textbooks, confidence {o.get('conf','low')})."
            t = f"x{n:02d}"
            kp = json.dumps(o["kp"], ensure_ascii=False)
            sql.append(
                f"with u as (update public.questions set model_answer = ${t}a${o['answer'].strip()}${t}a$, "
                f"key_points = ${t}k${kp}${t}k$::jsonb, flagged = true, flag_note = ${t}f${fn}${t}f$, "
                f"ai_review = coalesce(ai_review,'{{}}'::jsonb) || jsonb_build_object('issues', "
                f"coalesce(ai_review->'issues','[]'::jsonb) || to_jsonb(array[${t}n${note}${t}n$])) "
                f"where id = '{it['id']}' and model_answer = ${t}o${it['old']}${t}o$ and status <> 'published' "
                f"returning 1) insert into _c select count(*) from u;")
            ok += 1
    sql += ["select json_build_object('updated', (select coalesce(sum(n),0) from _c));", "commit;"]
    path = f"{d}/load_wr_{ns[0]:02d}-{ns[-1]:02d}.sql"
    open(path, "w").write("\n".join(sql))
    print(f"ready: {ok}, sql: {path}")
    for r in rep:
        print(" ", r)


if __name__ == "__main__":
    main()

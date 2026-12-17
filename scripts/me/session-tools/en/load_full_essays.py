#!/usr/bin/env python3
"""Load full English model essays written by Claude (founder, 17 Dec 2026: B.Ed English Paper II 30-mark essays had only outlines).

For each batch N it reads batch_NN.json (id, stem, old outline, target_words, status) and out_NN.json (written essay),
checks each essay, and writes a guarded update script. New model answer = full essay + the old outline kept as key points.
The update only applies if the stored answer is still the old one, so editors' later edits are never overwritten.
Published questions are skipped unless ALLOW_PUBLISHED=1 (the founder approved rewriting the 2 published ones).

Usage: python3 load_full_essays.py <dir> <N> [<N> ...] -> writes <dir>/load_<first>-<last>.sql and prints a report.
Run the SQL with scripts/me/session-tools/q.sh.
"""
import datetime, json, os, re, sys

TODAY = datetime.date.today().strftime("%-d %b %Y")
KEY_HEAD = "Key points (from the earlier outline):"
NOTE = (f"Full model essay written by Claude ({TODAY}) from the earlier outline (kept below as key points). "
        "An English editor must check it before publishing.")
NOTE_PUB = (f"Full model essay written by Claude ({TODAY}) from the earlier outline (kept below as key points). "
            "Already published: rewritten at the founder's request; an English editor should still check it.")


def check(item, out):
    a = (out.get("answer") or "").strip()
    if not a:
        return ["empty answer"]
    p = []
    w = len(a.split())
    t = item["target_words"]
    if w < t * 0.85:
        p.append(f"too short ({w} words, target {t})")
    if w > t * 1.3:
        p.append(f"too long ({w} words, target {t})")
    if "outline" in a.lower():
        p.append("mentions 'outline'")
    if re.search(r"^\s*(#|\*|- |\d+\. )", a, re.M) or "**" in a:
        p.append("markdown or list formatting")
    return p


def old_points(old):
    return re.sub(r"^\s*Outline\s*\(\d+-word essay\)\s*:\s*", "", old).strip()


def main():
    d = sys.argv[1]
    ns = [int(x) for x in sys.argv[2:]]
    allow_pub = os.environ.get("ALLOW_PUBLISHED") == "1"
    sql = ["begin;", "create temp table _c (n int);"]
    ok = bad = 0
    report = []
    for n in ns:
        batch = json.load(open(f"{d}/batch_{n:02d}.json"))
        try:
            outs = {o["id"]: o for o in json.load(open(f"{d}/out_{n:02d}.json"))}
        except Exception as e:
            report.append(f"batch {n:02d}: output unreadable ({e})")
            bad += len(batch)
            continue
        for item in batch:
            o = outs.get(item["id"])
            probs = ["no answer"] if not o else check(item, o)
            if probs:
                report.append(f"{item['id']}: SKIPPED - " + "; ".join(probs))
                bad += 1
                continue
            kp = old_points(item["old"])
            for a, b in item.get("kp_fixes", []):  # doubtful facts in the old outline, fixed in the kept key points
                assert a in kp, (item["id"], a)
                kp = kp.replace(a, b)
            new = o["answer"].strip() + "\n\n" + KEY_HEAD + "\n" + kp
            base = NOTE_PUB if item.get("status") == "published" else NOTE
            note = base + (f" Writer's notes: {o['notes'].strip()}" if (o.get("notes") or "").strip() else "")
            tag = f"e{n:02d}"
            guard = "" if allow_pub else "and status <> 'published' "
            sql.append(
                f"with u as (update public.questions set model_answer = ${tag}a${new}${tag}a$, "
                f"ai_review = coalesce(ai_review, '{{}}'::jsonb) || jsonb_build_object('issues', "
                f"coalesce(ai_review->'issues', '[]'::jsonb) || to_jsonb(array[${tag}n${note}${tag}n$])) "
                f"where id = '{item['id']}' and model_answer = ${tag}o${item['old']}${tag}o$ {guard}"
                f"returning 1) insert into _c select count(*) from u;")
            ok += 1
    sql.append("select json_build_object('updated', (select coalesce(sum(n), 0) from _c));")
    sql.append("commit;")
    path = f"{d}/load_{ns[0]:02d}-{ns[-1]:02d}.sql"
    open(path, "w").write("\n".join(sql))
    print(f"ready: {ok}, skipped: {bad}, sql: {path}")
    for r in report:
        print(" ", r)


if __name__ == "__main__":
    main()

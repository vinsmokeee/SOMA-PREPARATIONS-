#!/usr/bin/env python3
"""Load full Dzongkha model answers written by Claude (founder, 16 Dec 2026: 20/30-mark essays had only outlines).

For each batch N it reads batch_NN.json (input: id, stem, old outline) and out_NN.json (written answer), checks each
answer, and writes an update script. The new model answer = full answer + the old outline kept as key points.
The update only applies if the stored answer is still the old one, so editors' later edits are never overwritten.

Usage: python3 load_full_answers.py <dir> <N> [<N> ...]  -> writes <dir>/load_<first>-<last>.sql and prints a report.
Run the SQL with scripts/me/session-tools/q.sh.
"""
import json, re, sys

import datetime
TODAY = datetime.date.today().strftime("%-d %b %Y")
KEY_HEAD = "གནད་དོན་གཙོ་བོ། (key points)"
NOTE = (f"Full model answer written by Claude ({TODAY}) from the earlier outline (kept below as key points); "
        "spelling and case endings checked in the DDC Dzongkha-English Dictionary and The Grammar of Dzongkha. "
        "A Dzongkha editor must check style and accuracy before publishing.")


def target_words(item):
    hint = item.get("length_hint") or ""
    nums = [int("".join(str("༠༡༢༣༤༥༦༧༨༩".index(c)) for c in g)) for g in re.findall(r"[༠-༩]+", hint)]
    if nums:
        return max(nums)
    marks = int(float(item["marks"]))
    if marks >= 30:
        return 500
    if marks <= 15:
        return 300
    return 400


def tibetan_share(t):
    letters = [c for c in t if not c.isspace() and c not in "།༎་-–—.,:;()[]'\"/0123456789"]
    if not letters:
        return 0
    return sum(1 for c in letters if "ༀ" <= c <= "࿿") / len(letters)


def check(item, out):
    problems = []
    a = (out.get("answer") or "").strip()
    if not a:
        return ["empty answer"]
    words = len(a.split())
    tgt = target_words(item)
    form = out.get("form", "essay")
    low = 0.55 if form != "essay" else 0.7
    # LENGTH_OK=id1,id2: items whose short length was checked by hand (e.g. an office order)
    length_ok = set(filter(None, __import__("os").environ.get("LENGTH_OK", "").split(",")))
    if words < tgt * low and item["id"] not in length_ok:
        problems.append(f"too short ({words} words, target {tgt})")
    if words > tgt * 1.6:
        problems.append(f"too long ({words} words, target {tgt})")
    share = tibetan_share(a)
    if share < 0.95:
        problems.append(f"not enough Dzongkha script ({share:.0%})")
    if re.search(r"[A-Za-z]{4,}", a):
        problems.append("contains English words")
    if "outline" in a.lower():
        problems.append("still an outline")
    return problems


def old_points(old):
    t = re.sub(r"^\s*ལན་གྱི་དཔེ་\s*\(outline\)\s*[-–:]?\s*", "", old).strip()
    return t


def main():
    d = sys.argv[1]
    ns = [int(x) for x in sys.argv[2:]]
    sql = ["begin;", "create temp table _c (n int);"]
    ok = bad = 0
    report = []
    for n in ns:
        batch = json.load(open(f"{d}/batch_{n:02d}.json"))
        try:
            outs = {o["id"]: o for o in json.load(open(f"{d}/out_{n:02d}.json"))}
        except Exception as e:  # missing or broken file
            report.append(f"batch {n:02d}: output unreadable ({e})")
            bad += len(batch)
            continue
        for item in batch:
            o = outs.get(item["id"])
            if not o:
                report.append(f"{item['id']}: no answer")
                bad += 1
                continue
            probs = check(item, o)
            if probs:
                report.append(f"{item['id']}: SKIPPED - " + "; ".join(probs))
                bad += 1
                continue
            # NO_KEY_POINTS=1: do not keep the old outline (e.g. live questions whose old text had wrong facts)
            if __import__("os").environ.get("NO_KEY_POINTS") == "1":
                new = o["answer"].strip()
            else:
                new = o["answer"].strip() + "\n\n" + KEY_HEAD + "\n" + old_points(item["old"])
            base = NOTE
            if __import__("os").environ.get("NO_KEY_POINTS") == "1":
                base = (NOTE.replace(" (kept below as key points)", " (old text replaced, not kept)")
                        .replace("A Dzongkha editor must check style and accuracy before publishing.",
                                 "Already published: rewritten at the founder's request; a Dzongkha editor should still check it."))
            note = base + (f" Writer's notes: {o['notes'].strip()}" if (o.get("notes") or "").strip() else "")
            tag = f"x{n:02d}"
            sql.append(
                f"with u as (update public.questions set model_answer = ${tag}a${new}${tag}a$, "
                f"ai_review = coalesce(ai_review, '{{}}'::jsonb) || jsonb_build_object('issues', "
                f"coalesce(ai_review->'issues', '[]'::jsonb) || to_jsonb(array[${tag}n${note}${tag}n$])) "
                f"where id = '{item['id']}' and model_answer = ${tag}o${item['old']}${tag}o$ " + ("" if __import__("os").environ.get("ALLOW_PUBLISHED") == "1" else "and status <> 'published' ") +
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

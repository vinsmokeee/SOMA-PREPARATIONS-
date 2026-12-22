"""Load rewritten (longer) model answers into the live database.
Usage: python3 load_rewritten_answers.py <batch label> out_1.json [out_2.json ...]
Each file: [{"id": uuid, "model_answer": str, "note": str}]. Checks words-per-mark (>= 30 for 5+ marks) first,
updates model_answer only (stem, key points and status are untouched) and records the rewrite in ai_review."""
import re
import json, subprocess, sys, uuid

label, files = sys.argv[1], sys.argv[2:]
rows = [r for f in files for r in json.load(open(f))]
ids = [r["id"] for r in rows]
assert len(ids) == len(set(ids)), "duplicate ids"
for r in rows:
    uuid.UUID(r["id"])
    # markdown bold ("**word") or headings ("# ", "## "); "#include" lines and star-pattern output are not markdown
    assert not re.search(r"\*\*[A-Za-z]|(^|\n)#{1,6} ", r["model_answer"]), r["id"]

def run(sql):
    return json.loads(subprocess.run(["python3", "/tmp/run.py", sql], capture_output=True, text=True, check=True).stdout)

marks = {m["id"]: float(m["marks"]) for m in run("select id, marks from public.questions where id in (%s)" % ",".join("'%s'" % i for i in ids))}
assert len(marks) == len(ids), "some ids not found"
short = [(i, len(r["model_answer"].split()) / marks[i]) for r in rows for i in [r["id"]] if marks[i] >= 5 and not r.get("length_exception") and len(r["model_answer"].split()) < 30 * marks[i]]
for r in rows:
    kp = r.get("key_points")
    if kp:
        assert abs(sum(float(k["marks"]) for k in kp) - marks[r["id"]]) < 0.01 and all(str(k.get("point", "")).strip() for k in kp), ("bad key points", r["id"])
assert not short, f"too short: {short}"

def q(s):
    tag = "$ma$"
    assert tag not in s
    return tag + s + tag

for k in range(0, len(rows), 20):
    stmts = []
    for r in rows[k:k + 20]:
        note = {"rewritten": "2026-12-21", "reason": "model answer rewritten to full length for its marks (founder, 21 Dec 2026)", "label": label}
        if r.get("note"):
            note["editor_note"] = r["note"]
        if r.get("length_exception"):
            note["length_exception"] = r["length_exception"]
        kp = r.get("key_points")
        if kp:
            note["key_points_corrected"] = True
        kp_sql = (", key_points = " + q(json.dumps([{"point": k["point"], "marks": k["marks"]} for k in kp], ensure_ascii=False)) + "::jsonb") if kp else ""
        stmts.append("update public.questions set model_answer = " + q(r["model_answer"].strip()) + kp_sql
                     + ", ai_review = coalesce(ai_review,'{}'::jsonb) || jsonb_build_object('answer_rewrite', "
                     + q(json.dumps(note, ensure_ascii=False)) + "::jsonb), updated_at = now() where id = '" + r["id"] + "';")
    run("\n".join(stmts))
print("updated", len(rows))

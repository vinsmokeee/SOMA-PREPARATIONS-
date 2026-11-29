"""t3check.py <module> <mcq.json>: put the parsed MCQs into a Paper III module (replaces __MCQ__), build it, and list
near-duplicate stems against live questions of the same specialisation (spstems.json from the scratchpad)."""
import sys, json, runpy, difflib, subprocess, os
mod, mj = sys.argv[1], sys.argv[2]
S = os.environ.get("S", ".")
f = f"scripts/me/{mod}.py"; s = open(f).read()
if "__MCQ__" in s:
    s = s.replace("__MCQ__", open(mj).read()); open(f, "w").write(s)
print(subprocess.run(["python3", "-I", "scripts/me/build_me_questions.py", f, f"{S}/t.sql"], capture_output=True, text=True).stdout.strip())
print(subprocess.run(["python3", "scripts/me/session-tools/hashcheck.py", f], capture_output=True, text=True).stdout.strip().splitlines()[-1])
d = runpy.run_path(f); live = [r for r in json.load(open(f"{S}/spstems.json")) if r["spec"] == d["SPECIALISATION"]]
for x in d["Q"]:
    st = x["stem"][:200] if x["type"] != "passage" else x["stem"].split("\n")[-1][:200]
    for r in live:
        rs = r["s"][:200] if not r["s"].startswith("Case") else r["s"].split("\n")[-1][:200]
        if difflib.SequenceMatcher(None, st.lower(), rs.lower()).ratio() > 0.75:
            print("NEAR", x["key"], "|", st[:90], "||", rs[:90])

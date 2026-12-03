import re, json, sys
t = open(sys.argv[1]).read()
t = t[t.index("1. ‘International law’"):t.index("SECTION A: PART II")]
lines = [l.strip() for l in t.splitlines()]
lines = [l for l in lines if l and not l.startswith("PAPER III") and not re.match(r"Page \d+ of", l)]
ms, cur, field = [], None, None
for l in lines:
    m = re.match(r"^(\d{1,2})\.\s+(.*)", l)
    o = re.match(r"^\(([a-d])\)\s*(.*)", l)
    if m and (cur is None or int(m.group(1)) == cur["n"] + 1):
        cur = {"n": int(m.group(1)), "stem": m.group(2), "opts": []}; ms.append(cur); field = "stem"
    elif o:
        cur["opts"].append(o.group(2)); field = "opt"
    elif field == "stem":
        cur["stem"] += " " + l
    else:
        cur["opts"][-1] += " " + l
for m in ms:
    m["stem"] = re.sub(r"\s+", " ", m["stem"]).strip()
    m["opts"] = [re.sub(r"\s+", " ", x).strip() for x in m["opts"]]
json.dump(ms, open(sys.argv[2], "w"), ensure_ascii=False, indent=0)
for m in ms: print(m["n"], len(m["opts"]), m["stem"][:60], "|", [x[:25] for x in m["opts"]])

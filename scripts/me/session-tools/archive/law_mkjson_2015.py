"""mkjson.py in.json out.txt [fixes.json]: write the MCQ list in the module's JSON layout."""
import json, sys
d = json.load(open(sys.argv[1]))
ms = d["mcq"] if isinstance(d, dict) else d
out = ["["]
for i, m in enumerate(ms):
    out.append("{")
    out.append(f'"n": {m["n"]},')
    out.append(f'"stem": {json.dumps(m["stem"], ensure_ascii=False)},')
    out.append('"opts": [')
    out.append(",\n".join(json.dumps(o, ensure_ascii=False) for o in m["opts"]))
    out.append("]")
    out.append("}" + ("," if i < len(ms) - 1 else ""))
out.append("]")
open(sys.argv[2], "w").write("\n".join(out))

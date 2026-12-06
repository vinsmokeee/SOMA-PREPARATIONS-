import sys, json, runpy, difflib
S="/tmp/claude-0/-home-user/0bd4e93e-965e-5d59-8f92-3f48621e7a2f"
d=runpy.run_path(sys.argv[1]); live=[r for r in json.load(open(S+"/spstems.json")) if r["spec"]==d["SPECIALISATION"]]
def st(x): return x["stem"][:200] if x["type"]!="passage" else x["stem"].split("\n")[-1][:200]
Q=d["Q"]; n=0
for i,x in enumerate(Q):
    for r in live:
        rs=r["s"][:200] if not r["s"].startswith("Case") else r["s"].split("\n")[-1][:200]
        if difflib.SequenceMatcher(None,st(x).lower(),rs.lower()).ratio()>0.75: print("LIVE",x["key"],st(x)[:80]);n+=1
    for y in Q[i+1:]:
        if difflib.SequenceMatcher(None,st(x).lower(),st(y).lower()).ratio()>0.75: print("SELF",x["key"],y["key"],st(x)[:60]);n+=1
print("near clashes",n,"of",len(Q))

import sys, json, runpy, difflib, re
S="/tmp/claude-0/-home-user/0bd4e93e-965e-5d59-8f92-3f48621e7a2f"
d=runpy.run_path(sys.argv[1]); live=[r for r in json.load(open(S+"/card_emr2/spstems.json")) if r["spec"]==d["SPECIALISATION"]]
def norm(s):
    s=s.split("\n")[-1] if ("\n" in s) else s
    s=re.sub(r'^(Part II, question \d+\.|Section B, case \d+\.|Question \d+:)\s*','',s)
    s=re.sub(r'\(\d+ marks?\)\s*$','',s)
    return s.strip().lower()[:200]
Q=d["Q"]; n=0
L=[norm(r["s"]) for r in live]
for i,x in enumerate(Q):
    a=norm(x["stem"])
    # for cases compare the intro too
    intro=x["stem"].split("\n")[0].lower()[:200]
    for r,rs in zip(live,L):
        if difflib.SequenceMatcher(None,a,rs).ratio()>0.75 or (x["type"]=="long_answer" and difflib.SequenceMatcher(None,intro,r["s"].split("\n")[0].lower()[:200]).ratio()>0.75): print("LIVE",x["key"],a[:80],"||",rs[:60]);n+=1
    for y in Q[i+1:]:
        b=norm(y["stem"])
        if difflib.SequenceMatcher(None,a,b).ratio()>0.75: print("SELF",x["key"],y["key"],a[:70],"||",b[:70]);n+=1
print("near clashes",n,"of",len(Q))

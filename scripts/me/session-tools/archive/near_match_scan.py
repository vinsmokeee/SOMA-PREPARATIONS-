import sys, json, runpy, difflib, os
S=os.environ["S"]; f=sys.argv[1]; th=float(sys.argv[2])
d=runpy.run_path(f); live=[r["s"] for r in json.load(open(f"{S}/spstems.json")) if r["spec"]==d["SPECIALISATION"]]
for x in d["Q"]:
    st=x["stem"].split("\n\n")[-1][:200].lower()
    best=sorted(((difflib.SequenceMatcher(None,st,r.split("\n\n")[-1][:200].lower()).ratio(),r) for r in live),reverse=True)[:2]
    for b,r in best:
        if b>th: print(x["key"],round(b,2),"|",st[:80],"||",r.split("\n\n")[-1][:100].replace("\n"," "))

import json,sys,difflib,re
S=sys.argv[1]; name=sys.argv[2]; spec=sys.argv[3]
live=[r["s"] for r in json.load(open(f"{S}/spstems.json")) if r["spec"]==spec]
print("live",len(live))
d=json.load(open(f"{S}/t3_2019c/json/{name}.json"))
items=[(f"M{m['n']}",m["stem"]+" "+" ".join(m["opts"])) for m in d["mcq"]]
# chunk rest by lines of numbered questions
for i,l in enumerate(re.split(r"\n\s*\d+\.\s", d["rest"])):
    items.append((f"R{i}", l[:300]))
for k,s in items:
    best=[]
    for r in live:
        a=s[:200].lower(); 
        for seg in [r[:200].lower(), r.split("\n")[-1][:200].lower()]:
            best.append((difflib.SequenceMatcher(None,a,seg).ratio(),r))
    best.sort(key=lambda x:-x[0])
    b=best[0]
    print(f"{k} {b[0]:.2f} | {s[:80]!r} || {b[1][:100]!r}")

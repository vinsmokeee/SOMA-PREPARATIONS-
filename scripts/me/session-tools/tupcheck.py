import json,re,sys,ast
d=json.load(open(sys.argv[1])); extra=[]
for f in sys.argv[3:]:
    ns={}; import runpy; m=runpy.run_path(f); extra+= [x['stem'] for x in m['Q']]
doc=open(sys.argv[2]).read()
for line in doc.splitlines():
    if line.startswith("('me-"):
        t=ast.literal_eval(line); rx=re.compile('^'+'.*'.join(re.escape(p) for p in t[1].split('%'))+'$',re.S)
        live=[x for x in d if x['paper']==t[0] and rx.match(x['s'])]; ex=[s for s in extra if rx.match(s)]
        print(len(t[1].strip('%')), len(live), len(ex), t[3])

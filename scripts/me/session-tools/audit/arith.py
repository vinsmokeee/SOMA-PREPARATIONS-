import json,re,collections
num=r'\d+(?:\.\d+)?'
pat=re.compile(r'(?<![\d.,/^:])('+num+r'(?:\s*[-+x×*÷]\s*'+num+r')+)\s*=\s*(-?'+num+r')(?![\d,/^.]\d|\s*[x×*/÷^]|%|\s*/)')
res=[]
for l in open('bank.jsonl'):
    r=json.loads(l)
    for fld in ('explanation','model_answer'):
        t=r.get(fld) or ''
        t=t.replace(',','')  # thousands separators
        for m in pat.finditer(t):
            e,v=m.group(1),float(m.group(2))
            pre=t[max(0,m.start()-3):m.start()]
            if re.search(r'[\^(]$',pre): continue
            if re.search(r'[a-zA-Z]\s*$',t[max(0,m.start()-1):m.start()]): continue
            try: val=eval(e.replace('×','*').replace('x','*').replace('÷','/'))
            except Exception: continue
            if abs(val-v)>max(0.02*abs(v),0.011):
                res.append(dict(id=r['id'],u=r['paper']+'/'+(r['spec'] or r['grp'] or ''),f=fld,st=r['st'],expr=m.group(0),calc=round(val,4),ctx=t[max(0,m.start()-80):m.end()+40].replace('\n',' ')))
json.dump(res,open('arith.json','w'),ensure_ascii=False,indent=0)
print(len(res))
for x in res[:60]: print(x['id'][:8],x['u'],x['f'],x['st'],'|',x['expr'],'calc',x['calc'],'\n    ',x['ctx'])

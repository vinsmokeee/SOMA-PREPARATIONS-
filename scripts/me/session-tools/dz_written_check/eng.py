import json,re,glob,sys,collections
w={}
for f in glob.glob('/tmp/dzw/in/*.json'):
  for q in json.load(open(f)): w[q['id']]=f[-8:-5].strip('/')
L=lambda s:len(re.findall('[A-Za-z]',s or '')); D=lambda s:len(re.findall('[\u0f40-\u0fbc]',s or ''))
for n in('waiting','published'):
  x=json.load(open(f'/tmp/dzw/all_{n}.json')); x=x if isinstance(x,list) else list(x.values())
  c=collections.Counter(); ex={}
  for q in x:
    if L(q['model_answer'])>D(q['model_answer']):
      k=(w.get(q['id'],'?'),'Q-en' if L(q['stem'])>D(q['stem']) else 'Q-dz'); c[k]+=1; ex.setdefault(k,[]).append((q['id'][:8],q['stem'][:110],(q['model_answer'] or '')[:90]))
  print(n)
  for k in sorted(c): print(k,c[k],ex[k][0])

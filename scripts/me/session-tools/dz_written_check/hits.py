import json,re,sys
L=json.load(open('/tmp/dzw/live.json'))
def fields(r):
    yield 'stem',r['stem'] or ''; yield 'ans',r['model_answer'] or ''; yield 'exp',r['explanation'] or ''; yield 'alt',r['alternative_answers'] or ''
    yield 'kp',json.dumps(r['key_points'],ensure_ascii=False) if r['key_points'] else ''
    for o in r['o'] or []: yield 'opt'+('*' if o['c'] else ''),o['b']
def show(rx,n=12,w=35):
    c={};ex=[]
    for r in L:
        for f,t in fields(r):
            m=re.search(rx,t)
            if m: c[f]=c.get(f,0)+1; ex.append((r['id'][:8],r['status'][:3],r['qt'],f,t[max(0,m.start()-w):m.end()+w].replace('\n','⏎')))
    print('###',rx,c)
    for e in ex[:n]: print('  ',*e)
if __name__=='__main__':
    for a in sys.argv[2:]: show(a,int(sys.argv[1]))

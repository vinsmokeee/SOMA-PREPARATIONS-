import sys, re
txt = open(sys.argv[1]).read()
s = txt.index(sys.argv[2]); e = txt.index(sys.argv[3], s)
lines = []
for l in txt[s:e].split('\n'):
    if re.search(r'BCSE-B\.Ed Graduates Examination|English for B\.Ed Dzongkha|ENGLISH FOR B\.ED DZONGKHA', l, re.I):
        lines.append(None); continue
    lines.append(l.strip())
paras, cur = [], []
for l in lines:
    if l is None: continue
    if l == '':
        if cur and re.search(r'[.:!?"”’)]$', cur[-1]): paras.append(' '.join(cur)); cur = []
        continue
    cur.append(l)
if cur: paras.append(' '.join(cur))
res = '\n\n'.join(re.sub(r'\s+', ' ', p) for p in paras)
for a, b in [('’', "'"), ('‘', "'"), ('“', '"'), ('”', '"'), ('–', '-'), ('—', '-'), ('…', '...')]:
    res = res.replace(a, b)
open(sys.argv[4], 'w').write(res + '\n')

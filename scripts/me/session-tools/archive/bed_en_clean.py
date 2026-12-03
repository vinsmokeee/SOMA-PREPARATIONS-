import sys, re
txt = open(sys.argv[1]).read()
start, end = sys.argv[2], sys.argv[3]
s = txt.index(start); e = txt.index(end, s)
lines = txt[s:e].split('\n')
out = []
for l in lines:
    if 'PAPER I: ENGLISH FOR B.ED.' in l or re.match(r'\s*Page \d+ of \d+', l):
        out.append('<<PB>>'); continue
    out.append(l.rstrip())
paras, cur, prev_len, prev = [], [], 0, ''
def flush():
    global cur
    if cur: paras.append(' '.join(x.strip() for x in cur))
    cur = []
for l in out:
    if l == '<<PB>>':
        continue
    if not l.strip():
        if cur and re.search(r'[.:!?"”’]$', cur[-1].strip()): flush()
        continue
    st = l.strip()
    if cur:
        p = cur[-1].strip()
        if re.match(r'^\d+\.\s', st) or (re.search(r'[.:!?"”’]$', p) and len(cur[-1].rstrip()) < 92) or (len(p) < 60 and not re.search(r'[.,;:]$', p) and p[:1].isupper() and len(cur)==1):
            flush()
    cur.append(l)
flush()
res = '\n\n'.join(re.sub(r'\s+', ' ', p) for p in paras)
res = res.replace('’', "'").replace('‘', "'").replace('“', '"').replace('”', '"').replace('–', '-').replace('—', '-')
open(sys.argv[4], 'w').write(res + '\n')

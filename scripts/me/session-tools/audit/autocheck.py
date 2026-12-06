import json, re, collections, unicodedata, hashlib
rows=[json.loads(l) for l in open('bank.jsonl')]
F=collections.defaultdict(list)   # code -> list of ids
def add(code,r,note=''): F[code].append((r['id'],r['paper'],r['grp'] or r['spec'] or r['cat'],note[:200]))
TIB=re.compile(r'[ༀ-࿿]')
BADTIB=re.compile(r'[་།༌ ][ཱ-྄ྍ-ྼ]')   # vowel/subjoined after tsheg/shad/space = broken text
DBL=re.compile(r'་་')
LAT_IN_TIB=re.compile(r'[ཀ-ྼ][A-Za-z]|[A-Za-z][ཀ-ྼ]')
LETTERREF=re.compile(r'\b(?:[A-D]|\([a-d]\)|[a-d]\))\s*(?:and|&|,|or)\s*(?:[A-D]|\([a-d]\)|[a-d]\))\b')
STUDENT_NOTE=re.compile(r"Claude|Drungtsho must check|to be confirmed|editor to check|please check before publishing",re.I)
MARKS_IN_STEM=re.compile(r'\((\d+(?:\.\d+)?)\s*marks?\)\s*$',re.I)
ARITH=re.compile(r'(?<![\w.])(\d+(?:\.\d+)?(?:\s*[-+x×*/÷]\s*\d+(?:\.\d+)?)+)\s*=\s*(-?\d+(?:\.\d+)?)(?![\d.])')
def norm(s): return re.sub(r'\W+','',(s or '').lower())
for r in rows:
    t=r['t']; st=r['stem'] or ''; ex=r['explanation'] or ''; ma=r['model_answer'] or ''
    txt=' '.join([st,ex,ma]+[o['b'] or '' for o in (r['opts'] or [])])
    if not st.strip(): add('EMPTY_STEM',r)
    if '�' in txt: add('REPLACEMENT_CHAR',r)
    if BADTIB.search(txt): add('DZ_BROKEN_STACK',r,BADTIB.search(txt).group())
    if DBL.search(txt): add('DZ_DOUBLE_TSHEG',r)
    if LAT_IN_TIB.search(txt): add('DZ_LATIN_GLUED',r,LAT_IN_TIB.search(txt).group())
    if STUDENT_NOTE.search(ex+' '+ma): add('INTERNAL_NOTE_VISIBLE',r,STUDENT_NOTE.search(ex+' '+ma).group())
    if t=='mcq':
        o=r['opts'] or []
        if len(o)!=4: add('MCQ_NOT_4_OPTIONS',r,str(len(o)))
        nc=sum(1 for x in o if x['c'])
        if nc!=1: add('MCQ_KEY_COUNT',r,str(nc))
        bodies=[re.sub(r'\s+',' ',(x['b'] or '').strip().lower()) for x in o]
        if len(set(bodies))<len(bodies): add('MCQ_DUP_OPTIONS',r)
        if any(not (x['b'] or '').strip() for x in o) and not r['image_url']: add('MCQ_EMPTY_OPTION',r)
        if not ex.strip(): add('MCQ_NO_EXPLANATION',r)
        for x in o:
            if LETTERREF.search(x['b'] or '') and not re.match(r'^\s*(both|neither|only)',x['b'] or '',re.I): add('MCQ_OPTION_REFERS_LETTERS',r,x['b'])
        # explanation says answer letter
        m=re.search(r"(?:the answer|correct answer|correct option|answer key|the key)\s*(?:is|:)\s*\(?([A-D])\)?(?![\w'’])",ex)
        if m and len(o)==4 and nc==1:
            k='ABCD'[[x['c'] for x in o].index(True)]
            if m.group(1).upper()!=k: add('MCQ_EXPL_LETTER_MISMATCH',r,f'exp says {m.group(1)} key {k}')
        for m in ARITH.finditer(ex):
            e=m.group(1).replace('×','*').replace('x','*').replace('÷','/')
            try:
                v=eval(e); w=float(m.group(2))
                if abs(v-w)>max(0.011,abs(w)*0.006): add('ARITH_IN_EXPLANATION',r,f'{m.group(0)} -> {v:.4g}')
            except Exception: pass
    else:
        kp=r['key_points'] or []
        if t not in ('essay',) and not ma.strip(): add('WRITTEN_NO_MODEL',r)
        if kp:
            try:
                s=sum(float(x.get('marks',x[1] if isinstance(x,list) else 0)) if isinstance(x,dict) else float(x[1]) for x in kp)
                if r['marks'] is not None and abs(s-float(r['marks']))>0.01: add('KEYPOINTS_SUM_NE_MARKS',r,f'{s} vs {r["marks"]}')
            except Exception as e: add('KEYPOINTS_UNPARSED',r,str(kp)[:80])
        elif t not in ('essay','translation'): add('WRITTEN_NO_KEYPOINTS',r)
        m=MARKS_IN_STEM.search(st)
        if m and r['marks'] is not None and abs(float(m.group(1))-float(r['marks']))>0.01: add('STEM_MARKS_NE_MARKS',r,f'stem {m.group(1)} col {r["marks"]}')
        for m in ARITH.finditer(ma):
            e=m.group(1).replace('×','*').replace('x','*').replace('÷','/')
            try:
                v=eval(e); w=float(m.group(2))
                if abs(v-w)>max(0.011,abs(w)*0.006): add('ARITH_IN_MODEL',r,f'{m.group(0)} -> {v:.4g}')
            except Exception: pass
    if re.search(r'\b(figure|diagram|shown below|given below figure|picture|graph below)\b',st,re.I) and not r['image_url']:
        add('FIGURE_REFERENCED_NO_IMAGE',r)
# exact duplicates by normalized stem+options within same paper/unit
g=collections.defaultdict(list)
for r in rows:
    key=(r['paper'],r['grp'],r['spec'],r['cat'],norm(r['stem'])+'|'+'|'.join(sorted(norm(o['b']) for o in (r['opts'] or []))))
    g[key].append(r)
for k,v in g.items():
    if len(v)>1 and len(k[4])>12:
        for r in v: add('DUPLICATE_EXACT',r,f'{len(v)} copies')
json.dump({k:v for k,v in F.items()},open('auto_findings.json','w'),ensure_ascii=False)
print(len(rows))
for k,v in sorted(F.items(),key=lambda x:-len(x[1])): print(f'{k:32s} {len(v)}')

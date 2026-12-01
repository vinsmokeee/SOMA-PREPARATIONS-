"""Check Dzongkha text in the question bank against the founder's dictionary and grammar (docs/DZONGKHA_REFERENCE.md).

usage: check_bank.py <bank.json> <dictionary.clean.txt> <grammar.raw.txt> <out.json>

bank.json: rows exported from public.questions (id, stem, explanation, model_answer, key_points, opts[{id,body,ok}], topic).
Reports, per question and field:
  unknown   - syllables found in neither book
  damaged   - syllables that look like a dictionary syllable with a stacked letter dropped (the RCSC/DDC font fault),
              with the repair best supported by the dictionary and the words around it
  particle  - genitive/ergative ending that breaks the spelling rule (Grammar of Dzongkha p. 103, 169)
  punct     - double tsheg, or tsheg before shad after a letter other than ང
"""
import collections, json, re, sys

TIB = 'ཀ-ྼ'
SYL = re.compile(f'[{TIB}]+')
SUBJ = set(chr(c) for c in range(0x0F90, 0x0FBD))
bank, dpath, gpath, opath = sys.argv[1:5]

dtext = open(dpath, encoding='utf-8').read()
gtext = open(gpath, encoding='utf-8').read()
lex = collections.Counter(SYL.findall(dtext)) + collections.Counter(SYL.findall(gtext))
pairs = collections.Counter()
for t in (dtext, gtext):
    for m in re.finditer(f'([{TIB}]+)་(?=([{TIB}]+))', t):
        pairs[(m.group(1), m.group(2))] += 1

index = collections.defaultdict(set)  # syllable with 1 or 2 subjoined letters removed -> real syllables
for s in lex:
    subs = [i for i, ch in enumerate(s) if ch in SUBJ]
    for i in subs:
        index[s[:i] + s[i + 1:]].add(s)
    for a in subs:
        for b in subs:
            if a < b:
                index[''.join(ch for k, ch in enumerate(s) if k not in (a, b))].add(s)

GEN = {'གི': 'g', 'གིས': 'g', 'གྱི': 'gy', 'གྱིས': 'gy', 'ཀྱི': 'ky', 'ཀྱིས': 'ky'}
RULE = {**{c: 'gy' for c in 'ནམརལ'}, **{c: 'g' for c in 'གང'}, **{c: 'ky' for c in 'དབས'}}
FORM = {('g', False): 'གི', ('g', True): 'གིས', ('gy', False): 'གྱི', ('gy', True): 'གྱིས', ('ky', False): 'ཀྱི',
        ('ky', True): 'ཀྱིས'}
VOWELS = set('ཱིེོུ')
PREFIXES = set('གདབམའ')


def final_letter(s):
    """The suffix letter that decides the particle (a second suffix ས/ད counts as the final letter), else None."""
    if s[-1] in SUBJ:
        return None  # ends in a stacked letter: no suffix (e.g. ཀརྨ)
    if any(ch in VOWELS for ch in s):
        tail = s[max(i for i, ch in enumerate(s) if ch in VOWELS) + 1:]
    else:
        core = [ch for ch in s if ch not in SUBJ]
        if len(core) < 2:
            return None
        tail = core[-1] if not (len(core) == 2 and core[0] in PREFIXES) else ''
        if len(core) == 3 and core[0] in PREFIXES:
            tail = core[-1]
        if len(core) == 4:
            tail = core[-1]
    if len(tail) == 2 and tail[1] in 'སད':
        tail = tail[1]  # second suffix: ཚོགས་ཀྱི, ཁྲིམས་ཀྱི
    if tail in ('མ', 'པ', 'ཝ'):
        core = [ch for ch in s if ch not in SUBJ and ch not in VOWELS]
        if len(core) >= 3 and core[-2] in 'གངདནབམརལསཡའ':
            return None  # Dzongkha ending (ཉིནམ, ལགཔ, འབདཝ): read as a vowel ending, takes གི (DDC dictionary usage)
    return tail if len(tail) == 1 else None


def best_repair(s, prev, nxt):
    cands = index.get(s, set())
    if not cands:
        return None, []
    scored = sorted(((pairs[(prev, c)] + pairs[(c, nxt)]) * 1000 + lex[c], c) for c in cands)
    scored.reverse()
    ctx = pairs[(prev, scored[0][1])] + pairs[(scored[0][1], nxt)]
    return (scored[0][1] if ctx else None), [c for _, c in scored[:4]]


def check_text(t):
    out = []
    toks = list(re.finditer(f'[{TIB}]+', t))
    for k, m in enumerate(toks):
        s = m.group(0)
        prev = toks[k - 1].group(0) if k else ''
        nxt = toks[k + 1].group(0) if k + 1 < len(toks) else ''
        if s not in lex:
            rep, cands = best_repair(s, prev, nxt)
            if cands:
                out.append({'kind': 'damaged', 'syl': s, 'at': m.start(), 'repair': rep, 'cands': cands,
                            'ctx': t[max(0, m.start() - 25):m.end() + 25]})
            else:
                out.append({'kind': 'unknown', 'syl': s, 'at': m.start(), 'ctx': t[max(0, m.start() - 25):m.end() + 25]})
        if s in GEN and prev and t[toks[k - 1].end():m.start()] == '་':
            f = final_letter(prev)
            want = RULE.get(f)
            if want and GEN[s] != want:
                out.append({'kind': 'particle', 'syl': s, 'after': prev, 'want': FORM[(want, s.endswith('ས'))],
                            'at': m.start(), 'ctx': t[max(0, m.start() - 25):m.end() + 25]})
    for m in re.finditer('་་+', t):
        out.append({'kind': 'punct', 'what': 'double tsheg', 'at': m.start(), 'ctx': t[max(0, m.start() - 25):m.end() + 25]})
    for m in re.finditer(f'([{TIB}])་།', t):
        if m.group(1) != 'ང':
            out.append({'kind': 'punct', 'what': 'tsheg before shad', 'at': m.start(),
                        'ctx': t[max(0, m.start() - 25):m.end() + 25]})
    return out


rows = json.load(open(bank, encoding='utf-8'))
report = []
for x in rows:
    fields = [('stem', x.get('stem') or ''), ('explanation', x.get('explanation') or ''),
              ('model_answer', x.get('model_answer') or '')]
    if x.get('key_points'):
        fields.append(('key_points', json.dumps(x['key_points'], ensure_ascii=False)))
    for o in x.get('opts') or []:
        fields.append((f"opt:{o['id']}:{'ok' if o['ok'] else 'wrong'}", o['body'] or ''))
    for name, t in fields:
        if not SYL.search(t):
            continue
        for f in check_text(t):
            f.update(qid=x['id'], field=name, topic=x.get('topic'), status=x.get('status'), batch=x.get('batch'))
            report.append(f)
json.dump(report, open(opath, 'w', encoding='utf-8'), ensure_ascii=False, indent=0)
c = collections.Counter(f['kind'] for f in report)
print(dict(c), 'questions affected:', len({f['qid'] for f in report}))

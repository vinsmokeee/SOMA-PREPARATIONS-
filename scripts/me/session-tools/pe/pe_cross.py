"""Near-duplicate check for new PE batches (Claude, 18 Dec 2026).
usage: S=<scratchpad> python3 scripts/me/session-tools/pe/pe_cross.py 41 42 ... [--min 0.8]
Compares every non-passage stem of the given batches against (a) each other and (b) all live PE stems
($S/pestems_all.json, refreshed by pe_clash.py), using word 3-gram Jaccard (template 3-grams ignored) on the LAST line of the stem
(the instruction line is shared by many items, so only the item itself is compared).
Also flags identical option sets with similar stems between items of different batches."""
import importlib, io, contextlib, json, os, re, sys
R = os.path.dirname(os.path.abspath(__file__)); ROOT = os.path.abspath(os.path.join(R, '../../../..'))
S = os.environ['S']
args = [a for a in sys.argv[1:] if not a.startswith('--')]
mn = float(sys.argv[sys.argv.index('--min') + 1]) if '--min' in sys.argv else 0.8
if '--min' in sys.argv: args.remove(sys.argv[sys.argv.index('--min') + 1])
sys.path.insert(0, os.path.join(ROOT, 'scripts/past-papers'))


def last(s):
    return s.strip().split('\n')[-1].strip()


def grams0(s):
    w = re.findall(r'\w+', s.lower())
    return {tuple(w[i:i + 3]) for i in range(max(1, len(w) - 2))}


def grams(s):
    return {g for g in grams0(s) if DF[g] <= 15}


def jac(a, b):
    return len(a & b) / len(a | b) if a and b else 0


new = []
for n in args:
    with contextlib.redirect_stdout(io.StringIO()):
        m = importlib.import_module(f'new_pe_batch{n}')
    for k, x in enumerate(m.Q):
        if x.get('passage'): continue
        new.append((n, k, x['sec'], last(x['stem']), tuple(sorted(x['opts']))))
live = [last(r['s']) for r in json.load(open(S + '/pestems_all.json'))]
# word 3-grams used in more than 15 live stems are template wording ("which of the following words ..."): ignore them
from collections import Counter
DF = Counter(g for l in set(live) for g in grams0(l))
liveg = [(l, grams(l)) for l in live if len(l) > 25]
bad = 0
for i, (n, k, sec, l, o) in enumerate(new):
    if len(l) <= 25: continue  # very short lines (e.g. a single word) are checked by the option-set test
    g = grams(l)
    for n2, k2, sec2, l2, o2 in new[i + 1:]:
        if n2 != n and jac(g, grams(l2)) >= mn:
            print(f'CROSS b{n}#{k} ~ b{n2}#{k2}: {l[:80]} | {l2[:80]}'); bad += 1
    for l2, g2 in liveg:
        if jac(g, g2) >= mn:
            print(f'LIVE b{n}#{k}: {l[:80]} | {l2[:80]}'); bad += 1; break
# exact copies of the whole stem (catches short items such as number patterns that the 3-gram test skips)
full = {}
for n in args:
    with contextlib.redirect_stdout(io.StringIO()):
        m = importlib.import_module(f'new_pe_batch{n}')
    for k, x in enumerate(m.Q):
        key = re.sub(r'\s+', ' ', x['stem']).strip()
        if x.get('passage') is None and key in full and full[key][0] != n:
            print(f'EXACT b{n}#{k} = b{full[key][0]}#{full[key][1]}: {key[-80:]}'); bad += 1
        full.setdefault(key, (n, k))
seen = {}
for n, k, sec, l, o in new:
    if o in seen and seen[o][0] != n and jac(grams(l), grams(seen[o][2])) >= 0.5:
        print(f'SAME OPTIONS + similar stem b{n}#{k} and b{seen[o][0]}#{seen[o][1]}: {l[:60]} | {seen[o][2][:60]}'); bad += 1
    seen.setdefault(o, (n, k, l))
print('items', len(new), '| near-duplicates', bad)

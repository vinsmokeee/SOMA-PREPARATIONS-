"""PE batch checks (Claude, 30 Nov 2026).
usage: python3 scripts/me/session-tools/pe/pe_clash.py <batch number> [--words w1 w2 ...]
- refreshes live PE stems (q.sh allpe.sql -> $S/pestems_all.json)
- prints EXACT stem clashes and same-last-line clashes with live PE questions
- checks every parent=(year, prefix) resolves to >= 1 historical_official question
- prints the answer-position spread
--words: only count how often each word/phrase appears in live PE stems (for picking new items)."""
import json, os, subprocess, sys, importlib, io, contextlib
from collections import Counter
R = os.path.dirname(os.path.abspath(__file__)); ROOT = os.path.abspath(os.path.join(R, '../../../..'))
S = os.environ.get('S', '/tmp/claude-0/-home-user-SOMA-PREPARATIONS-/0bd4e93e-965e-5d59-8f92-3f48621e7a2f/scratchpad')
Q = os.path.join(ROOT, 'scripts/me/session-tools/q.sh')
def q(path):
    return json.loads(subprocess.check_output(['bash', Q, path]))
os.makedirs(S, exist_ok=True)
live = q(os.path.join(R, 'allpe.sql')); json.dump(live, open(S + '/pestems_all.json', 'w'))
if '--words' in sys.argv:
    t = '\n'.join(r['s'] for r in live)
    for w in sys.argv[sys.argv.index('--words') + 1:]:
        print(f'{t.count(w)}\t{w}')
    sys.exit()
n = sys.argv[1]
sys.path.insert(0, os.path.join(ROOT, 'scripts/past-papers'))
with contextlib.redirect_stdout(io.StringIO()):
    m = importlib.import_module(f'new_pe_batch{n}')
ls = {r['s'] for r in live}; last = {r['s'].strip().split('\n')[-1].strip() for r in live}
bad = 0
for x in m.Q:
    if x['stem'] in ls: print('EXACT', x['sec'], x['stem'][-90:].replace('\n', ' ')); bad += 1
    l = x['stem'].strip().split('\n')[-1].strip()
    if l in last and x.get('passage') is None: print('LAST', x['sec'], l[:90]); bad += 1
ps = list(dict.fromkeys(x['parent'] for x in m.Q if x.get('parent')))
sql = ' union all '.join("select %d as n, (select count(*) from public.questions where origin='historical_official' and source_year=%d and stem like '%s%%') as c" % (i, y, p.replace("'", "''")) for i, (y, p) in enumerate(ps))
open(S + f'/parents{n}.sql', 'w').write(sql)
miss = [ps[r['n']] for r in q(S + f'/parents{n}.sql') if r['c'] < 1]
print('live PE stems', len(live), '| clashes', bad, '| unresolved parents', miss)
print('answer positions', dict(sorted(Counter(x['ans'] for x in m.Q).items())))

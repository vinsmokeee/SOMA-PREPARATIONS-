"""Validate finished out/bNNN.json files, apply their corrections live, record done batches.

Optional: `process.py SHARD TOTAL` handles only the batches where the batch number
mod TOTAL equals SHARD. Shards therefore touch disjoint batches and can run at the
same time; without this, two concurrent runs would apply the same batch twice.
"""
import json, os, subprocess, sys, time

os.chdir('/tmp/mcq')
shard, total = (int(sys.argv[1]), int(sys.argv[2])) if len(sys.argv) > 2 else (0, 1)
done = set(open('done.txt').read().split()) if os.path.exists('done.txt') else set()
for f in sorted(os.listdir('out')):
    b = f[:-5]
    if b in done:
        continue
    if total > 1 and int(b[1:]) % total != shard:
        continue
    if time.time() - os.path.getmtime('out/' + f) < 120:
        print(b, 'still being written, skipped')
        continue
    try:
        out = json.load(open('out/' + f))
        inp = json.load(open('in/' + f))
    except Exception as e:
        print(b, 'BAD JSON', e)
        continue
    if set(r['id'] for r in out) != set(r['id'] for r in inp):
        print(b, 'ID MISMATCH', len(out), len(inp))
        continue
    p = subprocess.run(['python3', '/home/user/SOMA-PREPARATIONS-/scripts/me/session-tools/load_mcq_fixes.py',
                        'out/' + f, 'in/' + f], capture_output=True, text=True)
    if p.returncode:
        print(b, 'LOAD FAILED', p.stderr[-400:])
        continue
    open('done.txt', 'a').write(b + '\n')
    v = {}
    for r in out:
        v[r['verdict']] = v.get(r['verdict'], 0) + 1
    low = sum(1 for r in out if r.get('confidence') == 'low')
    print(b, inp[0]['subj'], len(out), ' '.join('%s=%d' % kv for kv in sorted(v.items())),
          'low=%d' % low, '|', p.stdout.strip())
print('done total', len(open('done.txt').read().split()) if os.path.exists('done.txt') else 0,
      'of', len(os.listdir('in')))

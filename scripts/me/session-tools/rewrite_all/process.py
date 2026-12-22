"""Validate finished out/bNNN.json files against in/, load them live, record loaded batches."""
import json, os, subprocess, sys
os.chdir('/tmp/rw')
loaded = set(open('loaded.txt').read().split()) if os.path.exists('loaded.txt') else set()
for f in sorted(os.listdir('out')):
    b = f[:-5]
    if b in loaded: continue
    import time
    if time.time() - os.path.getmtime('out/' + f) < 120: print(b, 'still being written, skipped'); continue
    try:
        out = json.load(open('out/' + f)); inp = json.load(open('in/' + f))
    except Exception as e:
        print(b, 'BAD JSON', e); continue
    if set(r['id'] for r in out) != set(r['id'] for r in inp):
        print(b, 'ID MISMATCH', len(out), len(inp)); continue
    marks = {r['id']: float(r['marks']) for r in inp}
    wpm = [len(r['model_answer'].split()) / marks[r['id']] for r in out if not r.get('length_exception')]
    subj = inp[0]['subj']
    p = subprocess.run(['python3', '/home/user/SOMA-PREPARATIONS-/scripts/me/session-tools/load_rewritten_answers.py', subj, 'out/' + f], capture_output=True, text=True)
    if p.returncode:
        print(b, 'LOAD FAILED', p.stderr[-400:]); continue
    open('loaded.txt', 'a').write(b + '\n')
    print(b, subj, len(out), 'wpm %.0f-%.0f' % (min(wpm or [0]), max(wpm or [0])), 'notes', sum(1 for r in out if r.get('note')), 'kp', sum(1 for r in out if r.get('key_points')))
print('loaded total', len(open('loaded.txt').read().split()) if os.path.exists('loaded.txt') else 0, 'of', len(os.listdir('in')))

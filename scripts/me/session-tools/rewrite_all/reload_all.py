import json, os, subprocess
os.chdir('/tmp/rw')
bad=[]
for f in sorted(os.listdir('out')):
    inp = json.load(open('in/'+f))
    p = subprocess.run(['python3','/home/user/SOMA-PREPARATIONS-/scripts/me/session-tools/load_rewritten_answers.py', inp[0]['subj'], 'out/'+f], capture_output=True, text=True)
    if p.returncode: bad.append((f, p.stderr[-200:])); print('FAIL', f)
print('done', len(os.listdir('out')), 'failures', len(bad))
for b in bad: print(b)

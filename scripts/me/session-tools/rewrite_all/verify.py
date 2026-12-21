import json, os, subprocess, sys
os.chdir('/tmp/rw')
want={}
for f in sorted(os.listdir('out')):
    for r in json.load(open('out/'+f)):
        want[r['id']]=(len(r['model_answer'].split()), f[:-5])
print('ids expected', len(want))
json.dump({k:v[0] for k,v in want.items()}, open('want.json','w'))

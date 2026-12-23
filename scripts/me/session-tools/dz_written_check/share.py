"""After a batch corrects a shared passage, give the same passage to the other questions of the group. Usage: share.py p25 [...] (after load.py).
Writes live, and updates the export so later batches and load.py see the new text."""
import json,sys,os,subprocess
def run(s):
    r=json.loads(subprocess.run(['python3','/tmp/run.py',s],capture_output=True,text=True,check=True).stdout); assert isinstance(r,list),r; return r
for w in ('published','waiting'):
    f=f'/tmp/dzw/all_{w}.json'
    if not os.path.exists(f): continue
    A=json.load(open(f)); B={r['id']:r for r in A}
    for n in sys.argv[1:]:
        O=[o for o in json.load(open(f'/tmp/dzw/out/{n}.json')) if o['id'] in B and o.get('new_stem')]; own={o['id'] for o in O}
        for o in O:
            r=B[o['id']]; old=r.get('old_stem',r['stem']); new=o['new_stem']; g=r['passage_group']
            if not g: continue
            for s in A:
                if s['passage_group']!=g or s['id'] in own or s.get('shared'): continue
                p=os.path.commonprefix([old,s['stem']]); tail=old[len(p):]
                if len(p)<400: continue
                if not new.endswith(tail): print('LOOK',s['id'],'question part also changed'); continue
                ns=new[:len(new)-len(tail)]+s['stem'][len(p):]
                if ns==s['stem']: continue
                d='$dz$'; got=run(f"update public.questions set stem={d}{ns}{d}, updated_at=now() where id='{s['id']}' and stem={d}{s['stem']}{d} returning id")
                print('shared',s['id'],'from',o['id'][:8],bool(got)); s['old_stem']=s['stem']; s['stem']=ns; s['shared']=1
    json.dump(A,open(f,'w'),ensure_ascii=False)

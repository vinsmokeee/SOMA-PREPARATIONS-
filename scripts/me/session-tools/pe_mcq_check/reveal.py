"""reveal.py pNNN : after your blind answers are saved in ans/pNNN.json, prints the key, explanation and flag notes; mismatches are marked."""
import json,sys
b=sys.argv[1]; full=json.load(open('/tmp/pemcq/in/%s.json'%b)); a={x['id']:x for x in json.load(open('/tmp/pemcq/ans/%s.json'%b))}
miss=[r['id'] for r in full if r['id'] not in a]; assert not miss,('no blind answer for',miss[:5],len(miss))
nowork=[i for i,x in a.items() if len(str(x.get('work','')).strip())<8]; assert not nowork,('work missing for',nowork[:5],len(nowork))
for i,r in enumerate(full,1):
    k=next(o['label'] for o in r['opts'] if o['correct']); m=a[r['id']].get('answer')
    print(i,r['id'],'KEY',k,'YOU',m,'' if m==k else '<<<<<< MISMATCH',r['origin'],'| FLAGGED: '+(r['flag_note'] or '') if r['flagged'] else ''); print('   X:',r['explanation'])

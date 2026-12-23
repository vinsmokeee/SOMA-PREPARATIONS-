# Compact review for answers rewritten from English: old answer (short), new answer in full, guide, flag note.
import json,sys
A={}
for n in('waiting','published'):
    x=json.load(open(f'/tmp/dzw/all_{n}.json')); x=x if isinstance(x,list) else list(x.values()); A.update({q['id']:q for q in x})
for n in sys.argv[1:]:
    for o in json.load(open(f'/tmp/dzw/out/{n}.json')):
        q=A[o['id']]
        print(f"\n## {o['id'][:8]} {o['verdict']} {o['confidence']} {q['marks']}m | Q: …{q['stem'][-170:]}")
        if o['verdict']=='ok': continue
        print('OLD:',(q['model_answer'] or '')[:220].replace('\n',' '))
        if o.get('new_answer'): print('NEW:',o['new_answer'])
        if o.get('new_key_points'): print('KP:',' / '.join(f"{k['point']} ({k['marks']})" for k in o['new_key_points']))
        if o.get('new_stem'): print('STEM CHANGED')
        print('WHY:',o['why'][:260]); print('FLAG:',o.get('flag_note'))

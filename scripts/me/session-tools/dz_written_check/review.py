"""Show a finished batch for the main session's review. Usage: review.py p07 [p08 ...]. Checks ids, marks and leftovers, then prints every change old -> new."""
import json,re,sys,difflib
NOTE=re.compile(r"claude|to confirm|\boutline -|DDC|\(new\)|Grammar of Dzongkha|བལྟ་དགོ\)",re.I)
A={r['id']:r for w in ('published','waiting') for r in (json.load(open(f'/tmp/dzw/all_{w}.json')) if __import__('os').path.exists(f'/tmp/dzw/all_{w}.json') else [])}
def cut(x): return x if len(x)<700 or FULL else x[:200]+f' <<{len(x)} letters>> '+x[-120:]
FULL='--full' in sys.argv; sys.argv=[x for x in sys.argv if x!='--full']
def diff(a,b):
    a=re.findall(r'[^་།\s]+[་།\s]*|\s+',a or ''); b=re.findall(r'[^་།\s]+[་།\s]*|\s+',b or ''); o=[]
    for t,i,j,k,l in difflib.SequenceMatcher(None,a,b,autojunk=False).get_opcodes():
        if t!='equal': o.append(f"…{''.join(a[max(0,i-3):i])}[-{cut(''.join(a[i:j]))}-]{{+{''.join(b[k:l])}+}}{''.join(a[j:j+2])}")
    return '\n   '.join(o)
for n in sys.argv[1:]:
    I=[r['id'] for r in json.load(open(f'/tmp/dzw/in/{n}.json'))]; O=json.load(open(f'/tmp/dzw/out/{n}.json'))
    print('#####',n,'in',len(I),'out',len(O),'ids ok' if [o['id'] for o in O]==I else 'IDS WRONG')
    for o in O:
        r=A[o['id']]
        final=(o.get('new_answer') or r['model_answer'] or '')
        if NOTE.search(final) or (o.get('new_stem') or r['stem']).find('(New)')>=0: print('LEFTOVER',o['id'],NOTE.findall(final)[:3])
        if o.get('new_key_points') and abs(sum(float(k['marks']) for k in o['new_key_points'])-float(r['marks']))>.01: print('MARKS WRONG',o['id'])
        if o['verdict']=='ok': continue
        print('\n--',o['id'][:8],o['verdict'],o['confidence'],r['marks'],r['type'],'FLAGGED' if r['flagged'] else '','| Q:',r['stem'].strip().split('\n')[-1][-220:]); print('  why:',o['why'],'| src:',o.get('source')); 
        if o.get('flag_note'): print('  FLAG:',o['flag_note'])
        if o.get('new_answer'): print('  ans',len(r['model_answer'] or ''),'->',len(o['new_answer']),'\n  ',diff(r['model_answer'],o['new_answer']))
        if o.get('new_stem'): print('  STEM',diff(r['stem'],o['new_stem']))
        if o.get('new_key_points'): print('  KP',diff(' / '.join(k['point'] for k in r['key_points'] or []),' / '.join(k['point'] for k in o['new_key_points'])))

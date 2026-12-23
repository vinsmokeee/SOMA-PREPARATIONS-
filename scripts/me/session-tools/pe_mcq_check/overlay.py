"""My own decisions on top of the helpers' verdicts: repeated wording, shared passages, first-pass findings. Safe to rerun."""
import json, glob, copy
R={x['id']:x for x in json.load(open('all.json'))}; F={}
for f in glob.glob('out/*.json'):
    d=json.load(open(f)); F[f]=d
V={v['id']:v for d in F.values() for v in d}
full=lambda p:next(i for i in R if i.startswith(p))
def edit(i,pairs,why,verdict=None,opts=True,stem=True):
    v,x=V[i],R[i]; s=v.get('new_stem') or x['stem']; e=v.get('new_explanation') or x['explanation'] or ''
    o=copy.deepcopy(v.get('new_options') or [{'label':y['label'],'body':y['body']} for y in x['opts']]); s0,e0,o0=s,e,copy.deepcopy(o)
    for a,b in pairs:
        if stem: s=s.replace(a,b)
        e=e.replace(a,b)
        if opts:
            for y in o: y['body']=y['body'].replace(a,b)
    ch=False
    if s!=s0: v['new_stem']=s; v['group_ok']=True; ch=True
    if e!=e0: v['new_explanation']=e; ch=True
    if o!=o0: v['new_options']=o; ch=True
    if ch:
        if verdict: v['verdict']=verdict
        elif v['verdict']=='ok': v['verdict']='stem_wrong' if s!=s0 else 'option_wrong' if o!=o0 else 'explanation_wrong'
        if why not in (v.get('note') or ''): v['note']=(why+' '+(v.get('note') or '') if verdict!='flag' else (v.get('note') or '')+' '+why).strip()
        v['confidence']=v.get('confidence') or 'high'
    return ch
n={}
def many(name,ids,pairs,why,**k): n[name]=sum(edit(i,pairs,why,**k) for i in ids)
has=lambda w:[i for i,x in R.items() if x['origin']!='historical_official' and w in x['stem']+(x['explanation'] or '')+''.join(o['body'] for o in x['opts'])]
grp=lambda g:[i for i,x in R.items() if x['passage_group']==g]
many('went',has('འགྱོ་ཡི'),[('འགྱོ་ཡི','སོང་ཡི')],"'Went' is སོང, not འགྱོ (DDC p. 1025; Grammar pp. 89, 325).")
M=[full(p) for p in('dd20615f','ffbc76a9','a0512884','c590c784')]
many('morning',M+grp('soma-b28-dzongkha'),[('ནངས་པ་','དྲོ་པ་')],"'In the morning' is དྲོ་པ; ནངས་པ means tomorrow (DDC pp. 423, 485).",opts=False)
many('4th king',grp('soma-b15-dzongkha'),[('འཇིགས་མེ་','འཇིགས་མེད་')],"The Fourth King's name corrected to འཇིགས་མེད (DDC p. 273; Grammar p. 5).",verdict='stem_wrong')
many('noon',has('ཉིམ་གུང'),[('ཉིམ་གུང','ཉིན་གུང')],"'Noon' is spelt ཉིན་གུང (DDC p. 289).")
many('cold',[full(p) for p in('230c847e','b18e9590','cd0aa8d5')],[('གྲང་ཏོག་ཏོ','ཁོད་སི་སི')],"'Cold' is ཁོད་སི་སི in the DDC dictionary (p. 75); the old word is in neither book.")
many('paro',grp('soma-b40-dzongkha-1'),[('སྤ་གྲོ','སྤ་རོ')],"Paro spelt the same way in all questions of the passage.")
many('enter',[full('aff6917b')],[(' ཛུལ',' འཛུལ')],"'Enter' is spelt འཛུལ (DDC p. 794).")
T=has('92,928'); many('thimphu',T,[('92,928','98,676')],"Thimphu Dzongkhag's 2005 census population corrected to 98,676 (National Statistics Bureau).",verdict='stem_wrong')
i=full('cccb0430'); V[i].update(verdict='key_wrong' if 0 else 'option_wrong',new_options=[{'label':'A','body':'16%'},{'label':'B','body':'49%'},{'label':'C','body':'33%'},{'label':'D','body':'41%'}],new_explanation='(138,736 − 98,676) ÷ 98,676 × 100 ≈ 40.6%, about 41%. Source: NSB, Population and Housing Census of Bhutan 2005 and 2017 (2017 total also reported by Kuensel and BBS).')
A='Forest and Nature Conservation Act of '; law="The 1995 Act was repealed by the Forest and Nature Conservation Act of Bhutan 2023 (section 4; takin is in Schedule I, red panda in Schedule II): https://faolex.fao.org/docs/pdf/BHU224230.pdf"
many('takin',grp('soma-b41-english'),[(A+'1995',A+'Bhutan 2023'),('The Constitution of 1995','The Constitution of 2008')],law,verdict='stem_wrong')
many('red panda',grp('soma-b47-english'),[('Schedule I of Bhutan’s '+A+'1995','Schedule II of the '+A+'Bhutan 2023')],law,verdict='stem_wrong')
def opt(p,l,b,note):
    i=full(p); v=V[i]; o=[{'label':y['label'],'body':y['body']} for y in R[i]['opts']]
    for y in o:
        if y['label']==l: y['body']=b
    v.update(verdict='option_wrong',new_options=o,confidence='high',note=note)
opt('2b0232df','A','are',"'as if he is' can also be correct when the claim may be true, so A was a second possible answer; changed to a clearly wrong form.")
opt('2db66905','D','5/6','Options B (2/3) and D (4/6) had the same value.')
opt('de9ffeeb','C','2 : 3','Options A (3 : 4) and C (6 : 8) had the same value.')
i=full('4709f282'); V[i].update(verdict='explanation_wrong',confidence='high',new_explanation="The Bills propose a 50% increase in Lok Sabha seats in each State. The 33% figure relates to women's reservation, not the increase in seats.",note='A question-writer remark was removed from the explanation.')
i=full('83ee511d'); V[i]['verdict']='flag'; 
if not V[i]['note'].startswith('Answer changed'): V[i]['note']='Answer changed from ཀ to ཁ; please confirm ཁ rather than ག. '+V[i]['note']
i=full('f8bc4214'); V[i]['my_answer']=None if V[i]['verdict']=='ok' else V[i]['my_answer']
for f,d in F.items(): json.dump(d,open(f,'w'),ensure_ascii=False,indent=0)
print(n)
for p,verd in (('653d7a3b','flag'),('479fda9a','stem_wrong')):
    i=full(p); V[i]['verdict']=verd
for f,d in F.items(): json.dump(d,open(f,'w'),ensure_ascii=False,indent=0)

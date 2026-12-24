import json,re,numpy as np,soundfile as sf,sys
sys.argv=['x']; exec(open('tts.py').read().split("if __name__")[0]); from script import SCENES
R=24000; GAP=.45; SC=.95
def spoken(t):
    for a,b in {"BCSE":"B C S E","RCSC":"R C S C","OMR":"O M R","Nu. 1,199":"one thousand, one hundred and ninety-nine ngultrum","Nu. 2,199":"two thousand, one hundred and ninety-nine ngultrum"}.items(): t=t.replace(a,b)
    t=re.sub(r"\bPE\b","P E",t); return re.sub(r"\bME\b","M E",t)
_ph=be.phonemize
class B:
    def phonemize(s,x,strip=True):
        p=_ph(x,strip=strip)[0]
        for a,b in {"dˈiːzˈɒŋkə":"dzˈɒŋkə","bjˌuːtənˈiːz":"bˌuːtənˈiːz"}.items(): p=p.replace(a,b)
        return [p]
be=B()
out=[np.zeros(int(R*1.2),np.float32)]; t=1.2; scenes=[]
for sid,eb,ti,pts,lines in SCENES:
    s=dict(id=sid,eyebrow=eb,title=ti,points=pts,start=t-.6,lines=[])
    for l in lines:
        a,ph=say(spoken(l),'bf_emma',.9); th=np.where(abs(a)>.01)[0]; a=a[max(0,th[0]-900):th[-1]+2400]
        s['lines'].append(dict(text=l,start=round(t,3),end=round(t+len(a)/R,3),ph=ph)); out+=[a,np.zeros(int(R*GAP),np.float32)]; t+=len(a)/R+int(R*GAP)/R
    out.append(np.zeros(int(R*SC),np.float32)); t+=int(R*SC)/R; s['end']=t-.6; scenes.append(s)
out.append(np.zeros(int(R*2),np.float32)); t+=2; scenes[-1]['end']=t; scenes[0]['start']=0
x=np.concatenate(out); x=x/abs(x).max()*.9; sf.write('voice.wav',x,R)
json.dump(dict(total=t,scenes=scenes),open('timeline.json','w'),ensure_ascii=False,indent=1)
print('total',t); [print(s['id'],round(s['start'],1),round(s['end']-s['start'],1)) for s in scenes]
print([l['ph'] for s in scenes for l in s['lines'] if 'ziː' in l['ph'] or 'uːt' in l['ph']][:6])

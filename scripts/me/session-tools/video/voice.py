"""python voice.py kokoro|pocket [voice]  -> voice.wav, timeline.json"""
import json,re,sys,numpy as np,soundfile as sf
from script import SCENES
eng=sys.argv[1] if len(sys.argv)>1 else 'kokoro'; vo=sys.argv[2] if len(sys.argv)>2 else None; R=24000
NUM={"Nu. 1,199":"eleven ninety-nine ngultrum","Nu. 2,199":"twenty-one ninety-nine","Nu. 1,999":"nineteen ninety-nine","Nu. 999":"nine ninety-nine ngultrum"}
def spoken(t):
    for a,b in {**NUM,"BCSE":"B C S E","RCSC":"R C S C","OMR":"O M R","Dzongkha":"Zong-kah","ngultrum":"nooltrum"}.items(): t=t.replace(a,b)
    t=re.sub(r"\bPE\b","P E",t); return re.sub(r"\bME\b","M E",t)
if eng=='kokoro':
    src=open('tts.py').read().split("if __name__")[0].replace("'en-gb'","'en-us'" if (vo or 'af_heart')[0]=='a' else "'en-gb'"); exec(src); _p=be.phonemize
    class B:
        def phonemize(s,x,strip=True):
            p=_p(x,strip=strip)[0]
            p=re.sub(r"d?[zʒ]?ˈ?[ɑɔɒ]ː?ŋkə","dzˈɔŋkə",p) if 'zongkha' in x else p
            return [p]
    be=B(); synth=lambda t: say(spoken(t),vo or 'af_heart',.98)[0]
else:
    # Pocket TTS: ptts/say.mjs has written one raw file per line, in script order
    import itertools; _i=itertools.count(); synth=lambda t: np.fromfile(f"ptts/{vo or 'alba'}_{next(_i):03d}.f32",dtype=np.float32)
rng=np.random.default_rng(4); out=[np.zeros(int(R*1.1),np.float32)]; t=1.1; scenes=[]
for sid,eb,ti,pts,lines in SCENES:
    s=dict(id=sid,eyebrow=eb,title=ti,points=pts,start=t-.5,lines=[])
    for l in lines:
        a=np.asarray(synth(l),np.float32); a=a/max(1e-6,abs(a).max())*.9; th=np.where(abs(a)>.012)[0]; a=a[max(0,th[0]-900):th[-1]+3600].copy(); f=600; a[-f:]*=np.linspace(1,0,f)
        s['lines'].append(dict(text=l,start=round(t,3),end=round(t+len(a)/R,3))); g=int(R*(rng.uniform(.3,.48) if not l.endswith(',') else .16)); out+=[a,np.zeros(g,np.float32)]; t+=(len(a)+g)/R
    g=int(R*.75); out.append(np.zeros(g,np.float32)); t+=g/R; s['end']=t-.5; scenes.append(s)
# The slogan (slogan.py, style 1) follows the last line; mix.py adds its sound.
q=json.load(open('slogan.json'))['1']; z=round(scenes[-1]['lines'][-1]['end']+.7,3); n=int(R*(z+q['total']-t)); out.append(np.zeros(n,np.float32)); t+=n/R; scenes[-1]['end']=t; scenes[0]['start']=0
sf.write('voice.wav',np.concatenate(out),R); json.dump(dict(total=t,scenes=scenes,slogan=dict(start=z,a=z+q['a'],b=z+q['b'],end=z+q['end'])),open('timeline.json','w'),ensure_ascii=False,indent=1)
print('total',round(t,1),[(s['id'],round(s['end']-s['start'],1)) for s in scenes])

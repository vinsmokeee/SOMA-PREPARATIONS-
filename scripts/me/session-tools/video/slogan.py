"""The slogan, announced: three styles -> slogan_1..3.wav + slogan.json (when each half is spoken).  1 deep cinema voice, 2 everyone together, 3 bright voice with a chime.
Takes come from ptts/slo.mjs ("Prepare... with Merit!" in each Pocket TTS voice)."""
import numpy as np,json,soundfile as sf
R=48000; N=int(R*6.2); rng=np.random.default_rng(3); T=np.arange(N)/R
def take(n,speed=1.0):
    "Returns the two halves, 'Prepare' and 'with Merit', trimmed; speed < 1 is slower and deeper."
    a=np.fromfile(f'ptts/sl/{n}.f32',np.float32).astype(float); a/=abs(a).max(); e=np.sqrt(np.convolve(a*a,np.ones(480)/480,'same')); on=np.where(e>.02)[0]; best=(0,0,0)
    d=np.diff(on); k=np.argmax(d); cut=(on[k],on[k+1]) if d[k]>480 else None
    if cut is None:
        i=on[0]+int((on[-1]-on[0])*.3); j=on[0]+int((on[-1]-on[0])*.65); m=i+np.argmin(e[i:j]); cut=(m,m)
    out=[]
    for x,y in((on[0]-300,cut[0]+500),(cut[1]-500,on[-1]+1500)):
        s=a[max(0,x):y].copy(); f=240; s[:f]*=np.linspace(0,1,f); s[-f:]*=np.linspace(1,0,f); m=int(len(s)*2/speed); out.append(np.interp(np.arange(m)*len(s)/m,np.arange(len(s)),s))
    return out,(cut[1]-cut[0])/24000
def put(b,x,t,g=1): i=int(t*R); x=x[:max(0,len(b)-i)]; b[i:i+len(x)]+=g*x
def reverb(x,sec,wet):
    m=int(R*sec); h=rng.normal(size=(m))*np.exp(-np.arange(m)/R*6.9/sec); h=np.convolve(h,np.ones(6)/6,'same'); h[:int(.018*R)]=0; L=N+m; y=np.fft.irfft(np.fft.rfft(x,L)*np.fft.rfft(h,L),L)[:N]; return x+wet*y*abs(x).max()/abs(y).max()
def bell(f,d,a=1): t=np.arange(int(R*d*3))/R; return a*np.minimum(1,t/.004)*sum(g*np.sin(2*np.pi*f*k*t)*np.exp(-t/(d/k**.7)) for k,g in((1,1),(2,.45),(3,.18),(4.2,.08)))
def pad(fs,a,t0,t1,t2): e=np.interp(T,[0,t0,t1,t2,6.2],[0,.0,1,.6,0]); return a*e*sum(np.sin(2*np.pi*f*T*(1+dt))/k**1.1 for f in fs for k in(1,2,3) for dt in(-.0016,.0016))/len(fs)
def boom(a): t=np.arange(int(R*1.6))/R; return a*np.sin(2*np.pi*(46*t+9*(1-np.exp(-t*9))))*np.exp(-t/.42)
def swell(t,d,a): m=int(R*d); z=rng.normal(size=m); z=np.convolve(z,np.ones(14)/14,'same'); return t-d,a*z*(np.arange(m)/m)**2.6
D,A,Fs=146.83,220.0,185.0; meta={}
for st in (1,2,3):
    v=np.zeros(N); m=np.zeros(N); t1=.9
    if st==1: names=[('michael_0_3',.85,1)]
    elif st==2: names=[('alba_0_2',1,1),('michael_0_2',1,.8),('omer_0_3',1,.7),('anna_0_1',1,.75),('liat_0_1',1,.75)]
    else: names=[('liat_0_2',.97,1)]
    H=[(take(n,s)[0],g) for n,s,g in names]; l1=np.median([len(h[0]) for h,_ in H])/R; gap=.42 if st==1 else .3; t2=t1+l1+gap; end=0
    for (h,g) in H:
        # Every voice starts each half together, and is brought to nearly the same length.
        for p,t in((0,t1),(1,t2)):
            put(v,h[p]/np.sqrt((h[p]**2).mean())*.12,t,g/len(H)**.5); end=max(end,t+len(h[p])/R)
    v=reverb(v/abs(v).max(),2.2 if st==1 else 1.5,.32 if st==1 else .22); v*=.85/abs(v).max()
    if st<3: m+=pad([D/2,A/2,D,Fs,A],.10,t1-.5,t2+.1,5)
    else: m+=pad([D,Fs*2,A],.05,t1-.4,t2,4.6)
    if st==1: put(m,boom(.5),t1); put(m,boom(.75),t2+.12)
    s,x=swell(t2+.1,.8,.22); put(m,x,s)
    # The little tune: four notes for Pre-pare with Mer-it, D A F# D, answered just after the words.
    for k,f in enumerate((587.33,880.0,739.99,1174.66)): put(m,bell(f,.75 if k==3 else .4,.16),end-.05+k*.19)
    m=reverb(m,1.8,.25); fade=np.interp(T,[0,5.2,6.2],[1,1,0]); y=(v+m)*fade; y*=.9/max(.9,abs(y).max()); sf.write(f'slogan_{st}.wav',y,R); sf.write(f'sv_{st}.wav',v,R)
    meta[st]=dict(a=t1,b=t2,end=end,total=6.2); y.astype(np.float32)[::2].tofile(f'ptts/sm_{st-1:03d}.f32')
json.dump(meta,open('slogan.json','w')); print(meta,[[ (round(len(p)/R,2)) for p in h] for h,_ in H])

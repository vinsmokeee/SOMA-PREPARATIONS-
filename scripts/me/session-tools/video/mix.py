"""Voice + soft click, typing and pencil sounds at the exact moments the cursor acts -> mix.wav"""
import json,numpy as np,soundfile as sf
R=48000; v,r=sf.read('voice.wav'); n=int(len(v)*R/r); v=np.interp(np.arange(n)*r/R,np.arange(len(v)),v); rng=np.random.default_rng(1); fx=np.zeros(n+R)
def tick(f,d,a,noise):
    t=np.arange(int(R*d*8))/R; x=np.sin(2*np.pi*f*t)*np.exp(-t/d); z=rng.normal(size=len(t)); z=np.convolve(z,np.ones(5)/5,'same')*np.exp(-t/(d*.45)); return a*(x*(1-noise)+z*noise*1.6)
def put(t,x): i=int(t*R); fx[i:i+len(x)]+=x[:max(0,len(fx)-i)]
for t,k,*d in json.load(open('events.json')):
    if k=='click': put(t-.03,tick(1500,.006,.34,.55)); put(t+.06,tick(2100,.004,.2,.55))
    elif k=='type':
        q=t
        while q<t+d[0]: put(q,tick(rng.uniform(900,1300),.004,rng.uniform(.05,.08),.7)); q+=rng.uniform(.09,.16)
    elif k=='shade':
        m=int(R*d[0]); z=rng.normal(size=m); z=np.convolve(z,np.ones(9)/9,'same')-np.convolve(z,np.ones(60)/60,'same'); s=np.abs(np.sin(np.pi*np.arange(m)/R*26/d[0]))**.6; put(t,z*s*.05*np.minimum(1,np.minimum(np.arange(m),m-np.arange(m))/2400))
s,_=sf.read('slogan_1.wav'); put(json.load(open('timeline.json'))['slogan']['start'],s*.95)
sf.write('mix.wav',np.clip(v+fx[:n],-1,1),R)

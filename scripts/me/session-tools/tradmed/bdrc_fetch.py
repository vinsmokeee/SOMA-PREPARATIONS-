#!/usr/bin/env python3
# Download a BDRC etext instance as one text file: bdrc_fetch.py IE...=name [IE...=name ...] (writes txt/<name>.txt; needs purl.bdrc.io allowed)
import re,subprocess,sys
def get(u): return subprocess.run(['curl','-sL','-m','300',u],capture_output=True,text=True).stdout
for ie,name in [a.split('=') for a in sys.argv[1:]]:
    s=get(f'https://purl.bdrc.io/resource/{ie}.ttl')
    vols=sorted(set(re.findall(r'bdr:(VE[A-Za-z0-9_]+)',s)))
    out=[]
    for v in vols:
        vs=get(f'https://purl.bdrc.io/resource/{v}.ttl')
        num=re.findall(r'volumeNumber\s+(\d+)',vs); uts=re.findall(r'bdr:(UT[A-Za-z0-9_]+)',vs)
        for ut in uts:
            t=get(f'https://purl.bdrc.io/resource/{ut}.txt')
            out.append((int(num[0]) if num else 0,ut,t))
    out.sort()
    with open(f'txt/{name}.txt','w') as f:
        for n,ut,t in out: f.write(f'\n=== volume {n} ({ut})\n'+t)
    print(name,ie,len(vols),'vols',sum(len(t) for _,_,t in out),'chars')

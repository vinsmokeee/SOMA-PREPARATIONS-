#!/usr/bin/env python3
# Fetch BDRC etext of an instance volume: bdrc_fetch_volume.py MWid=<vol|all>=name ... (writes txt/name.txt; needs purl.bdrc.io)
import re,subprocess,sys
def get(u): return subprocess.run(['curl','-sL','-m','300',u],capture_output=True,text=True).stdout
for a in sys.argv[1:]:
    mw,vol,name=a.split('=')
    s=get(f'https://purl.bdrc.io/resource/{mw}.ttl')
    ies=[x for x in re.findall(r'bdr:(IE[A-Za-z0-9_]+)',s)]
    done=False
    for ie in ies:
        t=get(f'https://purl.bdrc.io/resource/{ie}.ttl')
        for v in sorted(set(re.findall(r'bdr:(VE[A-Za-z0-9_]+)',t))):
            vs=get(f'https://purl.bdrc.io/resource/{v}.ttl')
            num=re.findall(r'volumeNumber\s+(\d+)',vs)
            if vol!='all' and (not num or num[0]!=vol): continue
            for ut in re.findall(r'bdr:(UT[A-Za-z0-9_]+)',vs):
                txt=get(f'https://purl.bdrc.io/resource/{ut}.txt')
                open(f'txt/{name}.txt','a').write(f'\n=== {mw} volume {num} ({ut})\n'+txt); done=True
        if done: break
    import os
    print(name, ies, os.path.getsize(f'txt/{name}.txt') if done else 'NOTHING')

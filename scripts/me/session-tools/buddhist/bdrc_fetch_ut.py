#!/usr/bin/env python3
# Fetch BDRC etext units directly: bdrc_fetch_ut.py name UTxxx_001_ (numbered parts) or UTid (single); retries when BDRC is busy
import subprocess,sys,time
def get(u):
    for k in range(8):
        r=subprocess.run(['curl','-sL','-m','300',u],capture_output=True,text=True).stdout
        if 'server busy' in r[:80]: time.sleep(5+5*k); continue
        return r
    return 'BUSY'
name=sys.argv[1]; out=open(f'txt/{name}.txt','w'); n=0
for base in sys.argv[2:]:
    if base.endswith('_'):
        i=1
        while True:
            t=get(f'https://purl.bdrc.io/resource/{base}{i:04d}.txt')
            if t.startswith('{"status":404') or t=='BUSY' or not t.strip(): print(base,i,t[:60]); break
            out.write(f'\n=== {base}{i:04d}\n'+t); n+=len(t); i+=1
    else:
        t=get(f'https://purl.bdrc.io/resource/{base}.txt'); print(base,t[:80]); 
        if not t.startswith('{'): out.write(f'\n=== {base}\n'+t); n+=len(t)
print(name,n)

import json,sys
T=json.load(open('timeline.json'));o=[]
for s in T['scenes']:
    if len(sys.argv)<2 or s['id'] in sys.argv[1:]:
        t=s['start']+.6
        while t<s['end']: o.append(round(t,2)); t+=1.7
print(*o)

"""Records only new or changed lines: python relines.py plan -> ptts/q0.json; say.mjs alba q0.json z0; python relines.py done"""
import re,json,os,shutil,sys
from script import SCENES
src=open('voice.py').read(); ns={'re':re}; exec(src[src.index('NUM='):src.index("if eng==")],ns)
new=[ns['spoken'](l) for s in SCENES for l in s[4]]
if sys.argv[1]=='plan':
    old=json.load(open('ptts/lines.json')); shutil.rmtree('ptts/bank',ignore_errors=True); os.makedirs('ptts/bank')
    for i in range(len(old)): shutil.copy(f'ptts/alba_{i:03d}.f32',f'ptts/bank/{i:03d}.f32')
    todo=[]
    for i,t in enumerate(new):
        if t in old: shutil.copy(f'ptts/bank/{old.index(t):03d}.f32',f'ptts/alba_{i:03d}.f32')
        else: todo.append(i)
    json.dump(todo,open('ptts/i0.json','w')); json.dump([new[i] for i in todo],open('ptts/q0.json','w')); print([new[i] for i in todo])
else:
    for k,i in enumerate(json.load(open('ptts/i0.json'))): shutil.copy(f'ptts/z0_{k:03d}.f32',f'ptts/alba_{i:03d}.f32')
    json.dump(new,open('ptts/lines.json','w'))

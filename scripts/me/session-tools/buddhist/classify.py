import json,collections,re
d=json.load(open('all.json'))
R=[('bca',r'སྤྱོད་འཇུག|བྱང་ཆུབ་སེམས་དཔའི་སྤྱོད་པ|ཞི་བ་ལྷ'),('grammar',r'སུམ་ཅུ|རྟགས་ཀྱི་འཇུག|རྟགས་འཇུག|ཕྲད|བྱེད་སྒྲ|འབྲེལ་སྒྲ|ལ་དོན|སྔོན་འཇུག|རྗེས་འཇུག|ཐོན་མི'),('kavya',r'སྙན་ངག|མེ་ལོང|རྒྱན|དཔེ་རྒྱན|ཚིགས་བཅད'),('abhi',r'མཛོད|མངོན་པ|ཁམས་བཅོ|སྐྱེ་མཆེད|ཕུང་པོ|དབྱིག་གཉེན'),('madh',r'དབུ་མ|ཀླུ་སྒྲུབ|ཟླ་བ་གྲགས|སྟོང་པ|བདེན་གཉིས|རྟེན་འབྲེལ'),('letter',r'བཤེས་སྤྲིང|བཤེས་པའི་སྤྲིང'),('sakya',r'ལེགས་བཤད|ས་སྐྱ|ས་པཎ'),('pp',r'ཤེར་ཕྱིན|མངོན་རྟོགས|ཕར་ཕྱིན'),('hist',r'ཞབས་དྲུང|པདྨ|གུ་རུ|ལོ་རྒྱུས|འབྲུག|ཆོས་འབྱུང|རྒྱལ་པོ|དྲུག་པ')]
c=collections.Counter()
for x in d:
    t=x['stem']+' '+(x['old'] or '')[:300]
    x['text']='other'
    for k,p in R:
        if re.search(p,x['stem']): x['text']=k;break
    else:
        for k,p in R:
            if re.search(p,t): x['text']=k;break
    c[x['text']]+=1
json.dump(d,open('all.json','w'),ensure_ascii=False)
print(c)
for x in d:
    if x['text']=='other': print(x['stem'][:120].replace('\n',' '))

import json,sys
S='/tmp/claude-0/-home-user/0bd4e93e-965e-5d59-8f92-3f48621e7a2f/scratchpad/na/'
D="DDC Dzongkha-English Dictionary (2013), searched with dzref.py"
G="Karma Tshering & G. van Driem, The Grammar of Dzongkha (2019), ch. 8 Numerals"
A={
('2010',31):(3,"Only option ང lists real non-verbs: རྒྱབ (back) and མདུན (front) are nouns, so the statement 'these are not verbs' is true; ཀ (འགྱོ go, གོ་ནི understand, ལོང rise), ཁ (སླབ say, ལྷག read, འབྲི write) and ག (བཀོད, བྱིན give, འབབ descend) are all verbs.","medium",[],"First word of option ང is hard to read in the scan (looks like འབྱིན་མི); answer rests on རྒྱབ / མདུན being nouns."),
('2010',32):(1,"The instrumental/agentive case (བྱེད་སྒྲ: ཀྱིས གྱིས གིས ཡིས) and the genitive (འབྲེལ་སྒྲ: ཀྱི གྱི གི ཡི) look alike; the only written difference is that the instrumental carries the suffix letter (རྗེས་འཇུག) ས and the genitive does not.","high",[],None),
('2010',33):(3,"The sentence argues that without faith no blessing arises, and backs it with the analogy that a burnt seed never sprouts: a cause-and-effect (རྒྱུ་འབྲས) argument illustrated by an example.","low",[],"Could also be read as རྒྱུ་མཚན་འདྲེན་པ (giving a reason, option ཁ); specialist should confirm which term the Dzongkha writing syllabus uses for this."),
('2010',36):(1,"'ག་ར་ཅོག་འཐདཔ' (the same/fitting for everyone) is the meaning of གཅིག་མཚུངས (equal, uniform, same). ཟུང་འབྲེལ = integration, རྒྱབ་སྐྱོར = support, འགན་དབང = authority.","medium",[D],None),
('2010',37):(2,"རྒྱབ་སྐྱུར means to abandon/give up (not རྒྱབ་སྐྱོར 'support'). Only ག uses it correctly: 'one should not abandon studying books'. The other sentences need 'support' or make no sense with 'abandon'.","high",[],None),
('2010',38):(2,"Words spelt with ra-subscript in Chöke but ya-subscript in Dzongkha: སྐྲ→སྐྱ (hair), གྲངས་ཁ→གྱངས་ཁ (number), འགྲོ→འགྱོ (go), མགྲོགས→མགྱོགས (fast). The other sets contain words that keep the ra-subscript (e.g. འབྲུ, ཁྲིམས, བཀྲག).","medium",[D],None),
('2010',39):(0,"Ordinary people call the evening meal ཕྱི་རུ་གི་ལྟོ; the honorific for the evening meal of high-ranking people is ཚོགས (DDC: ཕྱི་རུའི་ལྟོ, HON ཚོགས; ཚོགས = dinner, supper).","high",[D],None),
('2010',40):(2,"'བ' here is 'cow'. The cow owned by officials and lamas is called by the honorific གསོལ་བམོ (DDC lists cow HON གསོལ་བམོ / གསོལ་བམ).","medium",[D],"Option ག is printed like གསོལ་བསོ in the scan; read as གསོལ་བམོ."),
('2010',41):(1,"སྤུས་ཚད means quality/grade; its synonym is རྒྱུ་སྤུས (quality). གོང་ཚད = price, ཤེས་ཚད = level of knowledge.","medium",[D],"Stem word appears as སྤུས་ཚད in an unusual font."),
('2010',42):(3,"དགའ་སྐྱིད, བདེ་སྐྱིད and སྐྱིད་ཉམས all express happiness/well-being close to ཞི་བདེ (peace); བདེ་སྡུག means 'joy and sorrow / good and bad times', so it is not a synonym.","high",[D],None),
('2010',43):(0,"ངང་ལུ ('in the state of, while', e.g. joyfully) is closest to ཐོག་ལུ ('on, in the course of'); ངང་པ = goose, ང་ལུ = to me, གོང་འཕེལ = development.","low",[],"Neither ངང་ལུ nor its synonym is in the DDC dictionary; specialist please confirm."),
('2010',44):(1,"ལྡན་པའི means 'having, possessing'; the synonym is ཡོད་པའི (having). བདེན་པའི = true, གྲུབ་པའི = accomplished, དགའ་བའི = joyful.","high",[],None),
('2010',45):(0,"ན་གཞོན means young/youth (DDC); ལོ་གཞོནམ 'young in age' is the plain synonym. ན་ཚོད = age, ན་ལོན = adult/mature.","low",[D],"ལང་འཚོ (option ང, youth/prime of life) is also close in meaning; possibly two acceptable answers."),
('2010',46):(2,"སྦོ་ལོགས་ཁར means 'beside, nearby' (DDC: by, close, nearby); its opposite is ཐག་རིང་སར 'far away'.","high",[D],None),
('2010',47):(0,"ཏ་སུ་འབད (do slowly/at leisure) has the opposite མགྱོགས་སུ་འབད 'do quickly'; ཕྱིས་སུ (later), འགོར་ལས (late) and འགྲོས་ཀྱིས (step by step) are not opposites of 'slow'.","low",[],"Stem word ཏ་སུ is not in the DDC dictionary; meaning 'slowly' inferred from the options. If it means 'now/at once', the answer would be ཁ."),
('2010',48):(1,"ཡར་སེང means rise/increase. མར་ཕབ (lowering), མར་ཉམས (decline) and ཉམས་གྲིབ (deterioration) are opposites; ཡར་འཕར (increase) is a synonym, so it is not an antonym.","high",[],None),
('2011',26):(3,"The passage says that even with wealth like the treasury of Namthöse (རྣམ་ཐོས་སྲས, god of wealth), there is no happiness without peace of mind; the example of complete wealth is Namthöse's treasury.","high",[],None),
('2011',27):(2,"The passage presents GNH as unique because, unlike the pursuit of wealth, it is a way of thinking about how happiness arises for everyone.","low",[],"Reading of the four options is uncertain; ང (vision of the Fourth King) is true in fact but not the passage's stated reason. Specialist please check."),
('2011',28):(1,"The writer relies on Buddhist ideas throughout (compassion and bodhicitta, benefit of others, the five poisons, the Buddha's teaching), so judging by wording and content the writer is a Buddhist / person with a Dharma mind.","medium",[],None),
('2011',29):(2,"Para 2 says that for happiness in one's own mind, one should put the benefit of others (གཞན་དོན་བསྒྲུབ་ནི) first rather than one's own benefit.","high",[],None),
('2011',30):(1,"Desire, anger, ignorance, pride and jealousy are the five poisons (དུག་ལྔ).","high",[],None),
('2011',31):(0,"In 'Kunga wrote a letter with his hand', the doer (བྱེད་པ་པོ) of writing is Kunga; the hand (ལགཔ) is the instrument.","high",[],None),
('2011',32):(1,"The connective particle ཏེ (ལྷག་བཅས) is used after the suffix letters ན ར ལ ས (and da-drag); སྟེ follows ག ང བ མ འ or no suffix, དེ follows ད.","high",[],None),
('2011',33):(1,"Kunga is the agent of the transitive verb 'do', so he takes the agentive particle; in Dzongkha after a name ending in འ it is གིས: ཀུན་དགའ་གིས་ལཱ་མ་འབད་བས།","medium",[],None),
('2011',34):(3,"Personal pronouns (གང་ཟག་གི་མིང་ཚབ) are ང (I), ཁྱོད (you), ཁོ (he), མོ (she). ཀ are demonstratives, ཁ proper names, ག the elements.","high",[],None),
('2011',35):(1,"ཚབ་ཚབ (hurriedly), གཟབ་གཟབ (carefully), ལྷོད་ལྷོད (slowly/loosely), ཁུ་སིམ་སི (quietly) describe the manner of an action: words showing the quality of the action (adverbs).","high",[],None),
('2011',36):(2,"After the lama washes his hands (ཕྱག་བསིལ), one offers a towel; the respectful word is ཁྲུས་རས (towel; ཁྲུས is honorific for washing), not the ordinary ཨ་ཅོ་ལྟོ་ར.","low",[D],"སྐུ་རས (option ང) may also be an honorific towel term; not found in DDC. Specialist please confirm."),
('2011',37):(1,"བསྐྱལ་བཤུད་བརྒྱབ means transporting/shifting goods from one place to another.","medium",[],None),
('2011',38):(0,"The honorific of ཁ (mouth) is ཞལ, the same word as the honorific for face (DDC: ཁ mouth HON ཞལ; ཞལ = 1 face, 2 mouth).","high",[D],None),
('2011',39):(2,"Organisations, assemblies and states (kings) joining together in one body is called a union, གཅིག་ཚོགས (DDC: union).","medium",[D],"སྤྱི་ཚོགས (ང) can also mean union/society; ག chosen as the specific term."),
('2011',40):(1,"In the Dzongkha score (ཁལ) system 75 is ཁལ་ཀོ་དང་བཞི ('a quarter less than four score'); ཁལ་ཕྱེད་དང་བཞི = 70. The decimal form would be བདུན་ཅུ་དོན་ལྔ, not རེ་ལྔ.","high",[G],None),
('2011',41):(3,"ཁས་ལེན means accept/agree/admit (DDC: assent, consent, acceptance); synonym ཁ་ནང་ལེན (agree, accept). ཁག་བཟེད = guarantee, རྒྱབ་སྐྱོར = support, ཚུར་ལེན = receive.","medium",[D],None),
('2011',42):(1,"གྲོས་སྡུར means consultation/discussion; its synonym is གོ་སྡུར. བློ་གྲོས = intellect, འགྲན་སྡུར/དོ་འགྲན = competition.","medium",[],None),
('2011',43):(1,"ཡར་རྒྱས (development, progress) has the same meaning as གོང་འཕེལ (DDC: development, progress).","high",[D],None),
('2011',44):(3,"ཨ་རྟག་ར means always/constantly (DDC); the closest word is དུས་རྒྱུན (constant, continuous; དུས་རྒྱུན་དུ = always). སྐབས་སྐབས (sometimes) is its listed opposite and ནམ་ཅིག means 'some time'.","medium",[D],"ནམ་ཕྱུགས (ག, 'forever/ultimately') is close; ང chosen."),
('2011',45):(2,"The 30th (last) day of the lunar month is also called གནམ་གང (the dark/new-moon day ending the month).","medium",[],None),
('2011',46):(3,"The bold word ཕར་ཁ (the far side) is contrasted with ཚུར་ཁ (this side): the rain fell over there and reached this side.","medium",[],None),
('2011',47):(2,"ཚུལ་མཐུན means proper/in keeping with good conduct; its opposite is ཚུལ་མིན (improper). ཚུལ་ལྡན is a synonym, ཚུལ་ཁྲིམས = discipline.","high",[],None),
('2011',48):(3,"Opposites of མཁྱེན་པ (to know, honorific) are མ་ཤེསཔ (not know), མ་རིགཔ (ignorance) and རྨོངས་པ (dullness); མནོར་བ is not an opposite of knowing.","medium",[],None),
('2011',49):(2,"བཟློག་ཐབས means a way of averting/preventing; བཀག་ཐབས, སྲུང་ཐབས and སེལ་ཐབས are similar, while འབྱུང་ཐབས (way of causing to arise) is the opposite.","medium",[D],None),
('2011',50):(0,"དབུལ་ཕོངས means poverty; its opposite is ཟས་ནོར་ལྡནམ (having food and wealth). ཟས་ནོར་མེདཔ means the same as poverty; སྤྱང་ཀ/སྤྱང་པོ mean clever.","high",[],None),
}
d=json.load(open(S+'pe_dz.json'))
out=[]
for x in d:
    f=x['image_file'];y=f.split('pe-')[1][:4];n=int(f.split('dz-q')[1].split('.')[0])
    a,e,c,s,fl=A[(y,n)]
    r={"id":x['id'],"ans":a,"exp":e,"conf":c,"src":s}
    if fl: r["flaw"]=fl
    out.append(r)
json.dump(out,open(S+'out_pe_dz.json','w'),ensure_ascii=False,indent=1)
from collections import Counter
print(len(out),Counter(r['conf'] for r in out),sum(r['ans'] is None for r in out))

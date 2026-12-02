import json,sys
S='/tmp/claude-0/-home-user/0bd4e93e-965e-5d59-8f92-3f48621e7a2f/scratchpad/na/'
d=json.load(open(S+'tm_mcq_a.json'))
SEAS=[{"title":"FTM Bhutan - Seasonal Behaviour (journal PDF)","url":"https://www.ftm.edu.bt/wp-content/uploads/docs/English Journals/2017/Seasonal Behavour.pdf"},{"title":"Tibetan Medicine Education - seasonal advice","url":"https://tibetanmedicine-edu.org/tmm/tm/tibetan-medicine/seasonal-advice"}]
VES=[{"title":"Tibeto-logic: channels, veins, nerves","url":"https://tibeto-logic.blogspot.com/2017/01/channels-veins-nerves-what-sinews.html"}]
AH=[{"title":"Astanga Hrdaya (Vagbhata), Sutrasthana on surgical instruments - general knowledge","url":""}]
K=[]  # own knowledge of rGyud bzhi
# (index, ans, conf, exp, src, flaw)
A={
0:(2,"high","Bad-kan (phlegm) builds up in late winter (དགུན་སྨད), comes out in spring (དཔྱིད་ཀ) and settles in early summer; rlung builds up in late spring, bile in summer.",SEAS,None),
1:(2,"medium","Holding back urine/stool when the urge comes, or straining when there is no urge, is wrong use (ལོག་པ) of behaviour, not too little (དམན) or too much (ལྷག).",K,None),
2:(None,"low","The direction-to-spirit table for bubbles in the spirit-water test (གདོན་ཆུ) could not be confirmed; no option can be chosen with any confidence.",K,"Specialist must give the key from the urine/spirit-water chapter (rGyud phyi ma)."),
3:(1,"low","Best guess: golden-needle (གསེར་ཁབ) therapy is usually given at the crown area; ཨན་སྟོང is taken here as the crown point. Not confirmed.",K,"Point name ཨན་སྟོང not confirmed; Drungtsho to check."),
4:(1,"low","Best guess: Gyu-nying 25 (གཡུ་རྙིང་༢༥) is used for heat and blood disorders affecting the upper body. The specific remedy (ཐད་དཀར) for rising smug-po with vomiting of blood is not confirmed.",K,None),
5:(0,"low","Best guess: butter fried with flour, rock salt and brown sugar/ginger gives a reddish broth, i.e. the red broth (དམར་འདོན). Not confirmed.",K,None),
6:(0,"medium","For srog-'dzin rlung (life-sustaining wind, seat in the head/throat), medicated butter and bone soup are given and moxa is applied at three points: ཨན་སྟོང, the neck hollow (སྐེ་སྟོང) and the crown (སྤྱི་བོ).",K,None),
7:(3,"medium","The four outer places a wound may reach are flesh, bone, vessels and sinews (ཤ་རུས་རྩ་ཆུ་རྒྱུས); the inner places are the solid and hollow organs.",K,None),
8:(1,"low","Best guess among the six minor (hand) bloodletting veins; the vein for smug-po heat entering stomach and intestines is not confirmed.",K,None),
9:(0,"low","Best guess: the thin region around the diaphragm, where even a three-finger-deep wound reaches a vital organ.",K,None),
10:(2,"low","The black life channel (སྲོག་རྩ་ནག་པོ, the great pulsating vessel) carries blood with wind moving in it; taken here as the support of both wind and blood. Some texts say blood alone.",VES,"Options B and C are close; Drungtsho to check the exact Gyud-zhi wording."),
11:(None,"low","The location of the two 'horse-flesh' (རྟ་ཤ) points relative to the scapula could not be confirmed.",K,"Specialist key needed."),
12:(None,"low","The position of the stomach vessel བོང་རྨེད could not be confirmed.",K,"Specialist key needed."),
13:(None,"low","Which vessel pair branches from the lung ridge (གློ་མ་སྒང) could not be confirmed. Same question as tm2025 Q9 (picture), so the two should be keyed together.",K,"Repeat of picture question 9 (id 985f2718); key both the same."),
14:(0,"low","Best guess: the variegated diaphragm membrane (མཆིན་དྲི་ཁྲ་བོ), described as neither flesh nor skin.",K,None),
15:(0,"medium","Medicine taken just before food and immediately followed by the meal works on thur-sel rlung, i.e. diseases of the lower body (anus, colon).",K,None),
16:(1,"low","Surya (སུར་ཡ) means 'sun': bad blood and serum collect at an organ site and the wound becomes red and round like the sun. The options differ only slightly.",K,"Same question as picture Q8 (id 75d50f30); options are near-identical, check carefully."),
17:(None,"low","Exact landmark (vertebra 8 or 9, one finger or one hand-width) for the liver's attachment to the diaphragm not confirmed.",K,"Specialist key needed."),
18:(0,"low","Best guess: of the measures, a span (མཐོ) is about 12 finger-widths and a finger (མཛུབ) is far smaller, so the six-finger instrument length is taken as ཆག་གང. Not confirmed.",K,None),
19:(None,"low","Which vessel pair arises from གློ་བུ་རྟེ་མིག could not be confirmed.",K,"Specialist key needed."),
}
# pictures by question number -> (ans,conf,exp,src,flaw)
P={
1:(0,"high","Of the four sets of 101 diseases, the 'life-span' diseases (ཡོངས་གྲུབ་ཚེའི་ནད) recover if treated and may kill if not treated; karmic ones are fatal, apparent ones heal alone, spirit ones need rituals.",K,None),
2:(1,"medium","From the black life channel branch 24 great vessels that increase flesh and blood: 8 hidden ones linked inside to the organs and 16 visible ones going out to the limbs.",VES,None),
3:(1,"medium","Bad-kan (phlegm) signs include unclear mind/dullness and heavy sleep with drowsiness.",K,None),
4:(None,"low","The pulse pattern described for a person grieving the death of parents or friends could not be confirmed from the picture options.",K,"Specialist key needed (pulse chapter, rGyud phyi ma)."),
5:(3,"low","Best guess: ཀུ་ཡ is the sediment seen in a sick person's urine, like clouds in the sky. Not confirmed.",K,None),
6:(2,"low","The description (thirst and heat around midday, pains in head, shoulders and ribs) points to bile (མཁྲིས་པ). Best guess.",K,"Long text in picture, partly hard to read."),
7:(None,"low","The number of sub-types of this disease (རྒྱ་ཐབ / rgya-thab) could not be confirmed.",K,"Disease name and count need the Drungtsho."),
8:(1,"low","Surya (སུར་ཡ) means 'sun': bad blood and serum collect at an organ site and the wound becomes red and round like the sun.",K,"Repeat of text item 2321a95f; key both the same."),
9:(None,"low","Same as text item 83a47034 (lung-ridge vessels); not confirmed.",K,"Repeat of text item 83a47034."),
10:(None,"low","The measured location of the two heart vessels (རྩེ་ནག) could not be confirmed.",K,"Specialist key needed."),
11:(None,"low","Which 'glang-thabs' category this blood and bile disorder of spleen and liver falls into could not be confirmed.",K,"Specialist key needed."),
12:(None,"low","Location of the four rlung channels in this classification not confirmed.",K,"Specialist key needed."),
13:(3,"low","Best guess: for white-channel (nerve) disease reaching the head, moxa at the crown and nearby points.",K,None),
14:(1,"medium","Much coughing and drying of the cheeks/face point to serum (ཆུ་སེར) entering the lungs.",K,None),
15:(None,"low","Number of diseases listed as indications for the mild enema ('jam-rtsi) not confirmed.",K,"Specialist key needed (rGyud phyi ma, enema chapter)."),
16:(None,"low","Number of kinds of mild enema ('jam-rtsi) not confirmed.",K,"Specialist key needed."),
17:(None,"low","The enema liquid prescribed for phlegm-bile disease could not be confirmed.",K,"Specialist key needed."),
18:(3,"low","Option D is the only list that shares every ingredient with the other options (ru-rta, de-ba-da-ru, a-ru-ra, pi-pi-ling, rock salt); best guess only.",K,"Ingredient list not confirmed."),
19:(None,"low","The faults/precautions for the mild enema in this item could not be confirmed.",K,"Specialist key needed."),
20:(None,"low","Number of rlung disease types treated by mild enema not confirmed.",K,"Specialist key needed."),
21:(0,"medium","Phlegm-wind disease is cold, so the hot, warming long pepper (པི་པི་ལིང) is added to the mild enema.",K,None),
22:(None,"low","Which humour pair gives rise to this disease could not be confirmed.",K,"Specialist key needed."),
23:(None,"low","Number of rlung diseases grouped by type not confirmed.",K,"Specialist key needed."),
24:(None,"low","Number of rlung diseases grouped by location not confirmed.",K,"Specialist key needed."),
25:(None,"low","The decoction for thur-sel rlung failing (constipation) could not be confirmed among four close a-ru-ra formulas.",K,"Specialist key needed."),
26:(None,"low","The two factors that cause this disorder to spread in the body not confirmed.",K,"Specialist key needed."),
27:(0,"low","Intestinal disease types: loose (རྒྱུ་འཁྲོལ), twisting (རྒྱུ་འཁྲིལ), (རྒྱུ་འགྲིམས), blockage (རྒྱུ་འགགས) and colic (རྒྱུ་གཟེར) - five. Best guess.",K,None),
28:(0,"low","Wrong diet and behaviour disturb all humours together ('དུས་པ'), and that combined disorder falls into the intestines. Best guess.",K,None),
29:(None,"low","The ingredient list of this eight-ingredient formula could not be confirmed; options differ in one or two names.",K,"Specialist key needed."),
30:(2,"low","Haemorrhoids are usually divided into six types (rlung, bile, phlegm, blood, combined and one more). Best guess.",K,None),
}
B={
50:(3,"low","The Gyud-zhi chapter on holding back natural urges links suppressed semen to urinary obstruction and stones. Heaviness of the head, dim eyes and indigestion are also listed for suppressed sleep, so this is a best guess.",K,"Stem may mix two urge lists; check."),
51:(None,"low","Which organ the two རྩེ་ཆུང vessels belong to could not be confirmed.",K,"Specialist key needed."),
52:(2,"low","Healthy menstrual blood is red (like hare's blood or lac) and washes out without a stain; option C is the only one with 'red'.",K,"Options A and D are word-for-word identical; question likely garbled."),
53:(0,"medium","Healthy semen is white, heavy and plentiful (and sweet).",K,None),
54:(2,"low","Best guess: in the bile diet, 'chag-tshe' is taken as a soup of fresh barley, harvested less than a year earlier, pounded and boiled.",K,None),
55:(1,"medium","The external therapies (དཔྱད) are five: bloodletting, moxibustion, compresses/fomentation, medicinal bath/ointment and the surgical probe.",K,"Count depends on the list used; Drungtsho to confirm."),
56:(3,"low","བྱ་རྨྱང means stretching the body/limbs again and again without purpose, a rlung sign; some read it as yawning (option A).",K,"A and D both possible."),
57:(3,"high","The Root Tantra (རྩ་བའི་རྒྱུད) has six chapters.",K,None),
58:(0,"low","Best guess: the sage was so rough as a child that he had to be disciplined with hot iron, hence the name. Not confirmed.",K,None),
59:(1,"high","Death comes from three exhaustions: of life-span, of karma and of merit (ཚེ་ལས་བསོད་ནམས).",K,None),
60:(None,"low","Spirit-water bubble in the south: spirit type not confirmed.",K,"Specialist key needed; same chapter as item d476e2ec."),
61:(0,"low","Best guess: the 77 bloodletting vessels branch from the black life channel. Not confirmed.",K,None),
62:(None,"low","The described shape of the inner and outer openings could not be confirmed; options differ in one word.",K,"Specialist key needed."),
63:(None,"low","The instrument for simple blood-vessel bloodletting could not be confirmed.",K,"Specialist key needed."),
64:(0,"medium","Nutrient essence is drawn to the liver through the nine channels that carry the refined essence (དྭངས་མ) from the digestive tract; this keeps the body's constituents supplied.",K,None),
65:(None,"low","The number of vital points on the head among the 112 could not be confirmed.",K,"Specialist key needed."),
66:(0,"low","Dragon bone (fossil bone, འབྲུག་རུས) is used to dry serum (chu-ser) and to treat chronic fever reaching the bone. Best guess.",K,None),
67:(1,"medium","Dizziness, rib pain, wasting, weak voice and failing senses are signs of excess depletion (ཉམས་སྨད་དྲག་པ).",K,None),
68:(3,"medium","The verse saying instruments are generally six finger-widths long matches the Ashtanga Hridaya (ཡན་ལག་བརྒྱད་པ) instrument chapter.",AH,None),
69:(1,"medium","Empty fever, poison fever and infectious fever before ripening are listed as unsuitable for bloodletting.",K,None),
70:(None,"low","Which disease is bled last could not be confirmed.",K,"Specialist key needed."),
71:(None,"low","Which organ the vessel བྱིན་གཞུག belongs to could not be confirmed.",K,"Specialist key needed."),
72:(None,"low","Location of the reproductive vessel to be avoided in moxa not confirmed.",K,"Specialist key needed."),
73:(2,"medium","The first vertebra is the rlung point; moxa there treats deafness, pale tongue, stiff neck and insomnia from rlung.",K,None),
74:(2,"medium","འབའ་ཆ is the oil cake left after pressing grain/oil seeds, and བྱ་བྲ is pigeon droppings.",K,None),
75:(None,"low","The moxa point for a stiff neck that cannot turn could not be confirmed (first vertebra or occiput both possible).",K,"Specialist key needed."),
76:(2,"medium","Vertebra 19 is the semen (ཁུ་བ) point; moxa there is used for reproductive disorders such as continuous births without spacing.",K,None),
77:(None,"low","Contraindication for ointment/massage could not be confirmed.",K,"Specialist key needed."),
78:(None,"low","Point common to the 22 front moxa points and 29 finger-measured points not confirmed.",K,"Specialist key needed."),
79:(0,"medium","Suppressing sleep causes heaviness of the body and head, dim eyes and indigestion.",K,None),
80:(0,"low","Becoming more devout, broad-minded and bold, with changing conduct, are signs of god (ལྷ) spirit affliction. Best guess.",K,None),
81:(None,"low","The disease-code system (e.g. ཅཁ ༠༠) used in Bhutanese Sowa Rigpa records could not be found.",K,"Needs the national Sowa Rigpa disease code list."),
82:(2,"low","Grey/pale stools are a bad sign in jaundice where bile spreads into the vessels (མཁྲིས་པ་རྩར་རྒྱུག). Best guess.",K,None),
83:(2,"high","Unripe fruit, old butter, sedentary life and sweet, heavy food cause bad-kan (phlegm) disease, so phlegm treatment is given.",K,None),
84:(0,"medium","Alternating pain upper/lower body, red eyes, swollen dark lips, swollen gums and chest pain are signs of rkang-bam.",K,None),
85:(1,"low","Agar-20 and moxa at the heart points suggest a heart (rlung) disorder. Best guess.",K,None),
86:(0,"medium","Pain and swelling of the big toe and wrist, hard with blue lines, is gout (དྲེག་ནད).",K,None),
87:(0,"low","One-sided numbness, loss of bladder control and bent or stiff body point to white-channel (nerve) disease. Best guess.",K,None),
88:(None,"low","The moxa point for persistent nosebleed could not be confirmed.",K,"Specialist key needed."),
89:(3,"low","In general, Sowa Rigpa treatment starts with diet and behaviour; the meaning of code ཅཀ༠༣ could not be confirmed.",K,"Disease code not confirmed."),
90:(None,"low","Treatment for hair loss could not be confirmed.",K,"Specialist key needed."),
91:(3,"low","Holding bear bile or musk preparations in the mouth suggests a gum disease (རྙིལ་ནད). Best guess.",K,None),
}
import re
out=[]
for i,q in enumerate(d):
    if 'image_file' in q:
        n=int(re.search(r'mcq(\d+)',q['image_file']).group(1)); t=P[n]
    else:
        t=A.get(i) or B.get(i)
    ans,conf,exp,src,flaw=t
    o={"id":q['id'],"ans":ans,"exp":exp,"conf":conf,"src":[s for s in src if s.get('url')] or src or [{"title":"Gyud-zhi (rGyud bzhi), general knowledge; not web-confirmed","url":""}]}
    if flaw: o["flaw"]=flaw
    out.append(o)
json.dump(out,open(S+'out_tm_mcq_a.json','w'),ensure_ascii=False,indent=1)
from collections import Counter
print(len(out),Counter(o['conf'] for o in out),sum(o['ans'] is None for o in out))

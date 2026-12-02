"""Answers for BCSE 2018 Technical Paper III, Traditional Medicine (Sowa Rigpa) - the 33 items loaded by
scripts/me/load_drungtsho_questions.py (2018 run skips MCQs 5,6,7,8,9,11,13,14,15,17,18,20,21,23,24,25,26,27,29 and
short answer 4 as repeats). Written by Claude (2 Dec 2026) in its own words; ALL items to be checked by a Drungtsho.
Keys: mcq-<printed n>; saq-<printed n> (short answers have no passage group: match them by stem, see SAQ_STEM);
case items '<passage_group>-<passage_position>'.
"""
import json
from collections import Counter

OUT = '/tmp/claude-0/-home-user/0bd4e93e-965e-5d59-8f92-3f48621e7a2f/scratchpad/t3_2018c/tm_answers.json'
G1 = 'me-technical-3-tradmed2018-case1'
G2 = 'me-technical-3-tradmed2018-case2'
TXT = 'Textbook: rGyud bzhi (Four Tantras), Bshad rgyud / Man ngag rgyud / Phyi ma rgyud (Men-Tsee-Khang & FTM curriculum editions) - own knowledge, not web-confirmed'
BSJ = 'Bhutan Sorig Journal (2017) - Impact of a standard regimen of Churu 25, Kobjee 13 and Agar 15 on blood pressure (Lhuentse, Jigme Singye et al.) - https://bsj.com.bt/index.php/bsj/article/view/95'
GARUDA = 'van der Valk (2019), HIMALAYA 39(1) - Garuda 5 (khyung lnga): a ru ra, ru rta, shu dag nag po, gla rtsi, bong nga nag po - https://digitalcommons.macalester.edu/himalaya/vol39/iss1/14'
GNT = 'Faculty of Traditional Medicine (KGUMSB) journal - Golden Needle Therapy (not opened: host blocked here) - https://www.ftm.edu.bt/wp-content/uploads/docs/English%20Journals/Golden%20Needle%20Therapy.pdf'
DDC = 'DDC Dzongkha-English Dictionary (2013): ཕོཝ་གང flatulence, ཟ་ཁམས appetite, དྲི་ཆུ urine, གཞང་འབྲུམ haemorrhoids (founder\'s copy, dzref.py)'
NOCODE = 'The Bhutan Sowa Rigpa disease-code list (ནད་གཞིའི་གསང་རྟགས, e.g. ཅཀ༠༣, ངཀ༠༦) was not available; the Drungtsho must add the code.'

# printed short-answer number -> start of its stem in the 2018 SQL (to match 'saq-n' to the loaded question)
SAQ_STEM = {1: 'བཀོད་རྒྱ། འོག་གི་དཔེ་རིས་འདི་ དྲི་བ་ཨང་ ༡ གི་དོན་ལུ་ཨིན།',
            2: 'བཀོད་རྒྱ། འོག་གི་དཔེ་རིས་འདི་ དྲི་བ་ཨང་ ༢ ཀྱི་དོན་ལུ་',
            3: 'བཀོད་རྒྱ། འོག་གི་དཔེ་རིས་འདི་ དྲི་བ་ཨང་ ༣ དང་ ༤ གི་དོན་ལུ་ལག་ལེན་འཐབ་ནི་ཨིན།\nགོང་གི་དཔེ་རིས་ནང་བཀོད་དེ་ཡོད་པའི་གསང་དམིགས་'}

def kp(*pairs):
    return [dict(point=p, marks=m) for p, m in pairs]

A = [
 # ---------------- MCQs ----------------
 dict(key='mcq-1', ans=3, conf='low', src=[TXT],
      exp="Heaviness is the first quality of bad kan, which comes from the earth and water elements; a disease that is 'heavy like earth' is the bad kan disorder with the heavy and dull (ལྕི་རྟུལ) qualities. The other options are mixed disorders (blood + bad kan, brown bad kan with dropsy, bad kan with chu ser). Best guess.",
      flaw="The source line for 'ས་ལྟར་ལྕི་བའི་ནད' was not found; it may come from a chapter that names a specific mixed bad kan disease (e.g. option ཀ or ཁ). Drungtsho must confirm."),
 dict(key='mcq-2', ans=2, conf='low', src=[TXT],
      exp="Parasite/microbe (སྲིན) disorders are fed by sweet and dairy ('white') foods, so wherever the srin is located, white and sweet food is to be avoided like poison. Best guess.",
      flaw="Spoiled/rotten food (option ང) is a classic CAUSE of srin disease and could also be the intended answer. Drungtsho must confirm the verse."),
 dict(key='mcq-3', ans=1, conf='high', src=[BSJ],
      exp="The Lhuentse hospital study by Drungtsho Jigme Singye (reported in 2017) treated hypertensive patients with a standard regimen of Churu 25 (སྐྱུ་རུ་༢༥), Kobjee 13 (ཀོ་བྱི་༡༣) and Agar 15 (ཨ་གར་༡༥) and found blood pressure fell. Option ཁ.",
      flaw="Option ག prints 'ཨ་གར' twice and 'སྐྱུ་རུ་༥པ' (paper as printed)."),
 dict(key='mcq-4', ans=3, conf='high', src=[GARUDA, TXT],
      exp="Garuda 5 (ཁྱུང་ལྔ) is made of five ingredients: chebulic myrobalan (ཨ་རུ), costus (རུ་རྟ), sweet flag (ཤུ་དག་ནག་པོ), musk (གླ་རྩི) and black aconite (བོང་ང་ནག་པོ). Option ང."),
 dict(key='mcq-10', ans=2, conf='medium', src=[TXT],
      exp="In combined disorders the pulse shows both humours: rlung gives an empty (hollow, floating) pulse and bad kan a slow pulse, so the bad kan-rlung pulse is empty and slow (སྟོང་ལ་དལ་བར་འཕར). 'Empty and running' is pure rlung.",
      flaw="Drungtsho to confirm the exact wording of the combined-pulse verse."),
 dict(key='mcq-12', ans=None, conf='low', src=[TXT],
      exp="The signs (oedema and dropsy, leprosy, bile-kṣaya with yellow eyes and skin, rashes and itching, chu ser collecting in the knee and leg joints, numb legs, old wounds) are chu ser disorders of the lower body, treated by bloodletting at a leg vein. Which of the leg veins named in the options (བྱིན་གཞུག / བྱིན་ཀྱོག) or the ankle vein (ལོང་རྩ) the bloodletting chapter gives for this list could not be confirmed, so no key is set.",
      flaw="Key left empty: the bloodletting (གཏར་ཀ) chapter's vein list was not available. Drungtsho to set the key."),
 dict(key='mcq-16', ans=2, conf='medium', src=[TXT],
      exp="In urine examination a large vapour that disappears quickly shows strong (developed) heat, while a small vapour that lasts a long time shows hidden heat (ཚ་བ་གབ་པ) or chronic heat. Option ག.",
      flaw="The urinalysis verse also names chronic heat (རྙིང་ཚ) with the same sign; only hidden heat is an option here."),
 dict(key='mcq-19', ans=0, conf='low', src=[TXT],
      exp="Pain that comes when heated by fire or sun and after drinking alcohol is a heat (bile) sign, while the heavy head and poor appetite are bad kan signs, so the headache is the combined bad kan-bile headache (བད་མཁྲིས་ལྡན་པའི་མགོ་ནད). Best guess.",
      flaw="A blood headache (option ག) is also aggravated by heat and alcohol; Drungtsho to confirm."),
 dict(key='mcq-22', ans=1, conf='medium', src=[TXT],
      exp="The ear is the sense organ of the kidneys; ringing in the ears ('ur 'ur) and deafness, with a dragging low-back pain whose place is not clear (moving pain), are rlung signs, so the kidney disease is kidney rlung (མཁལ་རླུང)."),
 dict(key='mcq-28', ans=1, conf='low', src=[TXT],
      exp="Sour taste in the mouth, raised body heat with sweating, very little sleep at night, yellow stool and harm from hot foods (meat, alcohol, old butter, molasses) are signs of hot bile disease (མཁྲིས་པ་ཚ་བའི་ནད). Best guess.",
      flaw="'མཁྲིས་པ་ཁ་ལུད་པ' (bile overflowing) also has a sour/bitter taste in the mouth; Drungtsho to confirm which sign list the paper used."),
 dict(key='mcq-30', ans=2, conf='medium', src=[TXT],
      exp="The second set of signs (discomfort and heaviness of the stomach, heartburn, vomiting watery fluid, weak digestion) shows bad kan that has fallen into the stomach (ཕོ་བར་ལྷུང་བ)."),
 # ---------------- short answers (5 marks each after re-marking) ----------------
 dict(key='saq-1', conf='low', src=[TXT],
      model=("Best attempt (not confirmed): the chest triangle (བྱང་ཁོག་གི་ཡུལ་ཐིག) is drawn from the suprasternal hollow (ཨན་སྟོང) down to the line between the nipples, and the steps on it mark the front points that correspond to the back points of the chest organs. Read from the apex: (1) mother lung (གློ་བ་མ), (2) child lung (གློ་བུ), (3) life channel (སྲོག་རྩ), (4) heart (སྙིང), (5) diaphragm (མཆིན་དྲི)."),
      kp=kp(('point 1 named', 1), ('point 2 named', 1), ('point 3 named', 1), ('point 4 named', 1), ('point 5 named', 1)),
      flaw="The question asks for 'the names of the heart (སྙིང) points 1-5' on the chest triangle; the names in the text were not available. Drungtsho must replace this list."),
 dict(key='saq-2', conf='low', src=[TXT],
      model=("The back points (gsang dmigs) counted from the first thoracic vertebra: (4) mother lung point (གློ་མ) - moxa helps lung rlung and bad kan disorders, cough with phlegm and chest pain; (5) child lung point (གློ་བུ) - lung disorders, breathlessness, phlegm in the lungs; (6) life-channel point (སྲོག་རྩ) - life-channel rlung: anxiety, unstable mind, insomnia, madness, trembling; (7) heart point (སྙིང) - heart rlung: palpitation, sighing, fainting, chest pain, poor memory; (8) diaphragm point (མཆིན་དྲི) - rlung or bad kan in the diaphragm and upper liver: pain under the ribs and in the back, hiccups, poor digestion."),
      kp=kp(('4th vertebra: mother-lung point + lung disorders', 1), ('5th: child-lung point + lung disorders', 1), ('6th: life-channel point + mind / life-channel rlung', 1),
            ('7th: heart point + heart rlung (palpitation, insomnia)', 1), ('8th: diaphragm point + diaphragm / upper liver disorders', 1)),
      flaw="Printed for 10 marks (2 x 5), re-marked to 5. Numbering on the figure starts at the vertebra at shoulder level; Drungtsho to confirm the point names and uses."),
 dict(key='saq-3', conf='low', src=[TXT, GNT],
      model=("On the figure of the top of the head: (1) the front junction of the skull bones at the crown (anterior fontanelle region, ཚངས་བུག / སྤྱི་གཙུག); (2) the middle point on the midline (crown); (3) the back junction above the occipital bone (ཉག་པའི་རུས་པ). Golden-needle (གསེར་ཁབ) treatment at these points helps rlung disorders of the head and mind: headache and dizziness, epilepsy and fainting, madness and depression, insomnia, poor memory, and chronic head colds/sinus problems."),
      kp=kp(('point 1 identified', 1), ('point 2 identified', 1), ('point 3 identified', 1), ('diseases: head rlung - headache, dizziness, insomnia', 1), ('diseases: epilepsy, mental disorders, memory', 1)),
      flaw="Printed for 3 marks, re-marked to 5. The three points share the figure with short answer 4 ('the three འདུས་སོ', a repeat): they are probably the three skull junctions (འདུས་སོ་གསུམ) - this may also settle the live short-answer key, which was written as a guess. Drungtsho to confirm names."),
 # ---------------- Case I: liver disease (13 questions, 50) ----------------
 dict(key=f'{G1}-1', conf='low', src=[TXT],
      model="Yes, it is liver disease: pain and swelling under the right ribs over the liver with a dragging feeling, pain after meals, right side heavy, red eyes, yellow palms and soles, swollen eyelids, purplish face and wasting. Code: " + NOCODE,
      kp=kp(('agrees it is liver disease', 1), ('reasons from the case signs', 1), ('correct disease code', 1)),
      flaw=NOCODE),
 dict(key=f'{G1}-2', conf='low', src=[TXT],
      model="Liver medicines (any four): Gurgum 13 (གུར་གུམ་༡༣), Gurgum 8 (གུར་གུམ་༨), Tikta 8 (ཏིག་ཏ་༨), Tsandan 8 (ཙན་དན་༨) for blood and liver heat, Rinchen Mangjor (རིན་ཆེན་མང་སྦྱོར).",
      kp=kp(('medicine 1', 1), ('medicine 2', 1), ('medicine 3', 1), ('medicine 4', 1)),
      flaw="Formula names written from memory; the Bhutan formulary list was not checked."),
 dict(key=f'{G1}-3', conf='medium', src=[TXT],
      model=("The eye is the sense organ (སྒོ) of the liver, so liver disorders show in the eyes. The liver is the seat of blood: when liver and blood heat increase, the heat rises to the eyes and the conjunctiva turns red. Bile, which is linked with the liver and gall bladder, spreads into the blood channels when the liver is diseased, so the whites of the eyes (and skin, palms and soles) turn yellow."),
      kp=kp(('eye = sense organ of the liver', 1), ('liver = seat of blood', 1), ('blood/liver heat rises: red eyes', 1), ('bile spreads into channels', 1), ('yellow eyes / skin', 1))),
 dict(key=f'{G1}-4', conf='low', src=[TXT],
      model="Pulse: at the liver position (patient's right wrist, middle finger) the pulse is full, tight/hard and fast (heat in the liver). Tongue: red and dry with a yellowish coating (blood and bile heat).",
      kp=kp(('pulse described', 1), ('tongue described', 1))),
 dict(key=f'{G1}-5', conf='low', src=[TXT],
      model="He is 45: an adult in the middle period of life (16 to 70), the age when bile (མཁྲིས་པ) predominates; the nature of his disease is hot (a heat disorder of the liver).",
      kp=kp(('adult / middle age (bile period)', 1), ('nature: hot disorder', 1)),
      flaw="'ན་ཚོད་དང་རང་བཞིན' may instead ask for his body constitution (rlung/mkhris/bad kan type); Drungtsho to confirm."),
 dict(key=f'{G1}-6', conf='low', src=[TXT],
      model="For a cold, moist liver disorder, moxa is given on the 9th vertebra (liver point, མཆིན་པའི་གསང་དམིགས) and the 8th vertebra (diaphragm point, མཆིན་དྲི).",
      kp=kp(('9th vertebra - liver point', 2), ('8th vertebra - diaphragm point (or 10th, gall bladder)', 2)),
      flaw="'རླན་གྲངས' read as moist/cold (རླན་གྲང). Point pair not confirmed."),
 dict(key=f'{G1}-7', conf='medium', src=[TXT],
      model=("Helpful: cool, light and easily digested food - rice and barley porridge, fresh vegetables (dandelion, bitter greens), fresh (not old) butter, goat and beef soup in small amounts, boiled cooled water, regular small meals; rest in cool shade. Harmful: alcohol (most important), hot and spicy food, sour, salty and oily food, old butter, molasses, mutton and fatty meat, stale and fried food; staying in the sun or near fire, heavy work, anger and late nights."),
      kp=kp(('helpful: cool, light food (grains, porridge)', 1), ('helpful: bitter/fresh vegetables, fresh butter, boiled cooled water', 1), ('helpful behaviour: rest, shade, regular meals', 1),
            ('harmful: alcohol', 1), ('harmful: hot, sour, oily food, old butter, molasses, fatty meat', 1), ('harmful behaviour: sun/fire, anger, heavy work', 1))),
 dict(key=f'{G1}-8', conf='high', src=[TXT],
      model="The liver is one of the five solid (vital) organs (དོན་ལྔ: heart, lungs, liver, spleen, kidneys). The hollow organ paired with it is the gall bladder (མཁྲིས་པ).",
      kp=kp(('liver belongs to the solid organs (don)', 3), ('paired hollow organ: gall bladder', 3))),
 dict(key=f'{G1}-9', conf='low', src=[TXT],
      model="In the text the liver lies below the lungs and the diaphragm, on the right side of the body under the lower ribs, at the level of the 9th vertebra, and its lower edge reaches the right side of the stomach.",
      kp=kp(('below the lungs / diaphragm', 1), ('right side under the ribs', 1), ('level of the 9th vertebra', 1), ('relation to stomach / lower edge', 1)),
      flaw="The exact wording 'as in the text' (གཞུང་བཞིན) was not available."),
 dict(key=f'{G1}-10', conf='medium', src=[TXT],
      model="It is a hot disease: the pain gets worse with fire and sun, he is very thirsty, his eyes are red and he coughs up blood - signs of liver (blood and bile) heat.",
      kp=kp(('hot disease', 2), ('reason from the signs', 1))),
 dict(key=f'{G1}-11', conf='low', src=[TXT],
      model="Any five liver diseases, e.g. liver fever (མཆིན་ཚད), excess blood in the liver (མཆིན་པར་ཁྲག་རྒྱས་པ), weakened liver (མཆིན་ཉམས), liver tumour (མཆིན་སྐྲན), rlung in the liver (མཆིན་རླུང), bad kan in the liver (མཆིན་པའི་བད་ཀན), liver swelling/enlargement.",
      kp=kp(('disease 1', 1), ('disease 2', 1), ('disease 3', 1), ('disease 4', 1), ('disease 5', 1)),
      flaw="The text's list of 18 liver diseases was not available; names are best attempts."),
 dict(key=f'{G1}-12', conf='low', src=[TXT],
      model="Bloodletting points for liver disease: the liver vein of the right arm (མཆིན་རྩ, inner elbow), the short vein (རུ་ཐུང) of the right forearm, and the vein between the ring and little fingers of the right hand.",
      kp=kp(('point 1', 1), ('point 2', 1), ('point 3', 1)),
      flaw="Wording 'གཏར་དམིགས་གཉིས་ཀྱི་མིང་ ༣' is unclear (two points or three names). Points not confirmed."),
 dict(key=f'{G1}-13', conf='medium', src=[TXT],
      model="Main causes: tastes - too much hot/pungent, sour and salty food, oily and heavy food, alcohol, old butter and meat; behaviour - anger, heavy work or exercise beyond strength, staying in strong sun or near fire, sleeping in the day; these raise blood and bile heat in the liver.",
      kp=kp(('tastes: pungent, sour, salty', 1), ('food/drink: alcohol, oily, meat', 1), ('behaviour: anger, heavy work, sun/fire, day sleep', 1))),
 # ---------------- Case II: haemorrhoids with weak digestive heat (6 questions, 50) ----------------
 dict(key=f'{G2}-1', conf='medium', src=[TXT, DDC],
      model=("རླུང་འཁྱིམ་པ། ཕོཝ་ནང་ རླུང་འཁྱིལ་ཏེ་ ཕོཝ་གང་ནི་དང་ ཕོཝ་ནང་ལས་སྒྲ་འཐོན་ནི། "
             "ཡི་ག་འཆུས་པ། ཟ་ཁམས་མེདཔ་ ཁ་ཟས་ཟ་དགོ་མ་མནོ་བ། "
             "དྲི་ཆུ། ཆུ་ (གསང་ཆབ)། "
             "སྲི་བ། ཆུ་བཏང་ནི་ལུ་ དཀའ་ངལ་ཡོདཔ་ ཆུ་བཀག་སྟེ་ ཉུངམ་སྦེ་འཐོན་ནི།"),
      kp=kp(('རླུང་འཁྱིམ་པ: wind trapped in the abdomen, bloating and rumbling', 1), ('ཡི་ག་འཆུས་པ: loss of appetite', 1),
            ('དྲི་ཆུ: urine', 1), ('སྲི་བ: urine held back, difficult and scanty urination', 1)),
      flaw="Dzongkha model answer: a Dzongkha reader should check it. 'འཁྱིམ' is not in the DDC dictionary; read as 'འཁྱིལ' (coiled, trapped)."),
 dict(key=f'{G2}-2', conf='medium', src=[TXT],
      model=("Digestive heat (མེ་དྲོད) is the root of health: it digests food and separates nutrient essence from waste; the essence then builds the seven body constituents in turn, so heat gives strength, good complexion, clear senses and long life. When the heat is weak, food is not digested (ma zhu), cold bad kan grows and almost all diseases start - as in Am Sangay, whose weak heat followed the reversed downward rlung."),
      kp=kp(('digests food, separates nutrient and waste', 1), ('builds the seven body constituents: strength, complexion, long life', 1), ('weak heat = root of indigestion and most diseases', 1))),
 dict(key=f'{G2}-3', conf='medium', src=[TXT],
      model="Ways: warm, light, freshly cooked food in small regular meals; boiled warm water; warming tastes and spices (ginger, black and long pepper, pomegranate - e.g. Se'bru 5); moxa on the stomach point (12th vertebra) and below the navel; keep warm and take light exercise. Benefit: food is digested, appetite and strength return, rlung and cold bad kan settle.",
      kp=kp(('methods (diet, spices/medicine, moxa, warmth)', 1), ('benefits (digestion, appetite, strength)', 1))),
 dict(key=f'{G2}-4', conf='medium', src=[TXT],
      model="It is a cold disorder (weak digestive heat, downward rlung reversed). Advice: warm, light, soft and well-cooked food, mutton and old grains, warm soups, boiled warm water, some sesame oil or ghee to keep stools soft; avoid cold, raw, stale and heavy food, curd, cold water, dry and hard food, too much chilli; do not hold back stool or wind, avoid long sitting on cold, damp seats.",
      kp=kp(('cold disease', 1), ('diet and behaviour advice', 1))),
 dict(key=f'{G2}-5', conf='low', src=[TXT],
      model="(1) × - it is not a life-span (ཡོངས་གྲུབ་ཚེའི) disease; (2) × - in a cold disorder the pulse is weak, sunken and slow, not strong; (3) √ - weak digestive heat is the cause of indigestion; (4) √ - three agents give the digestive heat (fire-accompanying rlung, digestive bile, decomposing bad kan); (5) √ - the rlung that separates nutrient from waste is the fire-accompanying rlung (མེ་མཉམ); (6) × - the bitter taste cools; heat is restored by sour, salty and pungent tastes.",
      kp=kp(('(1) ×', 1), ('(2) ×', 1), ('(3) √', 1), ('(4) √', 1), ('(5) √', 1), ('(6) ×', 1)),
      flaw="Statement (4) 'there are three digestive heats' depends on the class teaching; Drungtsho to confirm (4) and (1)."),
 dict(key=f'{G2}-6', conf='low', src=[TXT],
      model=("Filled form (example): Patient: Am Sangay, female (མོ), 54 years, date 27/10/2018; address Yusgyenekha (as given); CID as printed; register no. 0001; referred from / to: none. "
             "Signs and examination: large piles blocking the anus for 3 years; reversed downward-clearing rlung (ཐུར་སེལ); weak digestive heat, loss of appetite, bloating, painful limbs and joints, wasting, much saliva; small hard and loose stools; difficult urination and genital pain; pulse weak and slow; tongue pale. "
             "Diagnosis: haemorrhoids (གཞང་འབྲུམ) with reversed thur-sel rlung and weak digestive heat; code: Drungtsho to add. "
             "Medicine for 14 days: (1) morning - a boiled decoction (e.g. Se'bru 4 decoction / Thangchen) 14 doses, boil and drink warm; noon - a digestive-heat medicine (e.g. Se'bru 5) 14 doses; evening - a rlung/downward-rlung medicine for the piles (e.g. Shiched 6 or Agar 15) 14 doses; (2) ointment for the aching joints (e.g. a medicated rlung ointment) one pack; (3) refer for golden-needle (གསེར་ཁབ) therapy at the crown for the dizziness. "
             "Write dose, number of doses and how to take each one clearly, then sign with name and designation."),
      kp=kp(('patient details complete (name, sex, age, date, address, register no.)', 4), ('signs and examination summarised', 6), ('diagnosis named', 3), ('disease code', 2),
            ('morning decoction: name, dose, 14 days, how to boil', 5), ('noon and evening medicines with dose for 14 days', 6), ('ointment for the joints', 2),
            ('golden-needle referral for dizziness', 2), ('referral box (none) filled correctly', 1), ('signature and designation', 2)),
      flaw="Medicine choices are examples; the expected Bhutan formulary names and the disease code must be set by the Drungtsho. The form is the attached NTMH prescription form."),
]

order = ['key', 'ans', 'exp', 'model', 'kp', 'conf', 'src', 'flaw']
out = [{k: a[k] for k in order if k in a} for a in A]
json.dump(out, open(OUT, 'w'), ensure_ascii=False, indent=1)

marks = {'saq-1': 5, 'saq-2': 5, 'saq-3': 5}
marks.update({f'{G1}-{i}': m for i, m in enumerate([3, 4, 5, 2, 2, 4, 6, 6, 4, 3, 5, 3, 3], 1)})
marks.update({f'{G2}-{i}': m for i, m in enumerate([4, 3, 2, 2, 6, 33], 1)})
for a in out:
    if 'kp' in a:
        assert sum(p['marks'] for p in a['kp']) == marks[a['key']], (a['key'], marks[a['key']])
assert len(out) == 33 and {a['key'] for a in out if 'kp' in a} == set(marks)
print(len(out), Counter(a['conf'] for a in out), 'null keys:', [a['key'] for a in out if 'ans' in a and a['ans'] is None])

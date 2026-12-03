"""Answers for BCSE 2013 Technical Paper III, Traditional Medicine (Sowa Rigpa) - the 35 items loaded as pictures by
scripts/me/load_tradmed_images_year.py (2013 run: ... TradMed.pdf 2013 tm.sql 3,7,19,21,22,27,28,30 saq3 - those 8 MCQs and
short answer 3 repeat live 2015 picture items and are not loaded again).
Written by Claude (3 Dec 2026) in its own words; ALL items to be checked by a Drungtsho.
Keys: mcq-<printed n>; saq-<printed n>; case items '<passage_group>-<passage_position>'. 'stem_start' = first 40 chars of the
stem in tm.sql. Option index: 0 = ཀ, 1 = ཁ, 2 = ག, 3 = ང.
Reading: the PDF text layer is only partly Unicode, so every question was read from the page images (150-220 dpi).
Web: searches on the first Menjong medicine (1988), Agar 15 potency, a Bhutanese diabetes formula, the Lingzhi herb site and
the nose-disease list found nothing that settles the keys (the FTM formulary and PMC pages could not be opened from this
session), so the keys below rest on rGyud bzhi knowledge and the case readings; confidence is set honestly.
Dzongkha checked in the DDC dictionary (dzref.py): ཁྲག་རླུང = blood pressure (p. 82), སྣ་ཁྲག = nosebleed (p. 516),
གླ་རྩི = musk (p. 128), རྡོ་རྗེ་ཕ་ལམ = diamond (p. 461), སྐྱུ་རུ = gooseberry (p. 41), སྒོག་པ = onion/garlic (p. 188).
Sowa Rigpa terms not in the pocket dictionary are quoted as printed.
"""
import json
import re
from collections import Counter

S = '/tmp/claude-0/-home-user/0bd4e93e-965e-5d59-8f92-3f48621e7a2f/scratchpad/t3_2013c'
OUT = f'{S}/tm_answers.json'
G1 = 'me-technical-3-tradmed2013-case1'
G2 = 'me-technical-3-tradmed2013-case2'
TXT = 'Textbook: rGyud bzhi (Four Tantras), Root / Explanatory / Instructional / Last Tantra (Men-Tsee-Khang & FTM curriculum editions) - own knowledge, not web-confirmed'
P1 = 'The Case I reading printed in the 2013 paper (a 53-year-old patient with long-standing nose and head disease, treated with medicine, golden needle, moxa and the nasal cleansing of the five actions), read from the page images'
P2 = 'The Case II reading printed in the 2013 paper (khrag rlung - high blood pressure: classification, causes, signs, medicine, therapies, diet and conduct), read from the page images'
PQ = 'The question as printed in the 2013 paper (page image)'
DDC = "DDC Dzongkha-English Dictionary (2013), founder's copy via dzref.py"


def kp(*pairs):
    return [dict(point=p, marks=m) for p, m in pairs]


NOKEY = "Key left empty: Claude could not reason to an answer from the rGyud bzhi or the web. Drungtsho to set it."
A = [
    # ---------------- MCQs (1 mark) - 3, 7, 19, 21, 22, 27, 28, 30 are repeats, not loaded ----------------
    dict(key='mcq-1', ans=2, conf='medium', src=[PQ, TXT],
         exp="In the 8th century, under King Trisong Detsen, the Chinese medical text translated by the Chinese master Hashang Mahayana and the translator Vairocana is the 'Moon King' of medical treatment (སྨན་དཔྱད་ཟླ་བའི་རྒྱལ་པོ). Option ག."),
    dict(key='mcq-2', ans=None, conf='low', src=[PQ],
         exp="The stem asks which medicine was the first one compounded, with a consecration ceremony, by the Bhutanese indigenous medicine unit (28th of the 8th month 1988 / 1st of the 5th Bhutanese month). Options: zla shel, zhi ma la(?), Agar 35, Samphel Norbu. A web search on Menjong Sorig history (dispensary 1968, Kawangjangsa 1978, NITM 1988) did not name the first medicine.",
         flaw=NOKEY),
    dict(key='mcq-4', ans=2, conf='low', src=[PQ, TXT],
         exp="The verse lists signs that end in 'if these appear, he dies' (no smell of a snuffed lamp, the crown oily after washing, no light seen when the eyes are pressed, no steam from the head after bathing, and so on). These are the certain signs of death (ངེས་པའི་ལྟས), not the distant/near or uncertain ones. Best guess ག.",
         flaw="The Explanatory Tantra chapter on signs of death groups the signs as distant, near, certain and uncertain; the Drungtsho should confirm which group this verse belongs to."),
    dict(key='mcq-5', ans=None, conf='low', src=[PQ],
         exp="The stem asks how many diseases are counted in one group of the classification of diseases (options 46, 47, 48, 49). The group name could not be read with certainty and the count could not be confirmed.",
         flaw=NOKEY),
    dict(key='mcq-6', ans=None, conf='low', src=[PQ],
         exp="The stem asks the total number of women's diseases in the detailed teaching on women's diseases (options 38, 39, 40, 50). Not confirmed.",
         flaw=NOKEY),
    dict(key='mcq-8', ans=1, conf='high', src=[PQ, TXT],
         exp="The Explanatory Tantra teaches ten times for taking medicine (སྨན་བཟའ་དུས་བཅུ: on an empty stomach, before, during and after meals, between mouthfuls, with every mouthful, frequently, at night, and so on). Option ཁ (10)."),
    dict(key='mcq-9', ans=1, conf='low', src=[PQ, TXT],
         exp="Pomegranate (སེ་འབྲུ) compounds are warming: they raise the digestive heat of the stomach, help undigested food, and cure cold kidney and lower-body disorders and cold bad kan. Option ཁ describes this; ཀ and ང add liver/tumour and blood indications that belong to other compounds. Best guess ཁ.",
         flaw="The exact indications of 'se 'bru kun phan bde byed' could not be confirmed; Drungtsho to check the formulary."),
    dict(key='mcq-10', ans=None, conf='low', src=[PQ],
         exp="The stem asks how many subtypes a named women's disease has (options 5, 6, 9, 11). The disease name could not be read with certainty and the count is not known to Claude.",
         flaw=NOKEY),
    dict(key='mcq-11', ans=3, conf='medium', src=[PQ, TXT, DDC],
         exp="Diamond (རྡོ་རྗེ་ཕ་ལམ, DDC p. 461) is 'vajra' in Sanskrit; the option beginning with བཛྲ is its other name. Option ང. (Indranila in ཁ is sapphire.)",
         flaw="The spelling of the Sanskrit name in option ང should be checked on the paper."),
    dict(key='mcq-12', ans=0, conf='low', src=[PQ, TXT],
         exp="Influenza, including H1N1, is treated in Sowa Rigpa as the contagious 'cham pa' (cold/flu, often called cham rims). Option ཀ. Best guess - some teachers class it under contagious fevers (གཉན་རིམས).",
         flaw="Drungtsho to confirm the name the Bhutanese curriculum uses for H1N1 influenza."),
    dict(key='mcq-13', ans=3, conf='low', src=[PQ, TXT],
         exp="Agar 15 is used for rlung mixed with heat (heart and life-channel wind with fever); it combines warm ingredients (eaglewood, nutmeg) with cool ones (bamboo pith, saffron, bezoar), so its potency is balanced (བསིལ་དྲོད་སྙོམས་པ). Best guess ང.",
         flaw="The potency of Agar 15 could not be confirmed (a web search found only Agar 20 listed as 'neutral' in the FTM formulary)."),
    dict(key='mcq-14', ans=2, conf='low', src=[PQ, 'Web: search summary of the FTM Formulary, ftm.edu.bt (Agar-15 listed as a 500 mg unit)'],
         exp="Bhutanese Sowa Rigpa pills and capsules are made to a standard of 500 mg each (the FTM formulary lists Agar-15 as 500 mg). Option ག.",
         flaw="Confirm the standard pill weight in the Menjong Sorig quality standard."),
    dict(key='mcq-15', ans=None, conf='low', src=[PQ],
         exp="The stem asks how many ingredients a red medicine compound (name read as 'ཀཀྐོ་ལ? སྨན་དམར', uncertain) contains (options 7, 9, 5, 6). Not determined.",
         flaw=NOKEY),
    dict(key='mcq-16', ans=None, conf='low', src=[PQ],
         exp="The stem asks the main ingredient of the 'bdud rtsi gsum sbyor' compound (options ma nu, se 'bru, cong zhi, 'jib rtsi(?)). Not determined.",
         flaw=NOKEY),
    dict(key='mcq-17', ans=2, conf='low', src=[PQ, TXT, DDC],
         exp="For the urinary disease གཅིན་སྙི (frequent, sweet urine - diabetes-like), the main medicines are those built on emblic (སྐྱུ་རུ, gooseberry) and turmeric, with the kidney/urine compound sug smel 19 and Aru 10. Option ག (skyu ru 5, sug smel 19, a ru 10). Best guess.",
         flaw="The hospital's standard regimen for གཅིན་སྙི could not be confirmed; Drungtsho to check."),
    dict(key='mcq-18', ans=1, conf='low', src=[PQ, TXT],
         exp="The decoction is built on costus (རུ་རྟ), which is warm and dry; a two-ingredient costus decoction is moderately warm (དྲོད་འབྲིང). Best guess ཁ.",
         flaw="The first word of the decoction name could not be read with certainty; Drungtsho to confirm the potency."),
    dict(key='mcq-20', ans=2, conf='low', src=[PQ, TXT],
         exp="Bile is strongest at midday and midnight; hot blood-bile diseases are treated with cooling medicine given at those times (ཉིན་དགུང་དང་མཚན་དགུང). Best guess ག.",
         flaw="The rule on the timing of medicine for hot diseases should be confirmed in the Explanatory Tantra."),
    dict(key='mcq-23', ans=1, conf='low', src=[PQ, TXT],
         exp="The lung's 'secret' points on the chest are paired (the lungs are left and right): measured up from the black-white junction of the sternum and then out to the right and left, giving two points. Option ཁ. Best guess.",
         flaw="The exact measurements of the lung point must be checked by the Drungtsho."),
    dict(key='mcq-24', ans=1, conf='medium', src=[PQ, TXT],
         exp="Weak stomach heat, brown bad kan (བད་ཀན་སྨུག་པོ) with vomiting of blood, chronic diarrhoea from intestinal disease, tumours and indigestion are the indications of Cong zhi 6 (ཅོང་ཞི་དྲུག་པ). Option ཁ."),
    dict(key='mcq-25', ans=2, conf='low', src=[PQ, TXT],
         exp="The quoted Instructional Tantra signs - a lump in the place of bile (the gall bladder region), yellow eyes and skin, yellow urine, pain after food - point to a bile tumour (option ག, as printed 'སྐྱོད?/སྔོད་ མཁྲིས་སྐྲན'). Best guess.",
         flaw="The first syllable of option ག is unclear on the paper; liver blood tumour (ང) is the other candidate."),
    dict(key='mcq-26', ans=1, conf='medium', src=[PQ, TXT],
         exp="Thirst, heavy body, eating much but staying thin, much urine that is sweet and attracts insects, and the other signs quoted are the signs of the urinary sugar disease གཅིན་སྙི (diabetes-like). Option ཁ."),
    dict(key='mcq-29', ans=2, conf='low', src=[PQ, 'Web: thebhutanese.bt / ICIMOD blog - Lingzhi has been the main collection area for high-altitude medicinal plants since 1967'],
         exp="Zhabdrung Ngawang Namgyal entered Bhutan through the northern Lingzhi route in 1616 and blessed and named many sites there; he is also counted as the founder of written Bhutanese Sowa Rigpa. The herb site in Lingzhi named after his visit is most likely his. Best guess ག.",
         flaw="Could not confirm who named the site; Drungtsho to check the local history."),
    # ---------------- short answers (5 marks) - 3 is a repeat ----------------
    dict(key='saq-1', conf='low', src=[PQ, TXT],
         model="The two letters ཨེ and ཝཾ (E-VAM) stand for the union of two principles. ཨེ is the female side: wisdom/emptiness, the mother's red element (blood) and the lunar/cooling side. ཝཾ is the male side: method/compassion and bliss, the father's white element (seed) and the solar/warming side. Together E-VAM means the inseparable union of method and wisdom; in medicine it points to the meeting of father's seed and mother's blood from which the body forms, and the balance of hot and cold on which all treatment rests. Putting E-VAM on the collected instructions shows that the work holds the whole teaching (body, disease and cure) in one.",
         kp=kp(("ཨེ: female, wisdom/emptiness, mother's blood (red element)", 2), ("ཝཾ: male, method/bliss, father's seed (white element)", 2), ("together: union of method and wisdom / body formation / hot-cold balance", 1)),
         flaw="The author's own explanation of E-VAM in his title could not be found; this is the standard meaning. Drungtsho to confirm."),
    dict(key='saq-2', conf='medium', src=[PQ, TXT],
         model="The Explanatory Tantra chapter on the physician divides physicians into three kinds. (1) The unsurpassed physician (བླ་ན་མེད་པའི་སྨན་པ) - the Buddha, who removes the three poisons, the root cause of all disease. (2) The exalted / special physician (ཁྱད་པར་འཕགས་པའི་སྨན་པ) - gods, sages and great masters of the lineage (e.g. the medicine deities, Jivaka, Yuthog) who heal with special knowledge and blessing. (3) The ordinary physician (ཕལ་པ / འཇིག་རྟེན་པའི་སྨན་པ) - human doctors who learn the texts and treat with medicine, diet, conduct and therapies; among them the genuine doctor (with the six qualities: intelligence, kindness, commitments, skill, diligence, worldly conduct) is distinguished from the false doctor who has only the name.",
         kp=kp(("three kinds named", 1), ("unsurpassed physician explained", 1), ("exalted physician explained", 1), ("ordinary physician explained", 1), ("genuine vs false doctor / qualities", 1)),
         flaw="Check the names of the three kinds against the Bhutanese textbook wording."),
    dict(key='saq-4', conf='medium', src=[PQ, TXT],
         model="'Jam rtsi (འཇམ་རྩི) is the mild (oily) enema of the five actions. Preparation: a decoction or meat broth suited to the disease is boiled, strained and mixed with sesame oil or ghee, a little rock salt and molasses, and given lukewarm. Procedure: the patient is first oiled and given a warm compress; he lies on the left side with legs drawn up; the oiled nozzle is put into the anus and the enema is pushed in slowly; he then lies on his back, the soles and buttocks are patted and he holds it as long as possible before it comes out with the stool; afterwards light, warm food and rest. Benefits: it clears rlung lodged in the large intestine and lower body, constipation and dry stool, wind and swelling of the abdomen, lower-back and leg pain from rlung, chronic rlung disease, worms; it is gentle enough for the old and weak, and prepares the bowel for the strong enema.",
         kp=kp(("what it is / ingredients", 1), ("preparation and administration steps", 2), ("benefits (rlung of intestine, constipation, lower body, weak patients)", 2)),
         flaw="Ingredients and quantities vary by disease; Drungtsho to confirm the textbook recipe."),
    # ---------------- Case I: chronic nose and head disease (5 x 10) ----------------
    dict(key=f'{G1}-1', conf='medium', src=[P1, TXT],
         model="Treatment of a nose disease follows the usual order of Sowa Rigpa care. (i) Diagnosis: question, look (nose, tongue, urine) and feel the pulse to find which humour is disturbed (rlung, bile, bad kan, blood or serum) and whether it is hot or cold. (ii) Diet and conduct first: avoid cold, damp, dust and smoke, cold wind and sour/raw foods; keep the head warm. (iii) Medicine: pacifying medicines matched to the humour, as in the case (Thangchen 25, Agar 35, Seng-ldeng 25, Zhi-byed 'or-bu 7 thang, etc.), with nasal drops or snuff. (iv) External therapies: golden needle and moxa on the crown and the related points (as in the case), steaming and compresses. (v) If not cured, the evacuative therapy of the five actions - nasal cleansing (སྣ་སྦྱོང) - after preparation with oiling; then rest and follow-up.",
         kp=kp(("diagnosis of humour / hot-cold", 2), ("diet and conduct", 2), ("pacifying medicine", 2), ("external therapies (golden needle, moxa)", 2), ("five actions - nasal cleansing, follow-up", 2))),
    dict(key=f'{G1}-2', conf='low', src=[P1, TXT],
         model="These three were given together to settle the cold-and-wind side of the disease and open the head channels: (i) Zhi-byed 'or bu 7 thang (decoction) - a warming decoction for cold disease and rlung, given to ripen and loosen the disease; (ii) Spang rgyan 15 - built on spang rgyan (gentian), it clears heat and infection of the head and throat (the 'rims tshad' found at the first visit) and dries pus/serum; (iii) Li shi 8 - built on clove, it calms life-channel rlung, eases headache and dizziness and warms. So one drug cleared the hidden fever, one calmed rlung and one ripened the cold disease, matching the signs (headache, dizziness, stiff limbs).",
         kp=kp(("'or bu 7 thang - ripens / warms cold-rlung", 3), ("spang rgyan 15 - clears infectious heat / pus", 3), ("li shi 8 - calms rlung, headache, dizziness", 3), ("link to the patient's signs", 1)),
         flaw="The case gives the drugs but not the reasons; indications are from general knowledge and must be checked."),
    dict(key=f'{G1}-3', conf='medium', src=[P1],
         model="From the record: after the three days of nasal cleansing (begun 20/6/2011) the patient slept well at night and said there was much benefit. By 16/7/2011 the headache and dizziness had greatly decreased, the nose was clear and his sense of smell had come back - he could smell what he had not smelt for years - and on 1/9/2011 his nose and breathing were normal, so the nasal cleansing had cured a disease of some 30 years.",
         kp=kp(("slept well / benefit right after the 3 days", 2), ("headache and dizziness much reduced", 3), ("nose cleared, sense of smell returned", 3), ("lasting result at follow-up", 2))),
    dict(key=f'{G1}-4', conf='low', src=[TXT],
         model="The Instructional Tantra treats nose diseases in its own chapter. They are divided by humour - rlung, bile, bad kan and combined (འདུས་པ) - and by their special forms: nasal catarrh / cold (ཆམ་པ), blocked nose (སྣ་འགགས), pus from the nose (སྣ་རྣག), nosebleed (སྣ་ཁྲག, DDC p. 516), flesh growth / polyp (སྣ་ཤ / ཤ་འབྲས), nasal ulcer (སྣ་རྨ) and worms. Each is recognised by its signs and treated with diet, medicine, nasal medicine and therapies.",
         kp=kp(("humoral types (rlung, bile, bad kan, combined)", 4), ("special types: catarrh, blocked, pus, bleeding, polyp, ulcer, worms", 5), ("total stated", 1)),
         flaw="The exact number and names of the nose-disease types in the rGyud bzhi could not be confirmed; Drungtsho to give the text's list."),
    dict(key=f'{G1}-5', conf='low', src=[TXT],
         model="A flesh growth in the nose (polyp) is treated in steps. (i) First treat the disturbed humour behind it: cooling medicines for blood-bile heat, or warm drying medicines for bad kan and serum, with a light diet and no cold, damp or dust. (ii) Medicines that dry serum and shrink growths (e.g. Thangchen 25, Seng-ldeng 25), with nasal drops/snuff of drying, astringent medicine. (iii) Local therapy: medicated nasal cleansing (སྣ་སྦྱོང) to draw out the impurity; if the growth stays, it is cut or cauterised with a hot needle / moxa by a skilled physician, and the wound is healed with medicine. (iv) Follow-up to stop it coming back.",
         kp=kp(("treat the underlying humour first", 2), ("internal medicines that dry serum / shrink growth", 3), ("nasal medicine / nasal cleansing", 2), ("cutting or cautery if needed, then healing", 2), ("diet, conduct, follow-up", 1)),
         flaw="'ཤ་ལུ་བ' read as a flesh growth (polyp); treatment written from general knowledge."),
    # ---------------- Case II: khrag rlung - high blood pressure (5 x 10) ----------------
    dict(key=f'{G2}-1', conf='medium', src=[P2, TXT, DDC],
         model="From the reading: in the classification of the Instructional Tantra khrag rlung (ཁྲག་རླུང, blood pressure - DDC p. 82) belongs to the heart diseases (སྙིང་ནད), within heart pain (སྙིང་གཟེར); heart pain has two kinds, wind pain (རླུང་གཟེར) and blood pain (ཁྲག་གཟེར). Khrag rlung itself is of two types. (i) Wind-predominant khrag rlung (རླུང་ཤས་ཆེ་བ): rlung drives the blood; signs of rlung - restlessness, dizziness, pain that moves, poor sleep, empty floating pulse; pressure goes up and down with mood. (ii) Blood-predominant khrag rlung (ཁྲག་ཤས་ཆེ་བ): too much and hot blood with bile; red face and eyes, headache, heaviness, full hard pulse; pressure stays high. Normal pressure is about 120/80; 140/90 and above is high.",
         kp=kp(("heart disease / heart pain category", 3), ("rlung gzer and khrag gzer", 1), ("rlung-predominant type explained", 3), ("blood-predominant type explained", 3))),
    dict(key=f'{G2}-2', conf='medium', src=[P2],
         model="From the reading. Main causes: long-lasting worry, anger, grief and mental stress; overthinking and too little sleep; these disturb rlung, which drives the blood and raises its pressure. Diet: much salt, fatty and oily food, meat and butter, sweet and heavy food; alcohol and smoking. Conduct: no exercise, sitting too long, overweight; or overwork and strain. Other conditions: old age, family history, kidney disease and other diseases that disturb blood and rlung. Blood and bile heat (red-hot blood) combined with rlung bring the disease.",
         kp=kp(("mental causes - worry, anger, stress, poor sleep", 3), ("diet - salt, fat, alcohol, smoking", 3), ("conduct - no exercise, obesity / overwork", 2), ("other: age, heredity, kidney disease; rlung + blood link", 2))),
    dict(key=f'{G2}-3', conf='medium', src=[P2, TXT],
         model="From the reading. General medicine: Thangchen 25 (ཐང་ཆེན་༢༥), sandalwood/aquilaria decoctions (three-ingredient decoctions), Dutsi 11, Dang-kun 8, Agar 20, chosen to the type. Blood-predominant: medicines that cool and thin the blood (e.g. Skyu-ru 25, Tsandan 18, Gurgum 13, Khrag-sman 11, as the reading lists), and bloodletting from the right vessel when the blood is full and hot. Wind-predominant: rlung medicines (Agar 20, Agar 15, Agar 35, Byur-dmar 25, Samphel Norbu), nutmeg and bone-broth, warm oil massage and Hor-me (Mongolian moxa) on the crown and the rlung points (6th and 7th vertebrae, heart point, sternum). Also golden needle on the crown, mild therapies, and regular checking of the pressure.",
         kp=kp(("general medicines named", 2), ("blood-predominant: cooling medicine", 2), ("blood-predominant: bloodletting", 2), ("rlung-predominant: rlung medicines", 2), ("rlung-predominant: moxa / massage / golden needle", 2))),
    dict(key=f'{G2}-4', conf='medium', src=[P2],
         model="From the reading. Diet: eat little salt; avoid fatty meat, butter and fried oily food, too much sweet, alcohol and cigarettes; eat fresh vegetables, fruit, light and easily digested food at regular times and not too much at once. Conduct: keep the mind calm (avoid anger, worry, grief; meditation, prayer); sleep enough; do regular light exercise such as walking (not heavy strain); lose weight if heavy; avoid cold wind and sudden exertion; check blood pressure and take medicine regularly.",
         kp=kp(("less salt", 2), ("avoid fat, alcohol, smoking", 2), ("fresh vegetables / light regular meals", 2), ("calm mind, sleep", 2), ("exercise, weight, regular check-ups", 2))),
    dict(key=f'{G2}-5', conf='medium', src=[P2, DDC],
         model="Foods the reading recommends to lower the pressure: garlic and onion (སྒོག་པ), radish and carrot (ལ་ཕུག, ལ་ཕུག་དམརཔོ), green leafy vegetables and fresh fruit, gooseberry (སྐྱུ་རུ) juice, saffron tea, celery, buckwheat and whole grains, fish and low-fat milk; plenty of water; little salt and oil. These clear the vessels, cool and thin the blood and calm rlung.",
         kp=kp(("garlic / onion", 2), ("radish, carrot, green vegetables", 2), ("fruit, gooseberry juice", 2), ("saffron / herbal tea, whole grains", 2), ("little salt and oil; why they help", 2)),
         flaw="Some foods are from the reading and some from general advice; the reading's own list (in the 'diet' section) should be compared."),
]

sql = open(f'{S}/tm.sql').read()
stems = re.findall(r"values \('ME', '(?:mcq|short_answer|passage)', '((?:[^']|'')*)'", sql)
by_key = {}
for st in stems:
    m = re.match(r'BCSE 2013, དྲི་བ་ (\d+) -', st)
    if m:
        by_key[f'mcq-{m.group(1)}'] = st
        continue
    m = re.match(r'BCSE 2013, short answer question (\d+) ', st)
    if m:
        by_key[f'saq-{m.group(1)}'] = st
        continue
    m = re.match(r'BCSE 2013, Case (I+), question (\d+) ', st)
    by_key[f"me-technical-3-tradmed2013-case{len(m.group(1))}-{m.group(2)}"] = st
assert len(by_key) == len(A) == 35, (len(by_key), len(A))
assert set(by_key) == {a['key'] for a in A}
for a in A:
    a['stem_start'] = by_key[a['key']][:40]
    if 'kp' in a:
        assert sum(p['marks'] for p in a['kp']) == (5 if a['key'].startswith('saq') else 10), a['key']
    else:
        assert a['ans'] in (None, 0, 1, 2, 3), a['key']
assert len({a['stem_start'] for a in A}) == len(A), 'stem_start not unique'
json.dump(A, open(OUT, 'w'), ensure_ascii=False, indent=1)
print(len(A), 'answers ->', OUT)
print('confidence:', Counter(a['conf'] for a in A))
print('MCQ null keys:', [a['key'] for a in A if a['key'].startswith('mcq') and a['ans'] is None])

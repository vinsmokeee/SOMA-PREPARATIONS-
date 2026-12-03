"""Answers for BCSE 2015 Technical Paper III, Traditional Medicine (Sowa Rigpa) - the 43 items loaded as pictures by
scripts/me/load_tradmed_images_year.py (2015 run skips MCQ 10, a repeat of the live 2020/2021 bile-signs MCQ).
Written by Claude (3 Dec 2026) in its own words; ALL items to be checked by a Drungtsho.
Keys: mcq-<printed n>; saq-<printed n>; case items '<passage_group>-<passage_position>'. 'stem_start' = first 40 chars of the
stem in tm.sql. Option index: 0 = ཀ, 1 = ཁ, 2 = ག, 3 = ང.
Reading: the case readings and questions, MCQs 1-4, 7-9, 11-13, 15-17, 20-23, 27-30 and short answers 1, 3, 4 were read from
the PDF text layer and the page images; MCQs 5, 6, 14, 18, 19, 24, 25, 26 (and part of 8) have no text layer and were read only
from the picture - keys left empty where the stem could not be read with certainty. Dzongkha terms are quoted as printed
(Sowa Rigpa terms are not in the DDC dictionary; ཕོ་བ་ was checked and is not listed there either; སེ་འབྲུ = pomegranate and
ག་བུར = camphor, གླ་རྩི = musk were confirmed in the DDC dictionary via dzref.py).
"""
import json
import re
from collections import Counter

S = '/tmp/claude-0/-home-user/0bd4e93e-965e-5d59-8f92-3f48621e7a2f/scratchpad/t3_2015c'
OUT = f'{S}/tm_answers.json'
G1 = 'me-technical-3-tradmed2015-case1'
G2 = 'me-technical-3-tradmed2015-case2'
TXT = 'Textbook: rGyud bzhi (Four Tantras), Root / Explanatory / Instructional / Last Tantra (Men-Tsee-Khang & FTM curriculum editions) - own knowledge, not web-confirmed'
P1 = 'The Case I reading printed in the 2015 paper (grum bu - gout-type joint swelling), read from the PDF text'
P2 = 'The Case II reading printed in the 2015 paper (stomach disorders, pho nad), read from the PDF text'
PQ = 'The question as printed in the 2015 paper (PDF text layer / page image)'
DDC = "DDC Dzongkha-English Dictionary (2013), founder's copy via dzref.py"


def kp(*pairs):
    return [dict(point=p, marks=m) for p, m in pairs]


NOKEY = "Key left empty: the stem could not be read with certainty from the picture (no text layer) / the answer is not known to Claude. Drungtsho to set it."
A = [
    dict(key='mcq-1', ans=0, conf='high', src=[PQ, TXT],
         exp="The Heart of the Eight Branches (Ashtanga Hridaya Samhita) was composed by the Indian master Vagbhata (Tibetan: slob dpon dpa' bo - bhata means warrior). The Case II reading itself names 'the Indian scholar slob dpon dpa' bo's Yan lag brgyad pa'. Option ཀ."),
    dict(key='mcq-2', ans=1, conf='low', src=[PQ, TXT],
         exp="The Root Tantra's opening chapter places the medicinal mountains around the medicine city; the five kinds of pacifying (ཅོང་ཞི) medicines, five of mineral pitch, five medicinal waters and five hot springs are listed with the fragrant mountain, Gandhamadana (སྤོས་ངད་ཅན). Best guess ཁ.",
         flaw="Could not confirm on the web which mountain carries this list (Himalaya = cool medicines, Vindhya = hot medicines, Malaya = sandalwood group are the other options). Drungtsho must confirm."),
    dict(key='mcq-3', ans=1, conf='medium', src=[PQ, TXT],
         exp="The vehicle that carries each antidote medicine straight to its disease as a horse carries a rider is the 'medicine horse' (སྨན་རྟ). Option ཁ. (Option ང lists the three specific horses, which is the answer to question 4.)"),
    dict(key='mcq-4', ans=0, conf='medium', src=[PQ, TXT],
         exp="The vehicles ('horses') that push the medicine inwards and destroy the disease's signs are alcohol (གར་ཆང་, for rlung), cool water (ཆུ་བསིལ, for bile) and boiled water (ཆུ་བསྐོལ, for bad kan). Options ག/ང are decoction formulas, ཁ are ghee-type additives. Option ཀ.",
         flaw="Drungtsho to confirm the three 'horses' and which humour each serves."),
    dict(key='mcq-5', ans=None, conf='low', src=[PQ], exp=NOKEY, flaw=NOKEY),
    dict(key='mcq-6', ans=None, conf='low', src=[PQ], exp=NOKEY, flaw=NOKEY),
    dict(key='mcq-7', ans=2, conf='low', src=[PQ, TXT],
         exp="The stem asks for the section that names a condition as 'disease' when the humours or body constituents rise or fall beyond their own measure and sets out its cause, types and signs one by one - the 'increase and decrease: disease' section (འཕེལ་འགྲིབ་ནད་ཀྱི་གནས), option ག. Best guess.",
         flaw="The other options are sections of the Root Tantra tree (body formation, identifying signs, signs of the humours); the exact printed wording of the section names should be checked by the Drungtsho."),
    dict(key='mcq-8', ans=None, conf='low', src=[PQ], exp=NOKEY, flaw=NOKEY),
    dict(key='mcq-9', ans=0, conf='medium', src=[PQ, TXT],
         exp="The verse - a bird flies in the sky yet is never parted from its own shadow, so those who live happily but are ignorant can never be parted from disease - is the Root Tantra's illustration of ignorance (མ་རིག་པ), the general (distant) cause of illness. Option ཀ, 'the example of the general cause'.",
         flaw="Check against the options ཁ-ང: 'near cause' and 'particular cause' refer to the secondary causes (conditions), not to ignorance."),
    dict(key='mcq-11', ans=None, conf='low', src=[PQ, TXT],
         exp="The verse lists unsuitable partners, pregnancy, weakness, the rules for sexual intercourse in winter, autumn/spring and summer, and warns of harm. It belongs to the teaching on conduct (སྤྱོད་ལམ) but whether the book files it under life-prolonging, worldly, four-season or occasional conduct could not be confirmed. Key left empty.",
         flaw=NOKEY),
    dict(key='mcq-12', ans=3, conf='medium', src=[PQ, TXT],
         exp="Dull senses, headache, stiff neck and facial paralysis, relieved by strong nasal medicine and looking at the sun, are the harms of suppressing a sneeze (སྦྲིད་པ་བཀག་པའི་སྐྱོན). Option ང.",
         flaw="The stem begins with a blank; the picture was read, not the text layer."),
    dict(key='mcq-13', ans=None, conf='low', src=[PQ], exp="The stem lists six actions (pressing the obstruction, seeking the lost, straightening the bent, cutting the spread, and so on) and asks which of the four treatments has its counter-measure among them. Not determined.", flaw=NOKEY),
    dict(key='mcq-14', ans=None, conf='low', src=[PQ], exp=NOKEY, flaw=NOKEY),
    dict(key='mcq-15', ans=None, conf='low', src=[PQ], exp="The stem describes a perennial woody medicinal plant (round fruit turning red-purple, collected about the eighth month, dried hollow; sour, hot, sharp; for worms, weak digestive fire and goitre). The options are pomegranate (སེ་འབྲུ), བྱི་ཏང་ག, མ་རུ་ཙེ and ན་ལེ་ཤམ; the plant could not be identified with certainty. Not determined.", flaw=NOKEY),
    dict(key='mcq-16', ans=None, conf='low', src=[PQ], exp="The stem asks about the nature (potency) of the compound 'cong zhi dgu pa' (ཅོང་ཞི་དགུ་པ). The potency of this formula could not be confirmed. Not determined.", flaw=NOKEY),
    dict(key='mcq-17', ans=0, conf='medium', src=[PQ, TXT],
         exp="The verse from the Last Tantra (quoted in the stem): serum (chu ser) lodged in the lower body increases bad kan, flesh-and-blood disease makes the feet swell at times, and the swelling gradually becomes thick and hard - this is foot-swelling, རྐང་བམ. Option ཀ.",
         flaw="The blank in the stem was read from the picture; Drungtsho to confirm the name against the printed verse."),
    dict(key='mcq-18', ans=None, conf='low', src=[PQ], exp=NOKEY, flaw=NOKEY),
    dict(key='mcq-19', ans=None, conf='low', src=[PQ], exp=NOKEY, flaw=NOKEY),
    dict(key='mcq-20', ans=None, conf='low', src=[PQ, DDC],
         exp="The stem asks for another name of 'purple camphor' (ག་བུར་སྨུག་པོ). Camphor (ག་བུར) and musk (གླ་རྩི) are confirmed in the DDC dictionary, but which synonym the materia medica gives for this item could not be confirmed. Not determined.", flaw=NOKEY),
    dict(key='mcq-21', ans=None, conf='low', src=[PQ, TXT],
         exp="The verse names sle tres, kantakari, agaru, go snyod, ru rta, guggul and onion/garlic. Which humour disorder this group of medicines clears (options: wind-heat, wind-bile, bad kan heat, bad kan fullness) could not be confirmed. Not determined.", flaw=NOKEY),
    dict(key='mcq-22', ans=2, conf='medium', src=[PQ, TXT],
         exp="When a disease's course is doubtful (will it go on or turn back) the physician first gives a trial treatment to learn what the disease is: the probing arrow, སད་མདའ (diagnostic test treatment). Option ག; 'sman rta' is the vehicle of a medicine, 'sngon 'gog' is prevention.",
         flaw="Drungtsho to confirm the term སད་མདའ as used for the trial treatment."),
    dict(key='mcq-23', ans=None, conf='low', src=[PQ],
         exp="The stem describes a plant: thorny-leaved shrub, fruit blue-green turning yellow-green, pale-green best and black wrinkled unripe weak, cooling, dry; mainly for bile and serum diseases, wind and eye disease, fever and hair loss; especially praised for black serum. Options: ་་རུ་ར, བ་རུ་ར, སྐྱུ་རུ་ར, སྟར་བུ. Not determined.", flaw=NOKEY),
    dict(key='mcq-24', ans=None, conf='low', src=[PQ], exp=NOKEY, flaw=NOKEY),
    dict(key='mcq-25', ans=None, conf='low', src=[PQ], exp=NOKEY, flaw=NOKEY),
    dict(key='mcq-26', ans=None, conf='low', src=[PQ], exp=NOKEY, flaw=NOKEY),
    dict(key='mcq-27', ans=None, conf='low', src=[PQ],
         exp="The stem asks which points the 'three meeting points' (འདུས་སོ་གསུམ) refer to. The live bank has the same term in a short answer and its answer is also unconfirmed. Not determined.", flaw=NOKEY),
    dict(key='mcq-28', ans=None, conf='low', src=[PQ],
         exp="Sweet, oily, heavy, hot flesh that cures swellings of the whole body, full wind, stomach, kidney-waist, head and womb disease: options wild yak, sram (marten), fish, 'phyi ba. Not determined.", flaw=NOKEY),
    dict(key='mcq-29', ans=1, conf='low', src=[PQ],
         exp="The 'secret' (moxibustion / bloodletting point) at the nape of the neck is placed at the prominent cervical vertebra (the 7th, ལྟག་ཀོའི་ཚིགས་འབུར་པོ). Best guess ཁ.",
         flaw="Not confirmed on the web; the Drungtsho must confirm the point and its vertebra."),
    dict(key='mcq-30', ans=2, conf='medium', src=[PQ, TXT],
         exp="The verse gives the signs of a genital disease of each humour: rlung - always erect and the skin cracks; bile - red swelling with heat; blood - black pustules that ooze blood; bad kan - slimy heavy swelling; combined - all signs; plus the foreskin turning back, adhesion of the sheath, closed mouth and blocked urine. These describe the male organ: ཕོ་མཚན་ནད་ཀྱི་རྟགས, option ག.",
         flaw="Check that the printed signs belong to the Last Tantra's male-genital chapter."),
    # ---------------- short answers (5 marks) ----------------
    dict(key='saq-1', conf='low', src=[PQ, TXT],
         model="Explanatory Tantra, chapter on the formation of the body: the body forms when the three conditions come together - the father's seed (white essence), the mother's blood, and the consciousness of the one to be born - together with the five elements (earth, water, fire, wind, space) as the support. When all causes are complete the embryo develops week by week. The womb (embryo) is protected by the mother keeping to suitable food, conduct and a calm mind, avoiding heavy exertion, unsuitable foods and drinks, sexual intercourse and strong medicines, and by giving the root verses of the rGyud bzhi on this in the student's own words.",
         kp=kp(('three conditions: father\'s seed, mother\'s blood, consciousness', 2), ('five elements as support', 1), ('stages of development of the embryo', 1), ('protection of the pregnancy: food, conduct, mind', 1)),
         flaw="The question asks for the root verses (རྩ་ཚིག); the exact verses were not quoted. Drungtsho to add them."),
    dict(key='saq-2', conf='low', src=[PQ],
         model="Not determined. The question (read from the picture) asks for the names of the five kinds of 'sman chu' (medicinal water, as printed), their tastes and benefits. Claude could not confirm the list of five. Drungtsho: write the five names, taste and benefit (1 mark each).",
         kp=kp(('five names given', 2), ('taste of each', 1), ('benefit of each', 2)),
         flaw="Answer NOT written: the five kinds of sman chu could not be identified. Drungtsho must write it."),
    dict(key='saq-3', conf='low', src=[PQ, TXT],
         model="Instructional Tantra, nose diseases. Causes: heavy exertion and wasting, sudden changes of temperature, dust and smoke, heat or cold air, injury and blocked sneezing, unsuitable food and conduct that disturb the humours. Types: nasal diseases are grouped as blocked nose, running nose, nose-bleed, nasal flesh growth (polyp, sna'i sha 'bras) and ulcer. When a flesh growth (sha 'bras) has appeared in the nose, the first thing to treat is the disturbed humour behind it (the blood-bile heat or bad kan swelling), with cooling medicine and nasal treatment, before cutting or cautery of the growth.",
         kp=kp(('causes of nose disease', 2), ('types of nose disease', 2), ('what is treated first when a flesh growth appears', 1)),
         flaw="From general knowledge; the exact verse of the Instructional Tantra (types and the first treatment) must be confirmed by the Drungtsho."),
    dict(key='saq-4', conf='low', src=[PQ, TXT],
         model="Meaning of the Last Tantra verse: at the end of the five-hundred-year age (the degenerate time) beings' diseases are many, but if the strong medicines are not found - those that are as rare as a jewel of the gods and nagas - they cannot be sought; and even if found, the poor patient cannot afford them, like a trader without goods wandering at market time. Therefore, with a loving mind, the physician teaches the simple, cheap compounds (སྔོ་ཡི་སྦྱོར་བ) made from easily found herbs, for the diseases of the poor, especially in border regions. So the lesson is to treat all patients, rich or poor, with available, affordable medicines.",
         kp=kp(('degenerate age: strong medicines rare, hard to find', 1), ('even if found the poor cannot afford them (examples)', 2), ('so simple cheap compounds taught out of compassion', 2)),
         flaw="Meaning of སྔོ་ཡི་སྦྱོར་བ་ (cheap/simple compounds) taken from the context; Drungtsho to confirm."),
    # ---------------- Case I: grum bu (5 x 10) ----------------
    dict(key=f'{G1}-1', conf='medium', src=[P1, PQ],
         model="1.1 (5): 'grum bu' is a disease in which water-serum (chu ser), not matured by the essence, gathers in the joints, flesh, bones and channels over a long time and forms swellings that bend and pain the limbs; it is gout-like joint disease (the reading calls it dreg grum, 'impurity' grum bu). 1.2 (5): six kinds, as the reading lists: sha 'trem (flesh), rus 'trem (bone), rtsa 'trem (channel), chu 'trem (water), 'trem dkar (white) and 'trem nag (black).",
         kp=kp(('meaning: serum gathers in joints/flesh/bones/channels and forms swelling', 5), ('six kinds named', 5)),
         flaw="Marks printed 5 + 5; the key points are scored out of 10 for the pair."),
    dict(key=f'{G1}-2', conf='high', src=[P1],
         model="Causes (from the Root Tantra verse quoted in the reading): staying long in damp, wet places and homes; eating oily, hot and sour food in excess; the essence of the body not maturing, so water-serum grows; it lodges in flesh, bones, vessels and sinews and makes grum bu. Conditions: weak, wasted body after fever, bloodletting before its time, too much hard labour, blows and injuries to the joints, and long-standing swelling that becomes grum bu.",
         kp=kp(('damp wet place', 2), ('oily and hot-sour food', 2), ('serum increases / essence not matured', 3), ('lodges in flesh, bone, vessels', 1), ('exertion, bloodletting, injury as conditions', 2))),
    dict(key=f'{G1}-3', conf='medium', src=[P1, PQ],
         model="3.1 (7): the general signs (shared by the types) are heavy, swollen, oily body with thickened skin, head, waist and hip pain, weak strength, sour sweat, pain and loose joints, worse on movement. Specially in flesh trem (sha 'trem) the swelling is in the muscles with puffiness and heaviness; in channel trem (rtsa 'trem) the swelling follows the vessels with pulsing pain, the vessels bulge and the pulse is weak. 3.2 (3): white trem (white serum) is cold and swollen with whitish pale urine; black trem is dark, hard, with black-red colour and strong pain.",
         kp=kp(('general signs', 3), ('flesh trem signs', 2), ('channel trem signs', 2), ('white vs black trem difference', 3)),
         flaw="Differences between white and black trem written from general knowledge; the reading does not state them. Drungtsho must check."),
    dict(key=f'{G1}-4', conf='medium', src=[P1],
         model="Diet: avoid sweet, sour, heavy and cold foods and oily meat (yak, sheep), alcohol and sour drinks; take warm, light, drying food. Behaviour: do not live in damp or wet places, do not work standing in water; keep the joints warm, avoid cold wind and snow; avoid over-exertion; moxa, hot compress and steam baths help; keep to auspicious days for moxa. Do not take painkillers alone without internal medicine.",
         kp=kp(('foods to avoid: sweet, sour, heavy, cold, oily', 3), ('suitable food: warm, light, dry', 2), ('behaviour: no damp places, no standing in water', 3), ('warmth: moxa, hot compress, steam', 2))),
    dict(key=f'{G1}-5', conf='medium', src=[P1],
         model="Water trem (chu 'trem) is treated in stages as the reading teaches: first mild medicines to pacify and tame the disease (e.g. se 'bru kun bde, go yu 28, se 'bru nyi dkyil, sle tres 5 thang); only after the serum is ripened strong medicines (spos khyung 15, seng ldeng 25) to defeat it; dry needle, moxa, hot compress and steam; diet and conduct advice as in question 4.",
         kp=kp(('mild medicines first to pacify', 3), ('strong medicines later', 3), ('external therapies: moxa, compress, steam', 2), ('diet and conduct', 2)),
         flaw="Disease-specific method for chu trem not separately stated in the reading; Drungtsho to refine.") ,
    # ---------------- Case II: stomach disease (5 x 10) ----------------
    dict(key=f'{G2}-1', conf='high', src=[P2],
         model="Root Tantra verse in the reading: the cause, kinds, signs and treatment are four. Causes: tiredness and exhaustion, damp, over-eating, and food that does not suit. Conditions named in the reading: a wind-natured person, not rested, drinking much sweet tea, eating too much, long use of heavy food, oily food, a cold body, eating out of time, and long use of cooling medicine. Kinds: two - hot (tsha ba) and swollen/bloated (gang ba) stomach disease; the Instructional Tantra gives sixteen or eighteen.",
         kp=kp(('four topics: cause, kinds, signs, treatment', 2), ('causes: tiredness, damp, over-eating, unsuitable food', 4), ('kinds: hot and bloated', 3), ('16/18 in Instructional Tantra', 1))),
    dict(key=f'{G2}-2', conf='low', src=[P2, PQ],
         model="Stomach-wind (pho rlung) and stomach bad kan: written from the reading's general signs - poor appetite, slow digestion, discomfort, sometimes bloating and belching, vomiting without change of food colour, no stabbing or pressing pain, low body heat, limbs swollen and cold, loss of strength, weak pulse, swollen kan vessels, slow bad kan. Wind-type adds dryness, rumbling, moving pain; bad kan type heaviness, fullness and sleepiness.",
         kp=kp(('general: appetite and digestion poor', 2), ('stomach-wind signs', 3), ('stomach bad kan signs', 3), ('pulse and general', 2)),
         flaw="The reading gives the general signs only, not wind and bad kan separately; the split here is from general knowledge. Drungtsho must check."),
    dict(key=f'{G2}-3', conf='medium', src=[P2],
         model="As the reading says (Ashtanga: treat stomach disease like indigestion): medicine - Four sebru (se 'bru bzhi pa), se 'bru lnga pa, gyam tsha bzhi thang, cong zhi drug pa, ru rta drug, zla shel, dwags sman bco lnga, chosen to the disease; boiled water at dawn; light fasting. External therapy: moxa on the twelve stomach points and the fire-loss point, warm treatment of the body to restore the stomach's heat. Prevention: warm light food, avoid heavy or raw food, do not get chilled or sweat then cool.",
         kp=kp(('medicines named', 4), ('dawn boiled water, light diet', 2), ('moxa on stomach points', 2), ('prevention advice', 2))),
    dict(key=f'{G2}-4', conf='medium', src=[P2],
         model="The stomach is one of the six hollow organs. Position: below the xiphoid, to the left of the ribs, lying curved; the liver is on its right, the spleen on its left, the serum and blood vessel trunks lie behind. Shape: like a bag with a pit - large above, small below; its mouth where it meets the gullet is the 'door of the stomach'; inside, a thin fleshy lining (pho sul). Function: the stomach is the cooking vessel - bad kan (mnyag byed) softens the food, and bile (digestive) and 'stomach water' digest it so the essence is drawn out and the dregs sent down.",
         kp=kp(('position among the six hollow organs', 3), ('shape', 3), ('functions: softening, digesting, separating', 4))),
    dict(key=f'{G2}-5', conf='low', src=[P2, PQ],
         model="Not fully determined. The nine unchanging 'secret' points of the stomach (the points on the back used for stomach disease, e.g. the twelve stomach points and the fire-loss point mentioned in the reading) and the vessels of the stomach (the 'horn' vessels) are asked to be identified. Claude could not confirm the nine points' positions. Drungtsho to write them.",
         kp=kp(('nine unchanging points named', 5), ('stomach vessels identified', 3), ('use in treatment', 2)),
         flaw="Answer NOT reliable: positions of the nine points could not be confirmed."),
]

sql = open(f'{S}/tm.sql').read()
stems = re.findall(r"values \('ME', '(?:mcq|short_answer|passage)', '((?:[^']|'')*)'", sql)
by_key = {}
for st in stems:
    m = re.match(r'BCSE 2015, དྲི་བ་ (\d+) -', st)
    if m:
        by_key[f'mcq-{m.group(1)}'] = st
        continue
    m = re.match(r'BCSE 2015, short answer question (\d+) ', st)
    if m:
        by_key[f'saq-{m.group(1)}'] = st
        continue
    m = re.match(r'BCSE 2015, Case (I+), question (\d+) ', st)
    by_key[f"me-technical-3-tradmed2015-case{len(m.group(1))}-{m.group(2)}"] = st
assert len(by_key) == len(A) == 43, (len(by_key), len(A))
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

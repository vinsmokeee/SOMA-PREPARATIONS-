import json
G = 'me-technical-3-tradmed2019-case1'
TXT = 'Textbook: rGyud bzhi (Four Tantras), Bshad rgyud / Man ngag rgyud / Phyi ma rgyud (Men-Tsee-Khang & FTM curriculum editions) - own knowledge, not web-confirmed'
RUBIN = 'Rubin Museum - Diagnosis I: Pulse (healthy pulse = five beats per physician breath cycle) - https://rubinmuseum.org/events/event/diagnosis-i-pulse/'
SB = 'Study Buddhism - Details of Tibetan Medicine 3: Diagnosis of Disease - https://studybuddhism.com/en/advanced-studies/history-culture/tibetan-medicine/details-of-tibetan-medicine-3-diagnosis-of-disease'
MOXA = 'Tibetan Medicine Education - Moxibustion (20 back-vertebra points, 9 front points) - https://tibetanmedicine-edu.org/tmm/tm/external-therapies/moxibustion/'
A = [
 dict(key='mcq-1', ans=1, conf='medium', src=[TXT],
      exp="The illness started one day ago (diarrhoea, vomiting, fever with headache) after an immediate cause, so it belongs to ལྟར་སྣང་འཕྲལ་གྱི་ནད (apparent/immediate diseases: arise from present-life causes such as diet and behaviour and are cured by treatment). ཡོངས་གྲུབ་ཚེའི་ནད = life-span diseases, ཀུན་བརྟགས་གདོན = spirit diseases, གཞན་དབང་སྔོན་ལས = diseases of past karma.",
      flaw="The code ༼ཅཆ-༠༠༽ in the stem was not checked against the Sowa Rigpa code list."),
 dict(key='mcq-2', ans=1, conf='medium', src=[TXT],
      exp="Contraction of the tendons that join the palm and fingers, so the hand cannot move and is stiff like wood, is the rlung disease བི་ཤ་ཙི (viśvāci, a wind disorder of the arm and hand tendons, one of the rlung diseases of the limbs). བརླ་རེངས affects the thighs; གཟུགས་འཁུམས is general contraction of the body.",
      flaw="A 2020 question asks about the same signs with a different stem and options; check that both keys agree."),
 dict(key='mcq-4', ans=2, conf='low', src=[TXT],
      exp="Wasting of the body with loss of sensation, loss of movement and the flesh and skin sticking together are signs of white-channel (nerve) disease, རྩ་དཀར་གྱི་ནད. Best guess.",
      flaw="Option ཀ (rlung disease) is also defensible: rlung entering flesh and skin gives similar signs. Drungtsho must confirm."),
 dict(key='mcq-7', ans=2, conf='low', src=[TXT],
      exp="Pain when the stomach is empty, a feeling as if the liver is hanging down, frequent blurring of vision and red eyes point to rlung having entered the liver (མཆིན་པར་རླུང་ཞུགས་པ): pain on an empty stomach and the 'hanging' feeling are rlung features of liver disorders. Best guess.",
      flaw="Red eyes could suggest bile in the liver (option ང). Drungtsho must confirm the sign list."),
 dict(key='mcq-8', ans=2, conf='medium', src=[TXT],
      exp="Trembling, distension of the upper body, confusion, talking nonsense, dizziness, poor sleep and frequent sighing are the signs of heart wind, སྙིང་རླུང (same signs as the 2020 question on Am Choedron, answered སྙིང་རླུང)."),
 dict(key='mcq-9', ans=0, conf='low', src=[TXT, MOXA],
      exp="The verse lists the crown (སྤྱི་གཙུག), the suprasternal hollow (ཨན་སྟོང), the 1st vertebra (the rlung point), the 6th and 7th (life-channel and heart points), the 16th and the sternum junction (དཀར་ནག་མཚམས) - the standard moxa points for rlung disorders in the rlung-treatment chapter. Best guess.",
      flaw="Could be read as heart (སྙིང) or life-channel (སྲོག་རྩ) rlung treatment; Drungtsho to confirm the chapter."),
 dict(key='mcq-11', ans=3, conf='low', src=[TXT],
      exp="Heartburn with hot/sour fluid rising into the mouth (heat signs) together with a heavy, uneasy stomach and indigestion suggests bile (mkhris pa) fallen into the stomach, ཕོ་བར་མཁྲིས་པ་ལྷུང་བ. Best guess.",
      flaw="Heaviness and indigestion alone would suggest bad kan in the stomach (option ག). Drungtsho must confirm."),
 dict(key='mcq-12', ans=None, conf='low', src=[TXT, MOXA],
      exp="The quote 'because it is the king, burn it; it benefits all diseases' could not be traced to a point in the moxa chapter. Possibly the 1st vertebra (rlung point, option ག) since rlung pervades all diseases, but this is only a guess.",
      flaw="Key left for the Drungtsho."),
 dict(key='mcq-13', ans=1, conf='low', src=[TXT, MOXA],
      exp="Chu ser gathered in the heart is treated at the heart point, the 7th vertebra (option ཁ: ༧). The 6th vertebra is the life-channel (srog rtsa) point. Best guess.",
      flaw="The front sternum points (ཀ, ཁ) are also used for heart disorders; Drungtsho must confirm."),
 dict(key='mcq-14', ans=0, conf='low', src=[TXT, MOXA],
      exp="The point where the lung channel and the heart meet (གློ་རྩ་སྙིང་དང་འདོམས་པའི་གསང) is taken here as the upper sternum front point ཁ on the figure. Best guess.",
      flaw="Could be the 6th or 7th vertebra; Drungtsho must confirm with the moxa chart."),
 dict(key='mcq-15', ans=0, conf='medium', src=[TXT, MOXA],
      exp="On the usual back-vertebra moxa chart: 13 = bsam se'u, 14 = kidney, 15 = general point of the organs, 16 = large intestine (ལོང་ག), 17 = small intestine, 18 = bladder (ལྒང་པ), 19 = regenerative fluid (ཁུ་བ). So the 16th is the large-intestine point, ལོང་གསང.",
      flaw="Vertebra-to-organ list from memory of the rGyud bzhi chart; no web source lists it."),
 dict(key='mcq-16', ans=None, conf='low', src=[TXT, MOXA],
      exp="Point ང lies on the midline above the navel. It may be the fire-equalising point (མེ་མཉམ, above the navel) or the xiphoid point (ལྷེན) - the labels of the front points on this figure could not be confirmed.",
      flaw="Key left for the Drungtsho."),
 dict(key='mcq-17', ans=None, conf='low', src=[TXT, MOXA],
      exp="Heavy and constant menstrual bleeding, miscarriage and infertility are treated at the womb points below the navel (one of ཉ, ཏ, ཐ on the figure); which letter marks the point could not be confirmed. The lowest point ཐ is the most likely.",
      flaw="Key left for the Drungtsho."),
 dict(key='mcq-18', ans=2, conf='medium', src=[TXT, MOXA],
      exp="Bile tumour, constant headache, bitter taste, indigestion and yellow eyes are bile (gall-bladder) disorders; the gall-bladder point is the 10th vertebra (8 diaphragm, 9 liver, 10 gall bladder, 11 spleen).",
      flaw="Vertebra list from memory; check the chart."),
 dict(key='mcq-19', ans=3, conf='medium', src=[TXT, MOXA],
      exp="The 15th vertebra is the general point of all the solid and hollow organs (དོན་སྣོད་སྤྱིའི་གསང) - heart, lung, liver, spleen, kidney, intestines, stomach, bladder and bsam se'u.",
      flaw="Vertebra list from memory; check the chart."),
 dict(key='mcq-21', ans=2, conf='high', src=[TXT, RUBIN],
      exp="The text says more beats mean heat and fewer beats mean cold; a healthy pulse beats five times in one breath cycle (in and out) of the physician, so the normal pulse is bar 5.",),
 dict(key='mcq-22', ans=1, conf='high', src=[TXT, RUBIN],
      exp="The pulse rate is counted against one full breath (in and out) of the physician, who must be healthy - not the patient's breath.",),
 dict(key='mcq-23', ans=None, conf='low', src=[TXT],
      exp="Pulses faster than five beats per breath show heat, and the more beats the stronger the heat; the number the text gives for 'heat that is not exhausted' (ཚ་བ་མི་ཟད་པ) could not be confirmed (7, 8, 9 or 10 are all offered).",
      flaw="Key left for the Drungtsho; the stem wording may also hide a printing error (དངོས་འཛིན for ངོས་འཛིན)."),
 dict(key='mcq-25', ans=None, conf='low', src=[],
      exp="Samphel Norbu in the morning, Dali 18 at noon and Agar 20 in the evening suggest a rlung / heart-rlung or nerve disorder (Agar 20 and Samphel Norbu are rlung and nerve medicines), but the Bhutan Sowa Rigpa disease-code list was not available, so the code cannot be chosen.",
      flaw="Disease code list not available; key left for the Drungtsho."),
 dict(key='mcq-26', ans=0, conf='low', src=[TXT],
      exp="Food and drink that disturb the blood, untimely daytime sleep or idle sitting, and at times hard strenuous work are the causes the text gives for gout (དྲེག་ནད), which arises from blood and rlung.",
      flaw="Arthritis (གྲུམ་བུ) has a similar cause list; Drungtsho must confirm."),
 dict(key='mcq-28', ans=1, conf='low', src=[TXT],
      exp="Pain in the lungs and upper chest, yellow tongue, poor sleep at night and craving for cool food are signs of bile (mkhris pa) having entered the lungs (གློ་ལ་ཞུགས་པ).",
      flaw="Drungtsho must confirm against the list of bile-in-organ signs."),
 # Case I (group me-technical-3-tradmed2019-case1), pos 1-6
 dict(key=f'{G}-1', conf='low', src=[TXT],
      model=("Fill the prescription form (one attached to the paper) for Ap Tshultrim, 60, male, date of visit, registration no. 0001.\n"
             "1.1 Diagnosis: weak digestive heat (ཕོ་བའི་མེ་དྲོད་ཆུང་བ) with poor nutrient essence - a cold bad kan disorder leading to pale oedema (སྐྱ་རྦབ-type disorder: swollen face and feet, pale conjunctiva, palpitations, weakness). Write the matching Sowa Rigpa disease code in the code box (from the Bhutan code list).\n"
             "1.2 Three doses a day: morning a warming decoction for digestive heat, noon a digestive powder/pill (e.g. སེ་འབྲུ་ལྔ་པ Seldru 5 or ཞི་བྱེད་དྲུག་པ Zhijed 6), evening a pill for the nutrient essence and rlung (e.g. Agar 20) - names as in the Menjong Sorig formulary.\n"
             "1.3 Morning decoction: name, amount (e.g. one spoon / 3 g), boil in 2 cups of water down to 1 cup, drink warm before breakfast, for 7 days.\n"
             "1.4 Evening 'bzi sman' (potent pill): name, number of pills per dose, mark it clearly as a bzi sman as the dispensary requires, how to take it (crushed, with warm water, after dinner), warning not to exceed the dose, number of days.\n"
             "1.5 Cough syrup: name, one spoon three times a day after meals.\n"
             "1.6 Ointment: name, 'for external use only', where to apply (swollen feet / joints) and how often.\n"
             "Fill name, age, sex, date, CID, register no., 'referred from/to' boxes and sign as Drungtsho."),
      kp=[dict(point='1.1 correct diagnosis (weak digestive heat / cold bad kan, pale oedema) and correct code', marks=6),
          dict(point='1.2 three suitable medicines, morning / noon / evening', marks=6),
          dict(point='1.3 decoction written correctly: name, amount, boiling, when, days', marks=6),
          dict(point='1.4 bzi sman written and marked correctly with dose and warning', marks=6),
          dict(point='1.5 cough medicine with dose', marks=3),
          dict(point='1.6 ointment with "external use" and how to apply', marks=3)],
      flaw="Diagnosis, medicine names and the code must be set by the Drungtsho; the exact way a bzi sman is marked on the form is a Bhutan dispensary convention not confirmed here."),
 dict(key=f'{G}-2', conf='medium', src=[TXT],
      model="By the text's three ages: up to 16 a child, from 16 to 70 an adult (prime of life, དར་མ), above 70 old. Ap Tshultrim is 60, so he is in the adult/prime age (ན་ཚོད་དར་མ), though close to old age.",
      kp=[dict(point='names the age group: adult / prime (དར་མ)', marks=1), dict(point='gives the text limits (16 to 70)', marks=1)],
      flaw="Check whether the paper expects the rlung-dominant 'old age' reading for 60."),
 dict(key=f'{G}-3', conf='low', src=[TXT],
      model="ཁ་མངལ means the mouth has no taste for food: loss of appetite and a dislike of food, so the patient cannot eat (from weak digestive heat and bad kan).",
      kp=[dict(point='loss of appetite / no taste in the mouth', marks=1), dict(point='so he cannot eat / dislikes food', marks=1)],
      flaw="The word is not in the DDC pocket dictionary; meaning from medical usage."),
 dict(key=f'{G}-4', conf='medium', src=[TXT],
      model=("To protect his digestive heat: eat warm, light, freshly cooked and easily digested food in small amounts at regular times; use warming spices (ginger, black pepper, long pepper) and rock salt; drink boiled warm water; good foods are mutton, old grains, rice soup, honey; avoid cold, raw, stale, heavy and oily food, curd, cold water, too much tea and over-eating; do not sleep in the day; keep the body warm and take light exercise; limit alcohol and meat craving."),
      kp=[dict(point='warm, light, freshly cooked food', marks=1), dict(point='small meals at regular times, no over-eating', marks=1),
          dict(point='warming spices / boiled warm water', marks=1), dict(point='avoid cold, raw, stale, heavy, oily food and cold drinks', marks=1),
          dict(point='behaviour: no day sleep, keep warm, light exercise', marks=1)]),
 dict(key=f'{G}-5', conf='medium', src=[TXT, SB],
      model=("The text gives three methods of examination: (1) looking (བལྟ): tongue, urine, complexion and eyes - e.g. pale tongue and conjunctiva, whitish urine with little smell and steam in cold disease; (2) touching (རེག): pulse reading at the wrist, checking for a slow, weak, sunken pulse in cold disorders; also touching swollen feet and face; (3) asking (དྲི): the causes (diet, behaviour), the onset and time, where it hurts, the signs, what helps and what makes it worse (e.g. warm food helps), and earlier treatment (he took allopathic medicine for a long time without benefit)."),
      kp=[dict(point='names the three methods: looking, touching, asking', marks=2), dict(point='looking: tongue, urine, eyes/complexion described', marks=2),
          dict(point='touching: pulse reading (and palpation)', marks=2), dict(point='asking: causes, onset, location, signs, what helps/harms', marks=2)]),
 dict(key=f'{G}-6', conf='medium', src=[TXT],
      model="His digestive heat is weak, so food is not ripened into good nutrient essence; the essence is not refined into blood, so blood becomes scanty (pallor, like anaemia). Cold bad kan increases, and its white colour shows: the red lustre of the conjunctiva fades and turns white.",
      kp=[dict(point='weak digestive heat: food not turned into nutrient essence', marks=1), dict(point='essence not turned into blood - blood scanty', marks=1),
          dict(point='cold bad kan increases: pale/white colour of the eyes', marks=1)]),
]
for a in A:
    if 'kp' in a:
        a.setdefault('model', '')
order = ['key', 'ans', 'exp', 'model', 'kp', 'conf', 'src', 'flaw']
out = [{k: a[k] for k in order if k in a} for a in A]
json.dump(out, open('/tmp/claude-0/-home-user/0bd4e93e-965e-5d59-8f92-3f48621e7a2f/scratchpad/t3_2019c/tm_answers.json', 'w'), ensure_ascii=False, indent=1)
from collections import Counter
print(len(out), Counter(a['conf'] for a in out), sum(1 for a in out if 'ans' in a and a['ans'] is None))
case_marks = [30, 2, 2, 5, 8, 3]
for a, m in zip([a for a in out if 'kp' in a], case_marks):
    assert sum(p['marks'] for p in a['kp']) == m, (a['key'], m)

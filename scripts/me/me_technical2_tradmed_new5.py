"""ME Technical Paper II (General Subject Knowledge), TRADITIONAL MEDICINE (Sowa Rigpa): NEW questions, batch 5.
Written by Claude in its own words from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (Explanatory Tantra
chapters 4-7: vital points and pores, body characteristics, body functions and divisions, signs of death), PDF pages 61-112.
Every question is answerable from the passage cited in its explanation. All are drafts: a Drungtsho MUST check before publishing.
"""
import os, random, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical2_common.py"))
RUBRIC = _c["RUBRIC"]
BATCH = "ME Paper II (Technical, Traditional Medicine): new questions, batch 5"
GROUP_TAG = "tmnew5"
PAPER = "me-technical-2"
SUBJECT = "general-subject-knowledge"
SUBJECT_GROUP = "traditional-medicine"
MIN_WORDS = 0
ADDS_TO_PAPER = True
GROUP_TIMING = {"duration": 90, "reading": 15, "max_marks": 100}
SOURCE = {"title": "Merit Guide new questions", "year": None, "url": None}
PATTERN = [
    {"title": "Section Ka, Q1: Multiple choice (སྡེ་ཚན་ཀ)", "type": "mcq", "count": 55, "marks_each": 1, "answer_any": None},
    {"title": "Section Ka, Q2-Q4: Fill in, true or false, matching", "type": "short_answer", "count": 3, "marks_each": 5, "answer_any": None},
    {"title": "Section Kha: Written questions, 3 marks each (སྡེ་ཚན་ཁ)", "type": "descriptive", "count": 6, "marks_each": 3, "answer_any": None},
    {"title": "Section Kha: Written questions, 4 marks each (སྡེ་ཚན་ཁ)", "type": "descriptive", "count": 3, "marks_each": 4, "answer_any": None},  # 2025 paper: Q1, Q2, Q6 = 4 marks
]
TOPIC = "Traditional Medicine: general subject knowledge"
ISS = ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder's reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"]
D = []
def q(stem, right, wrong, exp):
    D.append((stem, right, wrong, exp))


SRC = "Source: Tsawa_do_and_druba_lue PDF p."
def r(n):
    return " " + SRC + str(n)

# ---- Chapter 4: vital points (gnad) and pores
q("ལུས་ཀྱི་ཚིལ་གྱི་གནད་ག་ཚད་ཡོད་ག།","༨",["༦","༡༤","༡༨"],"The book lists 8 fat vital points (2 in the trunk, 6 in the limbs)." + r(61))
q("ལུས་ཀྱི་རུས་པའི་གནད་ག་ཚད་ཡོད་པར་བཤད་ག།","༣༢",["༣༠","༤༥","༡༤"],"Bone vital points: 32 (head 14, neck 5, trunk 7, limbs 6)." + r(61))
q("ལུས་ཀྱི་རྒྱུས་པའི་གནད་ག་ཚད་ཡོད་ག།","༡༤",["༨","༡༣","༣༢"],"The book gives 14 sinew (rgyus) vital points." + r(61))
q("ལུས་ཀྱི་དོན་སྣོད་ཀྱི་གནད་ག་ཚད་ཡོད་ག།","༡༣",["༥","༨","༡༤"],"The organ vital points are 13: five solid and six hollow organs plus the white and black fat sheaths." + r(61))
q("ལུས་ཀྱི་རྩའི་གནད་ག་ཚད་ཡོད་པར་བཤད་ག།","༡༩༠",["༡༠༩","༢༡༢","༩༠"],"The book counts 190 channel vital points (193 in another reckoning)." + r(61))
q("ལུས་ཀྱི་ཤའི་གནད་ག་ཚད་ཡོད་པར་བཤད་ག།","༤༥",["༡༨","༣༢","༡༤"],"The book counts 45 flesh vital points (51 in another reckoning)." + r(61))
q("གནད་ཀྱི་རྣམ་གྲངས་ཧྲིལ་པོ་ག་ཚད་ཨིན་ན།","༣༠༢",["༣༢༠","༣༣༢","༡༥༦"],"Total vital points 302 (head 62 + neck 33 + trunk 95 + limbs 112)." + r(63))
q("གནད་ཀྱི་གནས་ས་བཞི་ནང་ གནད་ཆེས་མང་ཤོས་ཡོད་ས་འདི་ག་འདི་ཨིན་ན།","ཡན་ལག་བཞི།",["མགོ་བོ།","སྐེ།","བྱང་ཁོག"],"The four limbs hold the most (112) vital points." + r(63))
q("རབ་ཏུ་གཉན་པའི་གནད་ག་ཚད་ཡོད་ག།","༩༦",["༤༩","༡༥༧","༣༠"],"96 vital points are classed as most dangerous (rab gnyan)." + r(64))
q("འབྲིང་དུ་གཉན་པའི་གནད་ག་ཚད་ཡོད་ག།","༤༩",["༩༦","༡༥༧","༣༢"],"49 vital points are classed as moderately dangerous." + r(64))
q("རབ་ཏུ་གཉན་པའི་གནད་ལུ་མཚོན་གྱིས་ཆོད་པའི་ཚེ་ འབྲས་བུ་ག་དེ་སྦེ་འབྱུང་ག།","སྨན་པ་མཁས་པས་ཀྱང་བཅོས་མི་ཚུགས་པར་སྲོག་འདོར།",["སྨན་པ་ཀུན་གྱིས་གསོ་ཚུགས།","སྨན་པ་མཁས་པས་བཅོས་ཚུགས།","རྨ་ཁ་སླ་པོར་སོས།"],"Cuts at the most dangerous points kill even if a skilled physician treats them." + r(64))
q("འབྲིང་དུ་གཉན་པའི་གནད་ལུ་མཚོན་གྱིས་གཙེས་པའི་ཚེ་ ག་དེ་སྦེ་ཨིན་ན།","སྨན་པ་མཁས་པས་བཅོས་ཚུགས་ཀྱང་ མི་མཁས་པས་བཅོས་ན་མི་འཚོ།",["སྨན་པ་ག་ཅིག་གིས་ཀྱང་བཅོས་མི་ཚུགས།","སྨན་པ་ཀུན་གྱིས་བདེ་སླ་པོར་གསོ་ཚུགས།","སྨན་པ་མི་དགོ་པར་རང་སོས།"],"Medium points: skilled doctors can cure, unskilled ones cannot save the patient." + r(64))

q("ནང་གི་རྒྱུ་ལམ་བུ་ག་ནང་ རྒྱུ་སྲང་ཚུ་ག་ཚད་ལུ་ངེས་ཏེ་གནས་པ་ཨིན་ན།","༡༣",["༧","༩","༡༢"],"Inner pores/channels are counted as 13 (life-wind channel, seven constituent paths, three excretion paths, water and food paths)." + r(65))
q("ནང་གི་བུ་གའི་ནང་ ལུས་ཟུངས་རྒྱུ་བའི་བུ་ག་ག་ཚད་ཡོད་ག།","༧",["༣","༥","༡༣"],"Seven pores for the constituents: stomach to liver (essence), liver to flesh (blood), and so on to semen." + r(65))
q("སྐྱེས་པའི་ཕྱིའི་བུ་ག་ག་ཚད་ཨིན་ན།","༩",["༧","༡༠","༡༢"],"Men have 9 outer pores (7 in the head, 2 in the secret place)." + r(65))
q("མགོ་བོ་ལུ་ཡོད་པའི་ཕྱིའི་བུ་ག་ག་ཚད་ཨིན་ན།","༧",["༥","༦","༩"],"Head pores: 2 eyes, 2 nostrils, 2 ears and the mouth = 7." + r(65))
q("བུད་མེད་ལུ་ཕྱིའི་བུ་ག་ག་ཚད་ཨིན་ན།","༡༢",["༩","༡༠","༡༤"],"Women have 3 more (womb and two breast-milk openings) = 12." + r(65))
q("བུ་གའི་དབྱིབས་ཚུ་ཤིང་ངམ་མེ་ཏོག་གི་ལོ་མའི་རྒྱབ་ཀྱི་ག་འདི་དང་འདྲ་ག།","རྩའི་རི་མོ།",["ཆུ་རྒྱུན་གྱི་རླབས།","སྐྲའི་ཚོགས།","མཚོན་གྱི་མཇུག"],"Pores are round or thick, thin or long and branch like the veins on the back of a leaf." + r(65))
q("བུ་ག་འཁྲུགས་པའི་རྒྱུ་ཚུ་ག་འདི་ཨིན་ན།","ཟས་དང་སྤྱོད་ལམ་མི་མཐུན་པ་བསྟེན་པ།",["ཟས་ཚད་ལྡན་བསྟེན་པ།","ཉིན་རེ་ཁྲུས་བྱེད་པ།","དུས་ལུ་གཉིད་ལོག་པ།"],"Incompatible diet and behaviour harm the pores and cause disease." + r(65))
q("བུ་ག་འཁྲུགས་པའི་ཚེ་ དྭངས་མ་དང་དྲི་མ་ཚུ་ལུ་ ག་དེ་སྦེ་འབྱུང་ག།","མང་དུ་འབྱུང་བའམ་འགགས་པའམ་ལམ་གཞན་དུ་འགྲོ།",["ཆ་མཉམ་དུ་རང་གནས་ལུ་གནས།","རྟག་ཏུ་ཉུང་དུ་རང་འགྲོ།","འཕེལ་བ་ཅིག་བཞིན་དུ་མི་འགྱུར།"],"Disturbed pores make the constituents and excretions too many, blocked or flow the wrong way." + r(66))
q("བུ་གའི་རྒྱུ་ལམ་དག་པའི་ཡོན་ཏན་ག་འདི་ཨིན་ན།","ལུས་འདི་གནས་སྐབས་ལུ་བདེ་བར་འགྱུར།",["ནད་རྣམས་མང་དུ་འབྱུང་།","ལུས་ཟུངས་འགགས།","ཚེ་ཐུང་དུ་འགྱུར།"],"When pores are clear and unharmed the body stays well." + r(66))

# ---- Chapter 5: body characteristics
q("ལུས་ཀྱི་མཚན་ཉིད་རྣམ་པ་གཉིས་སུ་བཤད་མི་འདི་ག་འདི་ཨིན་ན།","གནོད་བྱ་ཁམས་དང་གནོད་བྱེད་ཉེས་པ།",["ཟས་དང་སྤྱོད་ལམ།","རྩ་དང་རྒྱུས་པ།","རྒྱུ་དང་འབྲས་བུ།"],"The body's characteristics are of two kinds: what is harmed (the constituents) and what harms (the three nyes-pa)." + r(66))
q("ལུས་ཟུངས་བདུན་ནང་ མི་ཚུད་མི་འདི་ག་འདི་ཨིན་ན།","བཤང་བ།",["ཤ།","རུས་པ།","རྐང་མར།"],"Faeces is one of the three excretions, not of the seven constituents." + r(67))
q("ལུས་ཀྱི་གཅི་བཤང་རྔུལ་གསུམ་དང་མི་མཚུངས་པའི་འདི་ག་འདི་ཨིན་ན།","ཚིལ།",["བཤང་བ།","གཅི་བ།","རྔུལ།"],"The three excretions are faeces, urine and sweat; fat is a constituent." + r(67))
q("ཁྲག་གི་ལས་ག་འདི་ཨིན་ན།","ལུས་བརླན་པར་བྱེད་ཅིང་སྲོག་འཚོ་བ།",["ལུས་ཀུན་སྣུམ་པར་བྱེད་པ།","ལུས་ཀྱི་ཕྱི་ནང་གཡོགས་པ།","ལུས་ཀྱི་རྟེན་བྱེད་པ།"],"Blood moistens the body and sustains life." + r(68))
q("ཤའི་ལས་ག་འདི་ཨིན་ན།","ལུས་ཀྱི་ཕྱི་ནང་བར་གསུམ་ཁེབས་པ།",["ལུས་བརླན་པར་བྱེད་པ།","ལུས་ཀུན་སྣུམ་པར་བྱེད་པ།","བཅུད་ཁུ་བར་འགྱུར་བ།"],"Flesh covers the body outside, inside and between." + r(68))
q("ཚིལ་གྱི་ལས་ག་འདི་ཨིན་ན།","ལུས་ཀྱི་ཆ་ཤས་ཀུན་སྣུམ་པར་བྱེད་པ།",["ལུས་ཀྱི་རུས་རྟེན་བྱེད་པ།","ལུས་ཀྱི་པགས་པ་མཉེན་པ།","ལུས་ཀྱི་ཁྲག་སྐྱེད་པ།"],"Fat lubricates all parts of the body." + r(68))
q("རུས་པའི་ལས་ག་འདི་ཨིན་ན།","ཤའི་ལུས་འདི་ཉིད་གཙོ་བོར་རྟེན་པ།",["ལུས་ཀུན་སྣུམ་པར་བྱེད་པ།","ལུས་ཀྱི་བརླན་ཆ་སྐྱེད་པ།","མངལ་འཛིན་བྱེད་པ།"],"Bone chiefly supports the fleshy body." + r(68))
q("རྐང་མར་གྱི་ལས་ག་འདི་ཨིན་ན།","བཅུད་ཆེན་པོ་ཁུ་བར་འགྱུར་བར་བྱེད་པ།",["ཤ་ལུ་ཁེབས་པ།","ལུས་ཀུན་སྣུམ་པར་བྱེད་པ།","པགས་པ་མཉེན་པ།"],"Marrow turns into the great essence, the semen." + r(68))
q("ཁུ་བའི་ལས་ག་འདི་ཨིན་ན།","ལུས་ལུ་མདངས་སྟེར་ཞིང་མངལ་འཛིན་པ།",["ཟས་སྐོམ་འཇུ་བ།","ལུས་ཀྱི་རུས་པ་རྟེན་པ།","ཤ་གཡོགས་པ།"],"Semen gives the body lustre and holds the embryo." + r(68))
q("རྔུལ་གྱི་ལས་ག་འདི་ཨིན་ན།","པགས་པ་མཉེན་པར་བྱེད་ཅིང་བ་སྤུའི་སྒོ་བརྟན་པ།",["ནང་ཁྲོལ་གྱི་སྙིགས་མ་རྟེན་པ།","སྙིགས་མ་སླ་བ་འདྲུལ་འབྱིན་པ།","ཁྲག་སྐྱེད་པ།"],"Sweat softens the skin and keeps the hair pores open and firm." + r(68))
q("དྭངས་མའི་ལས་ག་འདི་ཨིན་ན།","ལུས་ཟུངས་གཞན་དྲུག་ཁྱད་པར་དུ་ཁྲག་འཕེལ་བར་བྱེད།",["དྲི་མ་གསུམ་རྟེན་པར་བྱེད།","པགས་པ་མཉེན་པར་བྱེད།","ཟས་སྙིགས་མ་འཇུ་བར་བྱེད།"],"Essence increases the other six constituents, especially blood." + r(68))

q("མེ་དྲོད་ཟེར་མི་འདི་ མཁྲིས་པ་རིགས་ལྔ་ནང་ ག་འདི་ལུ་བཤད་ག།","འཇུ་བྱེད་མཁྲིས་པ།",["མདངས་སྒྱུར་མཁྲིས་པ།","སྒྲུབ་བྱེད་མཁྲིས་པ།","མཐོང་བྱེད་མཁྲིས་པ།"],"Digestive heat (me-drod) is called the digestive bile, first of the five biles." + r(68))
q("མེ་དྲོད་སྟོབས་ལྡན་པའི་ཡོན་ཏན་ག་འདི་ཨིན་ན།","ནད་མེད་ཅིང་གཟི་མདངས་དང་ཚེ་འཕེལ།",["ཟས་མ་སྨིན་པ་ཕྱིར་འབྱུང་།","ལྟོ་བ་སྦོ་ཞིང་འཚིངས།","ལུས་ཟུངས་མི་འཕེལ།"],"Strong digestive heat gives health, vigour, lustre and long life." + r(68))
q("མེ་དྲོད་འདི་ ཕོ་བའི་ནང་ གནས་གང་ལུ་གནས་ག།","ཞུ་བ་དང་མ་ཞུ་བའི་མཚམས།",["ཚིལ་དང་རུས་པའི་མཚམས།","སྙིང་དང་མཆིན་པའི་བར།","མགོ་བོའི་ནང་།"],"Digestive heat stays in the stomach at the border between digested and undigested food." + r(69))
q("མེ་དྲོད་བསྲུང་བའི་ཕྱིར་ ཟས་སྤྱོད་ག་འདི་བསྟེན་དགོ་ག།","ཡང་ཞིང་དྲོ་བའི་ཟས་སྐོམ་སྤྱོད་ལམ།",["ལྕི་ཞིང་གྲང་བའི་ཟས་སྐོམ།","རྩུབ་ཅིང་བསིལ་བའི་ཟས་སྐོམ།","སྣུམ་ཅིང་བསིལ་བའི་ཟས་སྐོམ།"],"Light and warm food, drink and conduct protect the digestive heat." + r(69))
q("ཟས་སྐོམ་ཟོས་པ་ན་ ཐོག་མར་ཟས་སྐོམ་ལྟོ་བར་བཅུག་མི་རླུང་ག་འདི་ཨིན་ན།","སྲོག་གི་རླུང་།",["ཐུར་སེལ་རླུང་།","ཁྱབ་བྱེད་རླུང་།","མེ་མཉམ་རླུང་།"],"The life wind pushes the food and drink into the stomach." + r(69))
q("ལྟོ་བར་ཟས་ཀྱི་གོང་བུ་བཤིག་མི་འདི་ག་འདི་ཨིན་ན།","སྐོམ་གྱི་ཆ་ཤས།",["སྣུམ་པའི་རང་བཞིན།","མེ་མཉམ་རླུང་།","འཇུ་བྱེད་མཁྲིས་པ།"],"The liquid part breaks up the lumps of food; the oily part softens it." + r(69))
q("འཇུ་བྱེད་མེའི་རང་བཞིན་བུས་ཏེ་ ཕོ་བའི་ནང་ཟས་བསྐོལ་མི་རླུང་ག་འདི་ཨིན་ན།","མེ་དང་མཉམ་པའི་རླུང་།",["སྲོག་འཛིན་རླུང་།","གྱེན་རྒྱུ་རླུང་།","ཐུར་སེལ་རླུང་།"],"The fire-accompanying wind fans the digestive bile so it cooks the food like a medicine decoction." + r(69))
q("ཟས་འཇུ་བའི་ཚེ་ ཐོག་མར་ཟས་མྱག་པར་བྱེད་མི་ཉེས་པ་ག་འདི་ཨིན་ན།","བད་ཀན་མྱག་བྱེད།",["འཇུ་བྱེད་མཁྲིས་པ།","མེ་མཉམ་རླུང་།","མདངས་སྒྱུར་མཁྲིས་པ།"],"First, phlegm (the myag-byed type) grinds the food." + r(70))
q("ཟས་འཇུ་བའི་དང་པོའི་རིམ་པ་ལུ་ རོ་གང་ཤས་ཆེ་བར་འགྱུར་ག།","མངར་བ།",["སྐྱུར་བ།","ཁ་བ།","ཚ་བ།"],"After the first stage the taste is sweet." + r(70))
q("ཟས་འཇུ་བའི་བར་ཆའི་རིམ་པ་ལུ་ མཁྲིས་པས་བཞུས་པའི་རོ་ག་འདི་ཨིན་ན།","སྐྱུར་བ།",["མངར་བ།","ཁ་བ།","ལན་ཚྭ།"],"After the middle stage (digestive bile) the taste is sour." + r(70))
q("ཟས་འཇུ་བའི་མཐའ་མའི་རིམ་པ་ལུ་ དྭངས་སྙིགས་ཕྱེ་བའི་ཚེ་ རོ་ག་འདི་ལུ་འགྱུར་ག།","ཁ་བ།",["མངར་བ།","སྐྱུར་བ།","ཚ་བ།"],"At the last stage the taste turns bitter (kha-ba), which in turn generates wind." + r(70))
q("ཟས་ཀྱི་སྙིགས་མ་སླ་བ་ག་འདི་ལུ་འགྱུར་ག།","གཅི་བ།",["བཤང་བ།","རྔུལ།","ཁྲག"],"The refined waste becomes urine, the coarse waste faeces." + r(71))
q("ཟས་ཀྱི་དྭངས་མ་ཁྲག་ཏུ་འགྱུར་མི་ གནས་ག་འདི་ཨིན་ན།","མཆིན་པ།",["སྙིང་།","མཁལ་མ།","ཕོ་བ།"],"Essence reaches the liver and becomes blood there." + r(71))
q("ཁྲག་གི་རྗེས་ལུ་ ལུས་ཟུངས་ག་འདི་ལུ་འགྱུར་ག།","ཤ།",["ཚིལ།","རུས་པ།","རྐང་མར།"],"Blood becomes flesh." + r(71))
q("ཚིལ་ལས་ལུས་ཟུངས་ག་འདི་ལུ་འགྱུར་ག།","རུས་པ།",["ཤ།","རྐང་མར།","ཁུ་བ།"],"Fat becomes bone." + r(71))
q("རུས་པ་ལས་ལུས་ཟུངས་ག་འདི་འཕེལ་ག།","རྐང་མར།",["ཁུ་བ།","ཚིལ།","ཁྲག"],"Bone becomes marrow, and marrow becomes semen." + r(71))
q("ཟས་ཀྱི་དྭངས་མ་ལས་ ལུས་ཟུངས་བདུན་པ་ཁུ་བའི་བར་དུ་འགྱུར་ནི་ལུ་ ཞག་ག་ཚད་ལེན་ག།","ཞག་དྲུག",["ཞག་གསུམ།","ཞག་བདུན།","ཞག་བཅུ།"],"Roughly six days: one stage per day." + r(72))
q("ཟས་ཟོས་པའི་ཞག་དང་པོ་ལུ་ དྭངས་མ་ག་འདི་ལུ་འགྱུར་ག།","ཁྲག",["ཤ།","ཚིལ།","རུས་པ།"],"Day 1 becomes blood, day 2 flesh, day 3 fat, day 4 bone, day 5 marrow, day 6 semen." + r(72))
q("ལུས་ཟུངས་བདུན་པ་ཁུ་བའི་ཡང་དྭངས་མཐར་ཕྱིན་པ་འདི་ག་འདི་ཟེར་ག།","མདངས།",["སྟོབས།","དྲོད།","སྙིགས་མ།"],"The finest essence of semen is lustre (mdangs); it rests in the heart, pervades the body and gives long life." + r(72))
q("རུས་པའི་སྙིགས་མ་ག་འདི་ཨིན་ན།","སོ་དང་སེན་མོ་དང་བ་སྤུ།",["ཞག་དང་རྔུལ།","མིག་དང་རྣ་བའི་དྲི་མ།","ཕོ་བའི་བད་ཀན།"],"Waste of bone: teeth, nails and body hair." + r(72))

# ---- Chapter 5 (cont.): the three nyes-pa
q("གནོད་བྱེད་ཉེས་པའི་རྣམ་པ་ལ་དབྱེ་བ་ལ་སོགས་པ་ ག་ཚད་ལས་བཤད་ག།","༨",["༣","༥","༧"],"The harmful nyes-pa is explained under 8 headings (division, formation in the womb, nature, digestive heat, abdomen, location, function, characteristics)." + r(73))
q("རླུང་གི་རྒྱུ་ཡུན་རིང་པོ་ག་འདི་ཨིན་ན།","འདོད་ཆགས།",["ཞེ་སྡང་།","གཏི་མུག","ང་རྒྱལ།"],"The three poisons as causes: desire for wind, hatred for bile, ignorance for phlegm." + r(73))
q("བད་ཀན་གྱི་རྒྱུ་ག་འདི་ཨིན་ན།","གཏི་མུག",["འདོད་ཆགས།","ཞེ་སྡང་།","ཕྲག་དོག"],"Ignorance (gti-mug) is the cause of phlegm." + r(73))
q("བད་ཀན་གྱི་གཉེན་པོ་སྨན་གྱི་རིགས་ག་འདི་ཨིན་ན།","མེ་སྨན།",["ས་སྨན།","ཆུ་སྨན།","རླུང་སྨན།"],"The antidotes are earth medicine, water medicine and fire medicine, in order for wind, bile and phlegm." + r(73))
q("རླུང་རིགས་ལྔ་ནང་ མི་ཚུད་མི་འདི་ག་འདི་ཨིན་ན།","འཇུ་བྱེད།",["སྲོག་འཛིན།","ཁྱབ་བྱེད།","ཐུར་སེལ།"],"The five winds: life-sustaining, ascending, pervading, fire-accompanying, downward-clearing. 'Digestive' is a bile." + r(74))
q("མཁྲིས་པ་རིགས་ལྔ་ནང་ མི་ཚུད་མི་འདི་ག་འདི་ཨིན་ན།","ཁྱབ་བྱེད།",["འཇུ་བྱེད།","མདངས་སྒྱུར།","མཐོང་བྱེད།"],"The five biles: digestive, colour-changing, accomplishing, seeing, complexion-clearing. 'Pervading' is a wind." + r(74))
q("བད་ཀན་རིགས་ལྔ་ནང་ མི་ཚུད་མི་འདི་ག་འདི་ཨིན་ན།","སྒྲུབ་བྱེད།",["རྟེན་བྱེད།","མྱག་བྱེད།","ཚིམ་བྱེད།"],"The five phlegms: supporting, grinding, experiencing, satisfying, connecting. 'Accomplishing' is a bile." + r(74))
q("ལུས་ཀྱི་རྒྱུ་གཙོ་བོ་ཐོག་མར་ཆགས་པའི་སྐབས་ ག་འདི་ཨིན་ན།","ཕའི་ཁུ་བ་དང་མའི་ཁྲག",["ཕའི་ཁྲག་དང་མའི་ཁུ་བ།","ཟས་ཀྱི་དྭངས་མ་དང་ཆུ།","སྲོག་རླུང་དང་མེ་དྲོད།"],"The body first forms from the father's semen and the mother's blood, which hold the three nyes-pa." + r(74))
q("ལུས་ཀྱི་རང་བཞིན་དབྱེ་བ་ག་ཚད་ཡོད་ག།","༧",["༣","༥","༩"],"Seven constitutions: three pure, three of two combined, and one of all three." + r(82))
q("རླུང་ཤས་ཆེ་བའི་མིའི་ལུས་བོངས་ག་དེ་སྦེ་ཨིན་ན།","ཆུང་བ།",["ཆེན་པོ།","འབྲིང་པོ།","ཧ་ཅང་ཆེན་པོ།"],"Wind constitution: small body; bile medium; phlegm large." + r(74))
q("བད་ཀན་ཤས་ཆེ་བའི་མིའི་ལུས་བོངས་ག་དེ་སྦེ་ཨིན་ན།","ཆེན་པོ།",["ཆུང་བ།","འབྲིང་པོ།","ཧ་ཅང་ཆུང་བ།"],"Phlegm constitution gives a large body." + r(74))
q("རང་བཞིན་བདུན་ནང་ ཡོན་ཏན་མཆོག་ཏུ་གྱུར་པ་འདི་ག་འདི་ཨིན་ན།","ཉེས་པ་གསུམ་ག་འདུས་པ།",["རླུང་རྐྱང་པ།","མཁྲིས་པ་རྐྱང་པ།","རླུང་མཁྲིས་ལྡན།"],"The constitution with all three combined has the best qualities and is the most excellent." + r(84))
q("རང་བཞིན་རྐྱང་པ་གསུམ་ནང་ མཆོག་ཏུ་བཤད་མི་འདི་ག་འདི་ཨིན་ན།","བད་ཀན།",["རླུང་།","མཁྲིས་པ།","ཆ་མཉམ་ཅིག་མེད།"],"Among the three pure types the phlegm type is called the best, then bile, then wind." + r(84))
q("ཤ་སྐེམ་ལ་མདོག་སྔོ་ཞིང་སྨྲ་བ་མང་བའི་མི་འདི་ མཚན་ཉིད་གང་གི་ཨིན་ན།","རླུང་།",["མཁྲིས་པ།","བད་ཀན།","ཆ་མཉམ།"],"A thin, bluish, talkative person with joints that creak is of wind constitution." + r(83))
q("སྐྲ་དང་ལུས་མདོག་སེར་ལ་བློ་རྣོ་ཞིང་ང་རྒྱལ་ཆེ་བའི་མི་འདི་ མཚན་ཉིད་གང་གི་ཨིན་ན།","མཁྲིས་པ།",["རླུང་།","བད་ཀན།","ཆ་མཉམ།"],"Strong thirst and hunger, yellow hair and skin, sharp mind, pride and much sweat describe the bile type." + r(83))
q("ཤ་རྒྱས་ཤིང་ཚེ་རིང་ནོར་མང་ལ་གཉིད་མཐུག་པའི་མི་འདི་ མཚན་ཉིད་གང་གི་ཨིན་ན།","བད་ཀན།",["རླུང་།","མཁྲིས་པ།","རླུང་མཁྲིས།"],"A cool body, plump, pale, long-lived, wealthy, sleeping deeply and enduring hunger and thirst is the phlegm type." + r(83))
q("མཁྲིས་པའི་རང་བཞིན་ཅན་ལུ་མཚན་ཉིད་མཐུན་པའི་སེམས་ཅན་ག་འདི་ཨིན་ན།","སྟག་དང་སྤྲེའུ།",["སེང་གེ་དང་གླང་པོ་ཆེ།","བྱ་རྒོད་དང་ཁྭ།","ར་དང་ལུག"],"Bile type resembles the tiger and the monkey (also the yaksha and the cat)." + r(83))
q("རླུང་གི་རང་བཞིན་ཅན་ལུ་མཚན་ཉིད་མཐུན་པའི་སེམས་ཅན་ག་འདི་ཨིན་ན།","བྱ་རྒོད་དང་ཁྭ།",["སྟག་དང་སྤྲེའུ།","སེང་གེ་དང་གླང་པོ་ཆེ།","བ་ལང་དང་རྟ།"],"Wind type resembles the vulture and the crow (also dog and jackal)." + r(83))
q("བད་ཀན་གྱི་རང་བཞིན་ཅན་ལུ་མཚན་ཉིད་མཐུན་པའི་སེམས་ཅན་ག་འདི་ཨིན་ན།","སེང་གེ་དང་གླང་པོ་ཆེ།",["བྱ་རྒོད་དང་ཁྭ།","སྟག་དང་སྤྲེའུ།","ཁྱི་དང་ཝ།"],"Phlegm type resembles the lion, the buffalo bull, the elephant and the garuda." + r(84))
q("མཁྲིས་པའི་རང་བཞིན་ཅན་གྱིས་ རོ་ག་འདི་དག་ལུ་ལྷག་པར་སྲེད་ག།","མངར་བ་དང་ཁ་བ་དང་བསྐ་བ་དང་བསིལ་བ།",["མངར་བ་དང་སྐྱུར་བ་དང་ཁ་བ་དང་ཚ་བ།","ཚ་བ་དང་སྐྱུར་བ་དང་བསྐ་བ་དང་རྩུབ་པ།","ལན་ཚྭ་དང་སྐྱུར་བ་དང་སྣུམ་པ་དང་ལྕི་བ།"],"Bile type craves sweet, bitter, astringent and cooling foods." + r(83))
q("བད་ཀན་གྱི་རང་བཞིན་ཅན་གྱིས་ རོ་ག་འདི་དག་ལུ་ལྷག་པར་སྲེད་ག།","ཚ་བ་དང་སྐྱུར་བ་དང་བསྐ་བ་དང་རྩུབ་པ།",["མངར་བ་དང་ཁ་བ་དང་བསྐ་བ་དང་བསིལ་བ།","མངར་བ་དང་སྐྱུར་བ་དང་ཁ་བ་དང་ཚ་བ།","ལན་ཚྭ་དང་སྐྱུར་བ་དང་སྣུམ་པ་དང་ལྕི་བ།"],"Phlegm type craves hot, sour, astringent and rough foods." + r(84))
q("ཕོ་བའི་མེ་དྲོད་ མཁྲིས་པ་འཇུ་བྱེད་སྟོབས་ཆེ་བའི་ཚེ་ ག་དེ་སྦེ་ཨིན་ན།","ཤིན་ཏུ་རྣོ་བ།",["ཆུང་བ།","རྟག་ཏུ་མཉམ་པ།","མི་སྙོམས་པ།"],"Strong digestive bile makes the stomach heat very sharp." + r(75))
q("བད་ཀན་མྱག་བྱེད་སྟོབས་ཆེ་བའི་ཚེ་ ཕོ་བའི་མེ་དྲོད་ག་དེ་སྦེ་ཨིན་ན།","ཆུང་བ།",["ཤིན་ཏུ་རྣོ་བ།","རྟག་ཏུ་མཉམ་པ།","མི་སྙོམས་པ།"],"Strong phlegm makes the stomach heat weak." + r(75))
q("ལྟོ་བ་སྲ་བའི་རྒྱུ་ག་འདི་ཨིན་ན།","རླུང་ཤས་ཆེ་བ།",["མཁྲིས་པ་ཤས་ཆེ་བ།","བད་ཀན་ཤས་ཆེ་བ།","ཉེས་པ་གསུམ་ཆ་མཉམ་པ།"],"Excess wind makes the abdomen hard (hard to purge), bile makes it soft, phlegm medium." + r(75))
q("ཉེས་པ་གསུམ་གྱི་གནས་ས་ནང་ རླུང་གི་གནས་ས་ག་འདི་ཨིན་ན།","ལྟེ་བའི་འོག་ཕྱོགས།",["སྙིང་ག་དང་ལྟེ་བའི་བར།","སྙིང་གའི་སྟེང་ཕྱོགས།","མགོ་བོ་ལས་སྟེང་།"],"Wind is seated below the navel." + r(76))
q("མཁྲིས་པའི་གནས་ས་གཙོ་བོ་ག་འདི་ཨིན་ན།","སྙིང་ག་དང་ལྟེ་བའི་བར།",["ལྟེ་བའི་འོག་ཕྱོགས།","སྙིང་གའི་སྟེང་ཕྱོགས།","རྐང་མཐིལ།"],"Bile is seated between the heart and the navel." + r(76))
q("བད་ཀན་གྱི་གནས་ས་གཙོ་བོ་ག་འདི་ཨིན་ན།","སྙིང་གའི་སྟེང་ཕྱོགས།",["ལྟེ་བའི་འོག་ཕྱོགས།","སྙིང་ག་དང་ལྟེ་བའི་བར།","རྐང་ལག"],"Phlegm is seated above the heart." + r(76))
q("རླུང་གི་ལས་ག་འདི་ཨིན་ན།","དབུགས་འབྱིན་རྔུབ་དང་ལུས་ལ་བསྐྱོད་པ།",["གཉིད་ལོག་དང་ཚིགས་འབྲེལ་བ།","བཀྲེས་སྐོམ་དང་ལུས་དྲོད།","ལུས་བརྟན་ཞིང་འཇམ་སྣུམ།"],"Wind: breathing out and in, moving the body, expelling waste, carrying the constituents and clearing the senses." + r(76))
q("མཁྲིས་པའི་ལས་ག་འདི་ཨིན་ན།","བཀྲེས་སྐོམ་དང་འཇུ་བ་དང་ལུས་དྲོད་མདངས།",["དབུགས་འབྱིན་རྔུབ་དང་འདུ་བྱེད།","གཉིད་ལོག་དང་ཚིགས་འབྲེལ།","ལུས་བརྟན་པ་དང་འཇམ་སྣུམ།"],"Bile: hunger, thirst, digestion, body heat, lustre, courage and clear intellect." + r(76))
q("བད་ཀན་གྱི་ལས་ག་འདི་ཨིན་ན།","གཉིད་ལོག་པ་དང་ཚིགས་འབྲེལ་བ་དང་བཟོད་པ།",["དབུགས་འབྱིན་རྔུབ་དང་འདུ་བྱེད།","བཀྲེས་སྐོམ་དང་ལུས་དྲོད།","སྙིང་དཔའ་དང་བློ་རྣོ་བ།"],"Phlegm: firm body and mind, sleep, linked joints, endurance, a smooth and oily body." + r(76))
q("སྲོག་འཛིན་རླུང་གི་གནས་ས་གཙོ་བོ་ག་འདི་ཨིན་ན།","སྤྱི་བོ།",["བྲང་།","སྙིང་།","ལྟེ་བ།"],"The life-sustaining wind sits at the crown of the head." + r(77))
q("གྱེན་དུ་རྒྱུ་བའི་རླུང་གི་གནས་ས་ག་འདི་ཨིན་ན།","བྲང་།",["སྤྱི་བོ།","སྙིང་།","ཕོ་བ།"],"The ascending wind sits in the chest; it helps speech, strength and memory." + r(78))
q("མེ་དང་མཉམ་པའི་རླུང་གི་གནས་ས་ག་འདི་ཨིན་ན།","ཕོ་བ།",["སྙིང་།","བྲང་།","གཞང་།"],"The fire-accompanying wind sits in the stomach and helps digestion." + r(78))
q("བད་ཀན་གྱི་མཚན་ཉིད་ག་འདི་ཨིན་ན།","སྣུམ་ཞིང་བསིལ་ལ་ལྕི་རྟུལ་འཇམ་བརྟན་འབྱར་བ།",["རྩུབ་ཅིང་ཡང་ལ་གྲང་ཕྲ་སྲ་གཡོ།","སྣུམ་རྣོ་ཚ་ཡང་དྲི་ང་འཁྲུ་གཤེར།","རྩུབ་ཅིང་ཚ་ལ་ལྕི་རྟུལ་བརྟན།"],"Phlegm: oily, cool, heavy, blunt, smooth, stable and sticky." + r(80))
q("མཁྲིས་པའི་མཚན་ཉིད་ག་འདི་ཨིན་ན།","སྣུམ་རྣོ་ཚ་ཡང་དྲི་ང་འཁྲུ་གཤེར།",["རྩུབ་ཅིང་ཡང་ལ་གྲང་ཕྲ་སྲ་གཡོ།","སྣུམ་ཞིང་བསིལ་ལ་ལྕི་རྟུལ་འཇམ་བརྟན་འབྱར།","རྩུབ་རྣོ་བསིལ་ལྕི་བརྟན།"],"Bile: oily, sharp, hot, light, foul-smelling, purging and liquid." + r(80))

# ---- Chapter 6: body functions and divisions
q("ལུས་ཀྱི་དབྱེ་བ་བཞི་ནང་ མི་ཚུད་མི་འདི་ག་འདི་ཨིན་ན།","སྐད་ཀྱི་སྒོ་ནས་དབྱེ་བ།",["རྟེན་གྱི་སྒོ་ནས་དབྱེ་བ།","ན་ཚོད་ཀྱི་སྒོ་ནས་དབྱེ་བ།","ནད་ཀྱི་སྒོ་ནས་དབྱེ་བ།"],"The four divisions are by support (sex), age, constitution and disease." + r(82))
q("ན་ཚོད་ཀྱི་སྒོ་ནས་ བྱིས་པའི་དུས་ ལོ་ག་ཚད་ཚུན་ཆད་ཨིན་ན།","༡༦",["༡༢","༢༠","༢༥"],"Childhood lasts to age 16." + r(82))
q("ན་ཚོད་ཀྱི་སྒོ་ནས་ དར་མའི་དུས་ ལོ་ག་ཚད་ཚུན་ཆད་ཨིན་ན།","༧༠",["༤༠","༥༠","༦༠"],"Growth/prime lasts to 70, then old age (on the book's reckoning of a 100-year life)." + r(82))

# ---- Chapter 7: signs of death
q("ལུས་ཀྱི་འཇིག་ལྟས་ལུ་རྣམ་པ་ག་ཚད་ཡོད་ག།","༤",["༢","༣","༥"],"Four kinds: distant, near, uncertain and certain." + r(85))
q("རིང་བའི་ལྟས་ནང་ མི་ཚུད་མི་འདི་ག་འདི་ཨིན་ན།","སྐད་ཀྱི་ལྟས།",["ཕོ་ཉའི་ལྟས།","རྨི་ལམ་གྱི་ལྟས།","རྣམ་འགྱུར་གྱི་ལྟས།"],"Distant signs: messenger, dream and change in behaviour." + r(85))
q("ནད་པའི་ཕོ་ཉ་བཟང་པོ་ འདི་ག་འདི་ཨིན་ན།","དགེ་སྦྱོང་ཡང་ན་རིགས་མཐུན་པ།",["བུད་མེད་དང་མ་ནིང་།","བོང་བུ་ལ་ཞོན་ནས་འོངས་པ།","མཚོན་ཆ་ཐོགས་པ།"],"A monk or suitable person with clean, unblemished look is a good sign." + r(86))
q("ནད་པའི་ཕོ་ཉའི་ནང་ འཆི་ལྟས་ཨིན་མི་འདི་ག་འདི་ཨིན་ན།","མཚོན་ཆ་ལག་ཏུ་ཐོགས་པ།",["གཙང་སྦྲ་དང་ལྡན་པ།","ལུས་ལ་སྐྱོན་མེད་པ།","དགེ་སྦྱོང་།"],"A messenger with weapons, afraid, rude or with ugly dress is a bad sign." + r(87))
q("སྨན་པ་ནད་པའི་གམ་དུ་འགྲོ་བ་ལུ་ མི་འོས་པའི་ཚེས་གྲངས་ག་འདི་ཨིན་ན།","ཚེས་དྲུག་དང་བཞི་དང་དགུ།",["ཚེས་གཅིག་གཉིས་གསུམ།","ཚེས་བཅུ་དང་བཅུ་གཅིག","ཚེས་བཅོ་ལྔ་དང་སུམ་ཅུ།"],"Lunar days 6, 4 and 9 are unfavourable for setting out, as are eclipses and midnight." + r(88))
q("རྨི་ལམ་གྱི་དབྱེ་བ་ག་ཚད་ཡོད་ག།","༧",["༣","༥","༡༢"],"Seven kinds of dreams (seen, heard, experienced, prayed for, imagined, to-come, disease-born)." + r(93))
q("རྨི་ལམ་བདུན་ནང་ མཐོང་བ་ལ་སོགས་པའི་དང་པོ་ལྔ་པོའི་འབྲས་བུ་ག་དེ་སྦེ་ཨིན་ན།","འབྲས་བུ་མེད་ཅིང་མི་བདེན།",["ངེས་པར་འབྱུང་།","ཉིན་པར་འབྲས་བུ་སྟོན།","འཆི་བ་ཁོ་ན་ངེས།"],"The first five kinds (seen, heard, experienced, prayed, imagined) give no result." + r(94))
q("བད་ཀན་གྱི་རྨི་ལམ་འཆར་མི་དུས་ག་འདི་ཨིན་ན།","སྲོད།",["ཐོ་རངས།","ནམ་ཕྱེད།","ཉི་གུང་།"],"Phlegm dreams are linked to evening, bile to midnight and wind to dawn." + r(95))
q("རླུང་གི་རྨི་ལམ་འཆར་མི་དུས་ག་འདི་ཨིན་ན།","ཐོ་རངས།",["སྲོད།","ནམ་ཕྱེད།","ཉི་མ་ཤར་བ།"],"Wind dreams occur near dawn." + r(95))
q("ཐོ་རངས་ཀྱི་རྨི་ལམ་ལུ་ གཉིད་གཞན་གྱིས་བར་མ་ཆོད་པར་ཡིད་ལ་གསལ་ན་ ག་དེ་སྦེ་ཨིན་ན།","འབྲས་བུ་ངེས་པར་སྟོན།",["ཐམས་ཅད་འབྲས་བུ་མེད།","ནམ་ཕྱེད་དང་འདྲ་བར་འབྲས་བུ་ཐག་རིང་།","བརྗེད་ངས་སུ་འགྱུར།"],"A clear dawn dream not interrupted by other sleep surely gives its result." + r(99))
q("བད་ཀན་གྱི་རྨི་ལམ་ཁྲོད་ལུ་ ཤས་ཆེ་བར་འཆར་མི་ག་འདི་ཨིན་ན།","ཆུ་དང་ཁ་བ་དང་ཕྱོགས་ཀུན་དཀར་པོ།",["མེ་འབར་བ་དང་གོས་དམར་པོ།","སྔོན་པོ་དང་ནམ་མཁར་འཕུར་བ།","རི་བོ་ཐོག་རྡོ་ཁྲག"],"Phlegm dreams show water, snow, white things, women, elephants, silver and pearls." + r(96))
q("མཁྲིས་པའི་རྨི་ལམ་ཁྲོད་ལུ་ ཤས་ཆེ་བར་འཆར་མི་ག་འདི་ཨིན་ན།","མེ་འབར་བ་དང་གོས་དམར་པོ་དང་སེར་པོ།",["ཆུ་དང་ཁ་བ་དང་དཀར་པོ།","སྔོན་པོ་དང་ནམ་མཁར་འཕུར་བ།","གླང་པོ་ཆེ་དང་དངུལ།"],"Bile dreams show blazing fire, red and yellow things and gold." + r(95))
q("རླུང་གི་རྨི་ལམ་ཁྲོད་ལུ་ ཤས་ཆེ་བར་འཆར་མི་ག་འདི་ཨིན་ན།","སྔོན་པོ་དང་ནག་པོ་དང་ནམ་མཁར་འཕུར་བ།",["མེ་འབར་བ་དང་གོས་དམར་པོ།","ཆུ་དང་ཁ་བ་དང་དཀར་པོ།","གསེར་དང་བཙུན་པའི་གོས་སེར་པོ།"],"Wind dreams show blue and black things, flying in the sky and riding horses." + r(95))
q("རྨི་ལམ་ན་ གཅེར་བུར་མ་ཧེ་ལ་སོགས་ཞོན་ནས་ ཕྱོགས་གང་ལུ་འགྲོ་བ་འཆི་ལྟས་ཨིན་ན།","ལྷོ།",["ཤར།","བྱང་།","ནུབ།"],"Riding naked on a buffalo, horse or donkey toward the south (Yama's place) is a sign of death." + r(96))
q("རྨི་ལམ་བཟང་པོ་ལུ་ ཕྱོགས་གང་ལུ་འགྲོ་བ་ཨིན་ན།","བྱང་ཡང་ན་ཤར།",["ལྷོ།","ནུབ་དང་ལྷོ།","ལྷོ་ཤར།"],"Going toward the north or the east in a dream is a good sign." + r(100))
q("འཆི་ལྟས་ཀྱི་རྨི་ལམ་ཨིན་མི་འདི་ག་འདི་ཨིན་ན།","སྙིང་གར་ཏཱ་ལའི་ཤིང་སྐྱེས་པ།",["ལྷ་དང་ཕ་མས་མཆོད་པ་བྱེད་པ།","ཆུ་བོ་ཆེན་པོ་བརྒལ་བ།","རི་བོ་མཐོན་པོ་ལ་འཛེག་པ།"],"A palm or thorn tree growing from the heart is a bad dream." + r(96))
q("རྨི་ལམ་བཟང་པོ་ཨིན་མི་འདི་ག་འདི་ཨིན་ན།","འབྲས་བུ་དང་བཅས་པའི་ཤིང་ལ་འཛེག་པ།",["སྤྱི་བོར་བྱ་ཚང་སྐྱེས་པ།","ཆུས་ཁྱེར་ནས་འདམ་དུ་བྱིང་པ།","གཤིན་པོ་དང་ཆང་འཐུང་བ།"],"Climbing a fruit-bearing tree is a good dream." + r(100))
q("རྨི་ལམ་ངན་པ་རྨིས་པའི་རྗེས་ལུ་ སྦྱིན་པ་དང་སྦྱིན་སྲེག་བྱས་པའི་ཕན་ཡོན་ག་འདི་ཨིན་ན།","རྨི་ལམ་ངན་པའི་འབྲས་བུ་ཆུང་བར་འགྱུར།",["རྨི་ལམ་ངན་པའི་འབྲས་བུ་ཆེ་བར་འགྱུར།","ཁྱད་པར་མེད།","ནད་འཕེལ་བར་འགྱུར།"],"Giving and fire offerings after a bad dream lessen its result." + r(94))
q("རྨི་ལམ་ངན་པ་མཐོང་བའི་རྒྱུ་མཚན་ག་འདི་ཨིན་ན།","ཡིད་འཇུག་པའི་བུ་ག་ནད་ཀྱིས་བཀག་པ།",["ཟས་ཀྱི་དྭངས་མ་རྒྱས་པ།","ལུས་ཀྱི་དྲོད་འཕེལ་བ།","སྤྱོད་ལམ་ལེགས་པར་བསྟེན་པ།"],"Bad dreams arise because disease blocks the pores in which the mind moves." + r(98))
q("ནད་མེད་པའི་མི་ཅིག་ལུ་ སྨན་པ་དང་བླ་མ་ལུ་རྒྱུ་མེད་པར་སྡང་བ་འདི་ མཚན་ཉིད་གང་གི་ཨིན་ན།","རྣམ་འགྱུར་གྱི་འཆི་ལྟས།",["རྨི་ལམ་གྱི་འཆི་ལྟས།","ཕོ་ཉའི་འཆི་ལྟས།","ཤིས་པའི་ལྟས།"],"Sudden unreasoned hatred of doctor, medicine, lama or friends is a change-of-behaviour sign." + r(101))
q("ཉི་མ་ལུ་འདུག་པའི་ཚེ་ གྲིབ་མ་མེད་པའམ་ མེ་ལོང་ནང་གཟུགས་བརྙན་མི་འཆར་བ་འདི་ག་དེ་སྦེ་ཨིན་ན།","རིང་པོ་མ་ལོན་པར་འཆི་བའི་ལྟས།",["འཚོ་བ་རིང་བའི་ལྟས།","ནད་མེད་པའི་ལྟས།","ཤིས་པའི་ལྟས།"],"No shadow in the sun or no reflection in mirror or water foretells a death soon." + r(102))
q("དཔྲལ་བའམ་མཆུ་སོར་ ཟླ་བ་ཚེས་པ་ལྟ་བུའི་རྩ་རིས་སྔོན་མེད་སྣང་ན་ ག་ཚད་ནང་འཆི་ག།","ཟླ་བ་དྲུག",["ཟླ་བ་གཅིག","ལོ་གཅིག","ཞག་དྲུག"],"Such a crescent-like line on the forehead or upper lip means death within six months." + r(104))
q("ནད་མེད་པ་ལུ་སྤྱི་བོ་ལུ་སྐྲ་མཚམས་གསར་དུ་བྱེ་བ་སྣང་ན་ ཞག་ག་ཚད་ནང་འཆི་ག།","ཞག་དྲུག",["ཞག་གསུམ།","ཞག་བཅུ།","ཞག་སུམ་ཅུ།"],"A new parting of the hair on the crown in a healthy person means death within six days (three if sick)." + r(105))
q("ཁྲུས་བྱས་ཀྱང་སྙིང་ག་མྱུར་དུ་སྐམ་པ་འདི་ ག་ཚད་ནང་འཆི་ག།","ཟླ་བ་ཕྱེད།",["ཟླ་བ་གཅིག","ཟླ་བ་དྲུག","ལོ་གཅིག"],"If the chest dries quickly after a bath, death follows within half a month." + r(105))
q("འཆི་ལྟས་ནང་ རྣ་བའི་སྒྲ་དོར་བ་ ཞག་ག་ཚད་ཨིན་ན།","ཞག་དྲུག",["ཞག་གསུམ།","ཞག་བཞི།","ཞག་བཅུ།"],"Ear loses sound 6 days, tongue taste 5, eye 4, nose smell 3, touch 2 days before death." + r(109))
q("ཤིན་ཏུ་ཉེ་བའི་ལྟས་ནང་ ས་ནུས་ཆུ་ལ་ཐིམ་པའི་རྟགས་ག་འདི་ཨིན་ན།","གཟུགས་ཀྱི་རྣམ་པ་མི་མཐོང་བ།",["བུ་ག་སྐམ་པ།","ལུས་ཀྱི་དྲོད་སྡུད་པ།","ཕྱི་དབུགས་ཆད་པ།"],"Earth into water: forms can no longer be seen." + r(107))
q("མེའི་ནུས་པ་རླུང་ལ་ཐིམ་པའི་རྟགས་ག་འདི་ཨིན་ན།","ལུས་ཀྱི་དྲོད་རྣམས་སྡུད་པ།",["གཟུགས་ཀྱི་རྣམ་པ་མི་མཐོང་བ།","བུ་ག་སྐམ་པ།","ཕྱི་དབུགས་ཆད་པ།"],"Fire into wind: the body's warmth withdraws." + r(107))
q("མིག་གི་དབང་པོ་ཉམས་པའི་ཚེ་ གཟུགས་ག་འདི་ལུ་ཐིམ་པར་འགྱུར་ག།","སྒྲ།",["དྲི།","རོ།","རེག་བྱ།"],"Eye faculty fails, form fades into sound; ear into smell; nose into taste; tongue into touch." + r(108))
q("ངེས་པའི་འཆི་ལྟས་ནང་ ཤོར་ན་འཆི་བར་ངེས་པའི་ཟུངས་གསུམ་ག་འདི་ཨིན་ན།","ཤ་དང་ཟས་དང་རྩ།",["ཁྲག་དང་ཤ་དང་རུས་པ།","ཚིལ་དང་ཁུ་བ་དང་རྐང་མར།","བཤང་དང་གཅི་དང་རྔུལ།"],"Loss of the outer (flesh), inner (food) and secret (channel/life) supports means certain death." + r(109))
q("མ་ངེས་པའི་འཆི་ལྟས་ ནད་ཞི་བའི་ཚེ་ ག་དེ་སྦེ་འགྱུར་ག།","འཆི་ལྟས་ཀྱང་ཞི་བར་འགྱུར།",["འཆི་བར་ངེས།","འཆི་ལྟས་འཕེལ།","སྨན་མི་འགྲུབ།"],"Uncertain signs fade when the disease is calmed by treatment." + r(109))
q("རིང་བ་དང་མ་ངེས་པའི་འཆི་ལྟས་ལུ་ བཟློག་ཐབས་ག་འདི་ཨིན་ན།","བསོད་ནམས་ཀྱི་ཚོགས་བསགས་པ་དང་ཀློག་སྒྲུབ་བྱེད་པ།",["སྨན་དཔྱད་བྱ་མི་དགོ།","སྨན་པ་ཁོ་ན་མི་དགོ།","འཆི་བསླུ་ཁོ་ན་བྱ།"],"Distant and uncertain signs can be reversed by accumulating merit, readings and practice." + r(111))
q("ཤིན་ཏུ་ཉེ་བའི་འཆི་ལྟས་ལུ་ བཟློག་ཐབས་ག་དེ་སྦེ་ཨིན་ན།","བཟློག་ཐབས་མེད།",["ཚེ་ཆོག་གིས་བཟློག་ནུས།","སྦྱིན་སྲེག་གིས་བཟློག་ནུས།","སྨན་གྱིས་བཟློག་ནུས།"],"For very near signs (the five elements dissolving) there is no way to reverse death." + r(112))

# ---- written questions (3 marks each)
W = []
def w(stem, model, page):
    W.append((stem, model + " (" + SRC + str(page) + ")"))

w("ཟས་འཇུ་བའི་རིམ་པ་གསུམ་དང་ རིམ་པ་རེ་རེའི་རོ་བྲིས།",
  "དང་པོ་བད་ཀན་མྱག་བྱེད་ཀྱིས་ཟས་མྱག་པས་རོ་མངར་བར་འགྱུར། བར་དུ་འཇུ་བྱེད་མཁྲིས་པས་བཞུས་པས་རོ་སྐྱུར་བར་འགྱུར། ཐ་མར་མེ་མཉམ་རླུང་གིས་དྭངས་སྙིགས་ཕྱེ་བའི་ཚེ་རོ་ཁ་བར་འགྱུར་ཏེ་རླུང་སྐྱེད།", 70)
w("ཟས་ཀྱི་དྭངས་མ་ལས་ ལུས་ཟུངས་བདུན་འགྱུར་ཚུལ་དང་ ཞག་ག་ཚད་ལེན་ནི་ཨིན་ན་བྲིས།",
  "ཟས་ཀྱི་དྭངས་མ་མཆིན་པ་ལུ་ཁྲག་ཏུ་འགྱུར། ཁྲག་ལས་ཤ། ཤ་ལས་ཚིལ། ཚིལ་ལས་རུས་པ། རུས་པ་ལས་རྐང་མར། རྐང་མར་ལས་ཁུ་བར་འགྱུར། ཞག་དང་པོ་ལུ་ཁྲག་ ཞག་དྲུག་པ་ལུ་ཁུ་བར་འགྱུར་བས་ ཞག་དྲུག་ལེན།", 72)
w("རླུང་རིགས་ལྔ་གི་མིང་དང་ གནས་ས་བྲིས།",
  "སྲོག་འཛིན་སྤྱི་བོ། གྱེན་རྒྱུ་བྲང། ཁྱབ་བྱེད་སྙིང། མེ་མཉམ་ཕོ་བ། ཐུར་སེལ་གཞང་ཕྱོགས།", 77)
w("མཁྲིས་པ་རིགས་ལྔ་གི་མིང་དང་ གནས་ས་དང་ལས་མདོར་བསྡུས་བྲིས།",
  "འཇུ་བྱེད་ཕོ་བར་ཟས་འཇུ། མདངས་སྒྱུར་མཆིན་པར་ཁ་དོག་དམར་པོར་སྒྱུར། སྒྲུབ་བྱེད་སྙིང་ལུ་ང་རྒྱལ་དང་འདོད་པ་སྒྲུབ། མཐོང་བྱེད་མིག་ལུ་གཟུགས་མཐོང། མདོག་གསལ་པགས་པར་པགས་མདོག་གསལ།", 79)
w("བད་ཀན་རིགས་ལྔ་གི་མིང་དང་ གནས་ས་བྲིས།",
  "རྟེན་བྱེད་བྲང། མྱག་བྱེད་ཕོ་བའི་སྟེང། མྱོང་བྱེད་ལྕེ། ཚིམ་བྱེད་མགོ། འབྱོར་བྱེད་ཚིགས་ཆ་ཀུན།", 79)
w("རང་བཞིན་བདུན་གྱི་མིང་དང་ རླུང་གི་རང་བཞིན་ཅན་གྱི་མི་ཁྱད་ཆོས་བྲིས།",
  "རླུང་རྐྱང་པ། མཁྲིས་པ་རྐྱང་པ། བད་ཀན་རྐྱང་པ། རླུང་མཁྲིས་ལྡན། བད་རླུང་ལྡན། བད་མཁྲིས་ལྡན། འདུས་པ། རླུང་ཅན་གྱི་མི་ལུ་ཤ་སྐེམ་ཞིང་མདོག་སྔོ། སྨྲ་བ་མང་། གྲང་ལྷགས་མི་བཟོད། ནོར་ཆུང་ཚེ་ཐུང་། གཉིད་སྲབ། ལུས་བོངས་ཆུང་།", 82)
w("འཇིག་ལྟས་རྣམ་པ་བཞི་དང་ རིང་བའི་ལྟས་གསུམ་བྲིས།",
  "འཇིག་ལྟས་བཞི་ནི་རིང་བ། ཉེ་བ། མ་ངེས་པ། ངེས་པ། རིང་བའི་ལྟས་གསུམ་ནི་ཕོ་ཉའི་ལྟས། རྨི་ལམ་གྱི་ལྟས། རྣམ་འགྱུར་གྱི་ལྟས།", 85)
w("ཤིན་ཏུ་ཉེ་བའི་འཆི་ལྟས་ལུ་ འབྱུང་བ་ལྔ་ཐིམ་པའི་རིམ་པ་བྲིས།",
  "ས་ཆུ་ལ་ཐིམ་པས་གཟུགས་མི་མཐོང་། ཆུ་མེ་ལ་ཐིམ་པས་བུ་ག་སྐམ། མེ་རླུང་ལ་ཐིམ་པས་ལུས་དྲོད་སྡུད། རླུང་ནམ་མཁའ་ལ་ཐིམ་པས་ཕྱི་དབུགས་ཆད།", 108)

Q = []
rng = random.Random(20261206 + 5)
for i, (stem, right, wrong, exp) in enumerate(D):
    opts = [right] + list(wrong)
    rng.shuffle(opts)
    Q.append(dict(key=f"TM5_{i + 1}", new=True, type="mcq", topic=TOPIC, stem=stem, opts=opts, ans=opts.index(right),
                  exp=exp + " (Claude's answer: a Drungtsho must check it.)", issues=ISS))
for i, (stem, model) in enumerate(W):
    Q.append(dict(key=f"TD5_{i + 1}", new=True, type="descriptive", marks=3, topic=TOPIC, stem=stem + " (སྐུགས་ ༣)",
                  key_points=[("Answer marked by a Drungtsho against the textbook Tsawa_do_and_druba_lue (Claude's outline is only a guide)", 3)],
                  model="Outline (Claude, to be confirmed by a Drungtsho): " + model, issues=ISS))
